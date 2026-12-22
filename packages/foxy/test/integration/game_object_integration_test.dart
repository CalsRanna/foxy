@Tags(['integration'])
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/world/entity/game_object_entity.dart';
import 'package:foxy/feature/game_data/world/repository/game_object_addon_repository.dart';
import 'package:foxy/feature/game_data/world/repository/game_object_repository.dart';
import 'package:foxy/feature/game_data/world/view_model/game_object_addon_linked_detail_view_model.dart';
import 'package:foxy/feature/game_data/world/view_model/game_object_detail_view_model.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';

import 'integration_mysql.dart';

void main() {
  final gameObjects = GameObjectRepository();
  final addons = GameObjectAddonRepository();

  setUpAll(() async {
    await connectIntegrationWorldDatabase([
      'create table gameobject_template (entry int unsigned primary key, name varchar(64))',
      "insert into gameobject_template values (42, 'Iron Chest'), (43, 'Mailbox')",
      '''create table gameobject_template_locale (
        entry int unsigned, locale char(4), name varchar(64), primary key (entry, locale)
      )''',
      "insert into gameobject_template_locale values (42, 'zhCN', '铁宝箱'), (43, 'zhTW', '铁宝箱')",
      '''create table gameobject (
        guid int unsigned primary key auto_increment, id int unsigned not null,
        map smallint unsigned default 0, zoneId smallint unsigned default 0,
        areaId smallint unsigned default 0, spawnMask tinyint unsigned default 1,
        phaseMask int unsigned default 1, position_x float default 0,
        position_y float default 0, position_z float default 0, orientation float default 0,
        rotation0 float default 0, rotation1 float default 0,
        rotation2 float default 0, rotation3 float default 0,
        spawntimesecs int default 0, animprogress tinyint unsigned default 0,
        state tinyint unsigned default 0, ScriptName char(64) default '',
        VerifiedBuild int default null, Comment text
      )''',
      '''create table gameobject_addon (
        guid int unsigned primary key, parent_rotation0 float default 0,
        parent_rotation1 float default 0, parent_rotation2 float default 0,
        parent_rotation3 float default 1, invisibilityType tinyint unsigned default 0,
        invisibilityValue int unsigned default 0
      )''',
    ], schema: '${integrationWorldMysqlConfig().database}_gameobject');
    final bus = EventBus();
    GetIt.instance
      ..registerSingleton(bus)
      ..registerSingleton(gameObjects)
      ..registerSingleton(addons);
    addTearDown(() async {
      bus.destroy();
      await GetIt.instance.reset();
      await Database.instance.laconic.statement(
        'drop table gameobject_addon, gameobject, gameobject_template_locale, gameobject_template',
      );
      await Database.instance.close();
    });
  });

  setUp(() async {
    await Database.instance.laconic.statement('delete from gameobject_addon');
    await Database.instance.laconic.statement('delete from gameobject');
  });

  test('template name and GUID filters agree across maps and pages', () async {
    final rows = List.generate(
      gameObjects.kPageSize,
      (i) => '(${i + 1},42,0,12)',
    );
    await Database.instance.laconic.statement(
      'insert into gameobject (guid,id,map,zoneId) values '
      "${rows.join(',')}, (10001,43,0,12), (10002,42,1,0)",
    );
    const filter = GameObjectFilter(templateName: '宝箱');
    expect(await gameObjects.countGameObjects(filter: filter), rows.length + 1);
    final last = await gameObjects.getBriefGameObjects(page: 2, filter: filter);
    expect(last.single.guid, 10002);
    expect(last.single.templateName, '铁宝箱');
    final fallback = await gameObjects.getBriefGameObjects(
      filter: const GameObjectFilter(guid: 10001),
    );
    expect(fallback.single.templateName, 'Mailbox');
    expect(
      await gameObjects.countGameObjects(
        filter: const GameObjectFilter(id: 42),
      ),
      rows.length + 1,
    );
    final match = await gameObjects.getBriefGameObjects(
      filter: const GameObjectFilter(guid: 10002, templateName: 'Chest'),
    );
    expect(match.single.guid, 10002);
    expect(
      await gameObjects.countGameObjects(filter: filter.copyWith(guid: 10001)),
      0,
    );
  });

  test(
    'spawn edits retain build data and signed values through copy and delete',
    () async {
      final guid = await gameObjects.storeGameObject(
        const GameObjectEntity(
          guid: 80,
          id: 42,
          state: 2,
          verifiedBuild: 12340,
        ),
      );
      final editor = GameObjectDetailViewModel();
      addTearDown(editor.dispose);
      await editor.initSignals(key: guid);
      editor.guidController.init(81);
      editor.spawnTimeSecsController.init(-120);
      editor.rotation2Controller.init(-0.5);
      await editor.persist();
      expect(await gameObjects.getGameObject(guid), isNull);
      editor.animProgressController.init(255);
      await editor.persist();
      final copy = await gameObjects.copyGameObject(81);
      final saved = (await gameObjects.getGameObject(copy))!;
      expect(saved.id, 42);
      expect(saved.spawnTimeSecs, -120);
      expect(saved.rotation2, -0.5);
      expect(saved.animProgress, 255);
      expect(saved.state, 2);
      expect(saved.scriptName, isNull);
      expect(saved.spawnComment, isNull);
      expect(saved.verifiedBuild, 12340);
      await gameObjects.destroyGameObject(81);
      expect(await gameObjects.getGameObject(81), isNull);
      expect(await gameObjects.countGameObjects(), 1);
    },
  );

  test(
    'addon writes follow the editable GUID and require an existing instance',
    () async {
      for (final guid in [80, 81]) {
        await gameObjects.storeGameObject(GameObjectEntity(guid: guid, id: 42));
      }
      final addon = GameObjectAddonLinkedDetailViewModel();
      addTearDown(addon.dispose);
      await addon.initSignals(linkKey: 80);
      addon.invisibilityTypeController.init(9);
      addon.invisibilityValueController.init(1000);
      await addon.persist();
      expect((await addons.getGameObjectAddon(80))!.parentRotation3, 1);
      addon.guidController.init(99);
      await expectLater(addon.persist(), throwsA(isA<ValidationException>()));
      expect((await addons.getGameObjectAddon(80))!.invisibilityValue, 1000);
      addon.guidController.init(81);
      addon.parentRotation0Controller.init(-0.25);
      await addon.persist();
      expect(await addons.getGameObjectAddon(80), isNull);
      final saved = (await addons.getGameObjectAddon(81))!;
      expect(saved.invisibilityType, 9);
      expect(saved.parentRotation0, -0.25);
      expect(addon.guidController.collect(), 80);
      expect(addon.editingKey.value, isNull);
    },
  );

  test('invalid templates and empty spawn masks cannot be saved', () async {
    for (final spawn in const [
      GameObjectEntity(guid: 1, id: 999),
      GameObjectEntity(guid: 1, id: 42, spawnMask: 0),
      GameObjectEntity(guid: 1, id: 42, phaseMask: 0),
    ]) {
      await expectLater(
        gameObjects.storeGameObject(spawn),
        throwsA(isA<ValidationException>()),
      );
    }
    expect(await gameObjects.countGameObjects(), 0);
  });
}
