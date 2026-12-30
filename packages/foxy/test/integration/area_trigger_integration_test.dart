@Tags(['integration'])
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/catalog/reference_graph.dart';
import 'package:foxy/app/router/route_resolver.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/feature/game_data/semantics/game_data_field_semantics.dart';
import 'package:foxy/feature/game_data/world/entity/area_trigger_entity.dart';
import 'package:foxy/feature/game_data/world/entity/area_trigger_quest_entity.dart';
import 'package:foxy/feature/game_data/world/entity/area_trigger_teleport_entity.dart';
import 'package:foxy/feature/game_data/world/repository/area_trigger_quest_repository.dart';
import 'package:foxy/feature/game_data/world/repository/area_trigger_repository.dart';
import 'package:foxy/feature/game_data/world/repository/area_trigger_tavern_repository.dart';
import 'package:foxy/feature/game_data/world/repository/area_trigger_teleport_repository.dart';
import 'package:foxy/feature/game_data/world/view_model/area_trigger_tavern_linked_detail_view_model.dart';
import 'package:foxy/feature/integrity/model/integrity_models.dart';
import 'package:foxy/feature/integrity/use_case/integrity_check_use_case.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';

import '../feature/integrity/support/in_memory_integrity_issue_store.dart';
import 'integration_mysql.dart';

