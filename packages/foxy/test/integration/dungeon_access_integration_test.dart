@Tags(['integration'])
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/catalog/reference_graph.dart';
import 'package:foxy/app/router/route_resolver.dart';
import 'package:foxy/feature/game_data/semantics/game_data_field_semantics.dart';
import 'package:foxy/feature/game_data/world/entity/dungeon_access_requirement_entity.dart';
import 'package:foxy/feature/game_data/world/entity/dungeon_access_template_entity.dart';
import 'package:foxy/feature/game_data/world/entity/instance_template_entity.dart';
import 'package:foxy/feature/game_data/world/repository/dungeon_access_requirement_repository.dart';
import 'package:foxy/feature/game_data/world/repository/dungeon_access_template_repository.dart';
import 'package:foxy/feature/game_data/world/repository/instance_template_repository.dart';
import 'package:foxy/feature/game_data/world/view_model/dungeon_access_requirement_linked_list_view_model.dart';
import 'package:foxy/feature/game_data/world/view_model/dungeon_access_template_detail_view_model.dart';
import 'package:foxy/feature/integrity/model/integrity_models.dart';
import 'package:foxy/feature/integrity/model/where_used_models.dart';
import 'package:foxy/feature/integrity/use_case/integrity_check_use_case.dart';
import 'package:foxy/feature/integrity/use_case/where_used_query_use_case.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';

import '../feature/integrity/support/in_memory_integrity_issue_store.dart';
import 'integration_mysql.dart';

