@Tags(['integration'])
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_addon_entity.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_entity.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_movement_override_entity.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_addon_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_movement_override_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_repository.dart';
import 'package:foxy/feature/game_data/creature/repository/waypoint_data_point_repository.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_addon_linked_detail_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_detail_view_model.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_movement_override_linked_detail_view_model.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';

import 'integration_mysql.dart';

void main() {
  final creatures = CreatureRepository();
  final addons = CreatureAddonRepository();

  setUpAll(() async {
    // AzerothCore 2026_06_16_00 moved the primary template from id1 to id.
    await connectIntegrationWorldDatabase([
      'create table creature_template (entry int unsigned primary key, name varchar(64))',
      "insert into creature_template values (42, 'City Guard'), (43, 'Farmer')",
      '''create table creature_template_locale (
        entry int unsigned, locale char(4), Name varchar(64), primary key (entry, locale)
      )''',
      "insert into creature_template_locale values (42, 'zhCN', '城市卫兵'), (43, 'zhTW', '城市卫兵')",
      '''create table creature (
        guid int unsigned primary key auto_increment, id int unsigned not null,
        map smallint unsigned default 0, zoneId smallint unsigned default 0,
        areaId smallint unsigned default 0, spawnMask tinyint unsigned default 1,
        phaseMask int unsigned default 1, equipment_id tinyint default 0,
        position_x float default 0, position_y float default 0, position_z float default 0,
        orientation float default 0, spawntimesecs int unsigned default 120,
        wander_distance float default 0, currentwaypoint int unsigned default 0,
        curhealth int unsigned default 1, curmana int unsigned default 0,
        MovementType tinyint unsigned default 0, npcflag int unsigned default 0,
        unit_flags int unsigned default 0, dynamicflags int unsigned default 0,
        ScriptName char(64) default '', VerifiedBuild int default null,
        CreateObject tinyint unsigned default 0, Comment text,
        key idx_id (id), key idx_map (map)
      )''',
      '''create table creature_addon (
        guid int unsigned primary key, path_id int unsigned, mount int unsigned,
        bytes1 int unsigned, bytes2 int unsigned, emote int unsigned,
        visibilityDistanceType tinyint unsigned, auras text
      )''',
    ], schema: '${integrationWorldMysqlConfig().database}_spawn');
    final bus = EventBus();
    GetIt.instance
      ..registerSingleton(bus)
      ..registerSingleton(creatures)
      ..registerSingleton(addons);
    addTearDown(() async {
      bus.destroy();
      await GetIt.instance.reset();
      await Database.instance.laconic.statement(
        'drop table creature_addon, creature, creature_template_locale, creature_template',
      );
      await Database.instance.close();
    });
  });

  setUp(() async {
    await Database.instance.laconic.statement('delete from creature_addon');
    await Database.instance.laconic.statement('delete from creature');
  });

  test('waypoint creation, paging, copy and deletion stay scoped to the selected path', () async {
    final db = Database.instance.laconic;
    await db.statement('''create table waypoint_data (
      id int unsigned, point int unsigned, position_x float default 0,
      position_y float default 0, position_z float default 0, orientation float,
      velocity float default 0, delay int default 0, smoothTransition int default 0,
      move_type int default 0, action int default 0, action_chance int default 100,
      wpguid int default 0, primary key (id, point)
    )''');
    addTearDown(() => db.statement('drop table waypoint_data'));
    final points = WaypointDataPointRepository();
    final rows = List.generate(points.kPageSize, (i) => '(800,${i + 2})');
    await db.statement(
      'insert into waypoint_data (id,point) values ${rows.join(',')}, (900,101)',
    );
    const filter = WaypointDataPointFilter(id: 800);
    expect((await points.createWaypointDataPoint()).id, 901);
    expect((await points.createWaypointDataPoint(pathId: 700)).point, 1);
    final next = await points.createWaypointDataPoint(pathId: 800);
    expect(next.id, 800);
    expect(next.point, points.kPageSize + 2);
    await points.storeWaypointDataPoint(next);
    final page = await points.getBriefWaypointDataPoints(
      page: 2,
      filter: filter,
    );
    expect(page.single.point, next.point);
    final copy = await points.copyWaypointDataPoint(page.single.key);
    expect(copy.id, 800);
    expect(copy.point, next.point + 1);
    await points.updateWaypointDataPoint(
      copy,
      next.copyWith(id: 700, point: 1),
    );
    await points.destroyWaypointDataPoint(page.single.key);
    expect(
      await points.countWaypointDataPoints(filter: filter),
      points.kPageSize,
    );
    expect(
      await points.countWaypointDataPoints(filter: filter.copyWith(id: 700)),
      1,
    );
    expect((await points.createWaypointDataPoint(pathId: 900)).point, 102);
  });

  test('Template name and GUID filters agree across maps and pages', () async {
    final rows = List.generate(
      creatures.kPageSize + 1,
      (i) => '(${i + 1},42,${i % 2})',
    );
    final otherGuid = rows.length + 1;
    await Database.instance.laconic.statement(
      'insert into creature (guid,id,map) values '
      '${rows.join(',')}, ($otherGuid,43,0)',
    );
    const filter = CreatureFilter(templateName: '卫兵');
    expect(await creatures.countCreatures(filter: filter), rows.length);
    final first = await creatures.getBriefCreatures(filter: filter);
    final last = await creatures.getBriefCreatures(page: 2, filter: filter);
    expect(first, hasLength(creatures.kPageSize));
    expect(first.first.guid, 1);
    expect(last.single.guid, rows.length);
    expect(last.single.templateName, '城市卫兵');
    final fallback = await creatures.getBriefCreatures(
      filter: CreatureFilter(guid: otherGuid),
    );
    expect(fallback.single.templateName, 'Farmer');
    expect(
      await creatures.countCreatures(filter: const CreatureFilter(id: 42)),
      rows.length,
    );
    final match = await creatures.getBriefCreatures(
      filter: const CreatureFilter(guid: 1, templateName: 'Guard'),
    );
    expect(match.single.guid, 1);
    expect(
      await creatures.countCreatures(filter: CreatureFilter(guid: otherGuid)),
      1,
    );
    expect(
      await creatures.countCreatures(filter: filter.copyWith(guid: otherGuid)),
      0,
    );
  });

  test(
    'editing an addon GUID moves only the addon to an existing spawn',
    () async {
      for (final guid in [80, 81]) {
        await creatures.storeCreature(CreatureEntity(guid: guid, id: 42));
      }
      await addons.storeCreatureAddon(
        const CreatureAddonEntity(guid: 80, pathId: 800),
      );
      final addon = CreatureAddonLinkedDetailViewModel();
      addTearDown(addon.dispose);
      await addon.initSignals(linkKey: 80);
      addon.guidController.init(99);
      await expectLater(addon.persist(), throwsA(isA<ValidationException>()));
      expect((await addons.getCreatureAddon(80))!.pathId, 800);

      addon.guidController.init(81);
      await addon.persist();
      expect(await addons.getCreatureAddon(80), isNull);
      expect((await addons.getCreatureAddon(81))!.pathId, 800);
      expect((await creatures.getCreature(80))!.id, 42);
      expect(addon.guidController.collect(), 80);
      expect(addon.editingKey.value, isNull);
    },
  );

  test('movement overrides round-trip nulls and explicit zeros and validate GUID changes', () async {
    final db = Database.instance.laconic;
    await db.statement('''create table creature_movement_override (
      SpawnId int unsigned primary key, Ground tinyint unsigned, Swim tinyint unsigned,
      Flight tinyint unsigned, Rooted tinyint unsigned, Chase tinyint unsigned,
      Random tinyint unsigned, InteractionPauseTimer int unsigned
    )''');
    addTearDown(() => db.statement('drop table creature_movement_override'));
    await db.statement(
      'insert into creature (guid,id) values (80,42),(81,42),(82,42)',
    );
    await db.statement(
      'insert into creature_movement_override (SpawnId,Ground) values (82,1)',
    );
    final overrides = CreatureMovementOverrideRepository();
    GetIt.instance.registerSingleton(overrides);
    final editor = CreatureMovementOverrideLinkedDetailViewModel();
    addTearDown(editor.dispose);
    await editor.initSignals(linkKey: 80);
    expect(await overrides.getCreatureMovementOverride(80), isNull);
    editor.swimController.init(0);
    editor.interactionPauseTimerController.init(0);
    await editor.persist();
    expect(
      await overrides.getCreatureMovementOverride(80),
      const CreatureMovementOverrideEntity(
        spawnId: 80,
        swim: 0,
        interactionPauseTimer: 0,
      ),
    );

    editor.spawnIdController.init(99);
    await expectLater(editor.persist(), throwsA(isA<ValidationException>()));
    editor.spawnIdController.init(82);
    await expectLater(editor.persist(), throwsA(isA<DuplicateKeyException>()));
    expect((await overrides.getCreatureMovementOverride(82))!.ground, 1);
    editor.spawnIdController.init(81);
    editor.interactionPauseTimerController.controller.clear();
    editor.flightController.init(1);
    await editor.persist();
    expect(await overrides.getCreatureMovementOverride(80), isNull);
    expect(
      await overrides.getCreatureMovementOverride(81),
      const CreatureMovementOverrideEntity(spawnId: 81, swim: 0, flight: 1),
    );
    expect(editor.spawnIdController.collect(), 80);
    expect(editor.swimController.controller.value, isNull);
  });

  test('spawn updates use the new GUID after a change', () async {
    await creatures.storeCreature(const CreatureEntity(guid: 80, id: 42));
    final editor = CreatureDetailViewModel();
    addTearDown(editor.dispose);
    await editor.initSignals(key: 80);
    editor.guidController.init(81);
    await editor.persist();
    expect(await creatures.getCreature(80), isNull);
    expect((await creatures.getCreature(81))!.id, 42);

    editor.spawnTimeSecsController.init(300);
    await editor.persist();
    expect((await creatures.getCreature(81))!.spawnTimeSecs, 300);
  });

  test(
    'spawn edits retain nullable columns and keep addon ownership by GUID',
    () async {
      final guid = await creatures.storeCreature(
        const CreatureEntity(
          guid: 80,
          id: 42,
          verifiedBuild: 12340,
          scriptName: null,
        ),
      );
      final editor = CreatureDetailViewModel();
      final addon = CreatureAddonLinkedDetailViewModel();
      addTearDown(editor.dispose);
      addTearDown(addon.dispose);
      await editor.initSignals(key: guid);
      editor.positionXController.init(-85.5);
      editor.spawnTimeSecsController.init(300);
      await editor.persist();
      final saved = (await creatures.getCreature(guid))!;
      expect(saved.positionX, -85.5);
      expect(saved.spawnTimeSecs, 300);
      expect(saved.verifiedBuild, 12340);
      expect(saved.scriptName, isNull);
      expect(saved.spawnComment, isNull);
      await addon.initSignals(linkKey: guid);
      expect(addon.editingKey.value, isNull);
      addon.pathIdController.init(800);
      await addon.persist();
      addon.aurasController.init('123 456');
      await addon.persist();
      expect((await addons.getCreatureAddon(guid))!.auras, '123 456');
      final copied = await creatures.copyCreature(guid);
      expect(copied, isNot(guid));
      expect((await creatures.getCreature(copied))!.id, 42);
      expect(await addons.getCreatureAddon(copied), isNull);
      await creatures.destroyCreature(guid);
      expect(await creatures.getCreature(guid), isNull);
      expect((await addons.getCreatureAddon(guid))!.auras, '123 456');
      await addons.destroyCreatureAddon(guid);
      expect(await addons.getCreatureAddon(guid), isNull);
      await expectLater(
        addons.storeCreatureAddon(CreatureAddonEntity(guid: guid)),
        throwsA(isA<ValidationException>()),
      );
      await expectLater(
        creatures.storeCreature(const CreatureEntity(guid: 100, id: 999)),
        throwsA(isA<ValidationException>()),
      );
    },
  );
}