void main() {
  test('map zero and child records retain trigger keys throughout edits and repairs', () async {
    const tables = {
      'areatrigger': 'entry int unsigned primary key auto_increment, map int unsigned, x float, y float, z float, radius float, length float, width float, height float, orientation float',
      'areatrigger_teleport': 'ID int unsigned primary key, Name text, target_map smallint unsigned, target_position_x float, target_position_y float, target_position_z float, target_orientation float',
      'areatrigger_involvedrelation':
          'id int unsigned primary key, quest int unsigned',
      'areatrigger_tavern':
          'id int unsigned primary key, name text, faction int unsigned',
      'quest_template': 'ID int primary key',
    };
    addTearDown(Database.instance.close);
    await connectIntegrationWorldDatabase([
      for (final table in tables.entries)
        'create table ${table.key} (${table.value})',
      'create database if not exists ${Database.foxySchema}',
      'create temporary table foxy.dbc_map (ID int primary key, MapName_lang_zhCN text, MapName_lang_enUS text)',
      "insert into foxy.dbc_map values (0,'东部王国','Eastern Kingdoms'),(1,'','Kalimdor')",
    ], schema: '${integrationWorldMysqlConfig().database}_triggers');
    final db = Database.instance.laconic;
    addTearDown(() => db.statement('drop table ${tables.keys.join(', ')}'));
    final triggers = AreaTriggerRepository();
    final teleports = AreaTriggerTeleportRepository();
    final quests = AreaTriggerQuestRepository();
    final taverns = AreaTriggerTavernRepository();
    final bus = EventBus();
    GetIt.instance
      ..registerSingleton(bus)
      ..registerSingleton(taverns);
    addTearDown(() async {
      bus.destroy();
      await GetIt.instance.reset();
    });
    const trigger = AreaTriggerEntity(entry: 71, x: 5, y: 6, z: 7, radius: 4);
    await triggers.storeAreaTrigger(trigger);
    await triggers.storeAreaTrigger(trigger.copyWith(entry: 72, map: 1));
    expect(await triggers.countAreaTriggers(), 2);
    for (final value in ['0', '东部', 'Eastern']) {
      final filter = AreaTriggerFilter(map: value);
      expect(await triggers.countAreaTriggers(filter: filter), 1);
      expect(
        (await triggers.getBriefAreaTriggers(filter: filter)).single.entry,
        71,
      );
    }
    final retried = await triggers.storeAreaTrigger(trigger.copyWith(map: 1));
    expect(retried, 73);
    expect(await triggers.getAreaTrigger(71), trigger);
    expect(
      await triggers.getAreaTrigger(retried),
      trigger.copyWith(entry: 73, map: 1),
    );
    const tele = AreaTriggerTeleportEntity(
      id: 71,
      targetPositionX: 5,
      targetPositionY: 6,
    );
    await expectLater(
      teleports.storeAreaTriggerTeleport(
        const AreaTriggerTeleportEntity(id: 71),
      ),
      throwsA(isA<ValidationException>()),
    );
    await teleports.storeAreaTriggerTeleport(tele);
    expect(await teleports.getAreaTriggerTeleport(71), tele);
    const quest = AreaTriggerQuestEntity(id: 71, quest: 42);
    await expectLater(
      quests.storeAreaTriggerQuest(quest.copyWith(id: 99)),
      throwsA(isA<ValidationException>()),
    );
    await expectLater(
      quests.storeAreaTriggerQuest(quest.copyWith(quest: 0)),
      throwsA(isA<ValidationException>()),
    );
    await quests.storeAreaTriggerQuest(quest);
    final vm = AreaTriggerTavernLinkedDetailViewModel();
    addTearDown(vm.dispose);
    await vm.initSignals(linkKey: 71);
    expect(vm.factionController.collect(), 0);
    await vm.persist();
    expect((await taverns.getAreaTriggerTavern(71))!.faction, 0);
    expect(await teleports.getAreaTriggerTeleport(71), tele);
    vm.factionController.init(2);
    await vm.persist();
    await vm.setLinkKey(72);
    expect(vm.editingKey.value, isNull);
    expect(vm.idController.collect(), 72);
    expect(vm.factionController.collect(), 0);
    await vm.setLinkKey(71);
    expect(vm.factionController.collect(), 2);
    const resolver = RouteResolver();
    final store = InMemoryIntegrityIssueStore();
    final scan = IntegrityCheckUseCase(
      graph: ReferenceGraph.fromSemantics(GameDataFieldSemantics.values),
      routeKeyColumnsFor: resolver.routeKeyColumns,
      issueStore: store,
      rules: const [IntegrityRuleId.entranceReferenceBroken],
    );
    final issue = store
        .issuesFor((await scan.execute(texts: FoxyTexts.chinese)).scanId)
        .single;
    expect(
      resolver.resolveDetail(issue.table, issue.keyValues)?.route,
      AreaTriggerDetailRoute(areaTriggerKey: 71),
    );
    await db.statement('insert into quest_template values(42)');
    expect((await scan.execute(texts: FoxyTexts.chinese)).totalIssueCount, 0);
    await triggers.destroyAreaTrigger(71);
    final orphans = store.issuesFor(
      (await scan.execute(texts: FoxyTexts.chinese)).scanId,
    );
    expect(orphans.map((row) => row.table), [
      'areatrigger_teleport',
      'areatrigger_involvedrelation',
      'areatrigger_tavern',
    ]);
    expect(
      orphans.every((row) => !row.canLocate && row.recordKey == '71'),
      isTrue,
    );
    final tavern = (await taverns.getAreaTriggerTavern(71))!;
    await taverns.updateAreaTriggerTavern(71, tavern.copyWith(faction: 4));
    await quests.updateAreaTriggerQuest(71, quest.copyWith(quest: 43));
    await teleports.updateAreaTriggerTeleport(71, tele.copyWith(targetMap: 1));
    expect((await taverns.getAreaTriggerTavern(71))!.faction, 4);
    expect((await quests.getAreaTriggerQuest(71))!.quest, 43);
    expect((await teleports.getAreaTriggerTeleport(71))!.targetMap, 1);
    await expectLater(
      quests.updateAreaTriggerQuest(71, quest.copyWith(quest: 0)),
      throwsA(isA<ValidationException>()),
    );
    await expectLater(
      teleports.updateAreaTriggerTeleport(
        71,
        const AreaTriggerTeleportEntity(id: 71),
      ),
      throwsA(isA<ValidationException>()),
    );
    await expectLater(
      quests.updateAreaTriggerQuest(71, quest.copyWith(id: 99)),
      throwsA(isA<ValidationException>()),
    );
    await expectLater(
      teleports.updateAreaTriggerTeleport(71, tele.copyWith(id: 99)),
      throwsA(isA<ValidationException>()),
    );
    await expectLater(
      taverns.updateAreaTriggerTavern(71, tavern.copyWith(id: 99)),
      throwsA(isA<ValidationException>()),
    );
  });
}