void main() {
  test(
    'heroic access preserves nullable limits and checks each target by type',
    () async {
      const tables = {
        'instance_template': 'map smallint unsigned primary key, parent smallint unsigned, script varchar(128), allowMount tinyint unsigned',
        'dungeon_access_template': 'id tinyint unsigned primary key auto_increment, map_id int unsigned, difficulty tinyint unsigned, min_level tinyint unsigned, max_level tinyint unsigned, min_avg_item_level smallint unsigned, comment varchar(255)',
        'dungeon_access_requirements': 'dungeon_access_id tinyint unsigned, requirement_type tinyint unsigned, requirement_id int unsigned, requirement_note varchar(255), faction tinyint unsigned, priority tinyint unsigned, leader_only tinyint, comment varchar(255), primary key(dungeon_access_id,requirement_type,requirement_id)',
        'quest_template': 'ID int primary key',
        'item_template': 'entry int primary key',
      };
      addTearDown(Database.instance.close);
      await connectIntegrationWorldDatabase([
        for (final table in tables.entries)
          'create table ${table.key} (${table.value})',
        'create database if not exists ${Database.foxySchema}',
        'create temporary table foxy.dbc_map (ID int primary key, MapName_lang_zhCN text, MapName_lang_enUS text)',
        "insert into foxy.dbc_map values (269,'黑色沼泽','The Black Morass')",
        'insert into quest_template values(42)',
        'insert into item_template values(42)',
      ], schema: '${integrationWorldMysqlConfig().database}_dungeon');
      final db = Database.instance.laconic;
      addTearDown(() => db.statement('drop table ${tables.keys.join(', ')}'));
      final instances = InstanceTemplateRepository();
      final access = DungeonAccessTemplateRepository();
      final requirements = DungeonAccessRequirementRepository();
      final bus = EventBus();
      GetIt.instance
        ..registerSingleton(bus)
        ..registerSingleton(access)
        ..registerSingleton(requirements);
      addTearDown(() async {
        bus.destroy();
        await GetIt.instance.reset();
      });
      const instance = InstanceTemplateEntity(
        map: 269,
        script: 'instance_the_black_morass',
      );
      await instances.storeInstanceTemplate(instance);
      await expectLater(
        instances.storeInstanceTemplate(instance),
        throwsA(isA<DuplicateKeyException>()),
      );
      for (final map in ['269', '沼泽', 'Morass']) {
        final filter = InstanceTemplateFilter(map: map);
        expect(await instances.countInstanceTemplates(filter: filter), 1);
        expect(
          (await instances.getBriefInstanceTemplates(filter: filter))
              .single
              .mapName,
          '黑色沼泽',
        );
      }
      final detail = DungeonAccessTemplateDetailViewModel();
      addTearDown(detail.dispose);
      await detail.initSignals();
      detail.mapIdController.init(269);
      detail.difficultyController.init(1);
      detail.minLevelController.init(70);
      detail.minAvgItemLevelController.init(115);
      await detail.persist();
      final id = detail.persistedKey.value!;
      final saved = (await access.getDungeonAccessTemplate(id))!;
      expect(
        saved,
        DungeonAccessTemplateEntity(
          id: id,
          mapId: 269,
          difficulty: 1,
          minLevel: 70,
          minAvgItemLevel: 115,
        ),
      );
      final mapConflict = throwsA(
        isA<DungeonAccessConflictException>().having(
          (e) => FoxyTexts.chinese.resolve(FoxyExceptions.describe(e)),
          'message',
          '该地图在此难度下已有准入模板 #$id',
        ),
      );
      await expectLater(
        access.storeDungeonAccessTemplate(saved.copyWith(id: 2)),
        mapConflict,
      );
      final normal = saved.copyWith(id: 2, difficulty: 0);
      final retried = await access.storeDungeonAccessTemplate(
        saved.copyWith(difficulty: 0),
      );
      expect(retried, normal.id);
      expect(await access.getDungeonAccessTemplate(id), saved);
      await expectLater(
        access.updateDungeonAccessTemplate(2, normal.copyWith(difficulty: 1)),
        mapConflict,
      );
      expect(await access.getDungeonAccessTemplate(2), normal);
      await expectLater(
        access.storeDungeonAccessTemplate(saved),
        throwsA(isA<DuplicateKeyException>()),
      );
      expect(await access.countDungeonAccessTemplates(), 2);
      await expectLater(
        access.updateDungeonAccessTemplate(id, saved.copyWith(maxLevel: 69)),
        throwsA(isA<ValidationException>()),
      );
      await detail.initSignals(key: id);
      expect(detail.maxLevelController.controller.text, isEmpty);
      detail.maxLevelController.init(0);
      await detail.persist();
      expect((await access.getDungeonAccessTemplate(id))!.maxLevel, 0);

      final vm = DungeonAccessRequirementLinkedListViewModel();
      addTearDown(vm.dispose);
      await vm.initSignals(linkKey: id);
      for (final type in [1, 2]) {
        await vm.create();
        vm.requirementTypeController.init(type);
        vm.requirementIdController.init(42);
        await vm.persist();
      }
      final itemKey = DungeonAccessRequirementKey(
        dungeonAccessId: id,
        requirementType: 2,
        requirementId: 42,
      );
      final item = (await requirements.getDungeonAccessRequirement(itemKey))!;
      expect(item.priority, isNull);
      expect(vm.items.value.map((row) => row.requirementType), [1, 2]);
      await expectLater(
        requirements.storeDungeonAccessRequirement(item),
        throwsA(isA<DuplicateKeyException>()),
      );
      await expectLater(
        requirements.storeDungeonAccessRequirement(
          item.copyWith(requirementType: 3),
        ),
        throwsA(isA<ValidationException>()),
      );
      await expectLater(
        requirements.updateDungeonAccessRequirement(
          itemKey,
          item.copyWith(priority: 256),
        ),
        throwsA(isA<ValidationException>()),
      );

      final graph = ReferenceGraph.fromSemantics(GameDataFieldSemantics.values);
      const resolver = RouteResolver();
      final whereUsed = WhereUsedQueryUseCase(
        graph: graph,
        routeKeyColumnsFor: resolver.routeKeyColumns,
      );
      for (final table in ['quest_template', 'item_template']) {
        final hits = await whereUsed.execute(
          WhereUsedTarget(table: table, id: 42, recordKey: '#42'),
        );
        final group = hits.groups.singleWhere(
          (group) => group.sourceTable == 'dungeon_access_requirements',
        );
        expect(group.totalCount, 1);
        expect(group.records.single.keyValues['dungeon_access_id'], id);
      }
      final store = InMemoryIntegrityIssueStore();
      final scan = IntegrityCheckUseCase(
        graph: graph,
        routeKeyColumnsFor: resolver.routeKeyColumns,
        issueStore: store,
        rules: const [IntegrityRuleId.entranceReferenceBroken],
      );
      expect((await scan.execute(texts: FoxyTexts.chinese)).totalIssueCount, 0);
      await db.statement('delete from item_template where entry=42');
      final issue = store
          .issuesFor((await scan.execute(texts: FoxyTexts.chinese)).scanId)
          .single;
      expect(issue.reason, contains('item_template'));
      expect(issue.keyValues, {'dungeon_access_id': id});
      await db.statement('insert into item_template values (43)');
      await vm.edit(itemKey);
      vm.requirementIdController.init(43);
      vm.priorityController.init(0);
      await vm.persist();
      expect(await requirements.getDungeonAccessRequirement(itemKey), isNull);
      expect(
        vm.items.value.map(
          (row) => (row.requirementType, row.requirementId, row.priority),
        ),
        [(1, 42, null), (2, 43, 0)],
      );
      expect((await scan.execute(texts: FoxyTexts.chinese)).totalIssueCount, 0);
      await access.storeDungeonAccessTemplate(
        saved.copyWith(id: 255, difficulty: 2),
      );
      await expectLater(
        access.storeDungeonAccessTemplate(saved.copyWith(difficulty: 3)),
        throwsA(isA<IdExhaustedException>()),
      );
      await access.destroyDungeonAccessTemplate(id);
      final key = vm.items.value.last.key;
      final orphan = (await requirements.getDungeonAccessRequirement(key))!;
      await requirements.updateDungeonAccessRequirement(
        key,
        orphan.copyWith(priority: 1),
      );
      expect(
        (await requirements.getDungeonAccessRequirement(key))!.priority,
        1,
      );
      await expectLater(
        requirements.updateDungeonAccessRequirement(
          key,
          orphan.copyWith(dungeonAccessId: 99),
        ),
        throwsA(isA<ValidationException>()),
      );
    },
  );
}
