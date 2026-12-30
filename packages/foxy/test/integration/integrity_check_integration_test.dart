@Tags(['integration'])
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/catalog/reference_graph.dart';
import 'package:foxy/app/router/route_resolver.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/feature/game_data/loot/repository/creature_loot_template_repository.dart';
import 'package:foxy/feature/game_data/rule/entity/smart_script_entity.dart';
import 'package:foxy/feature/game_data/semantics/game_data_field_semantics.dart';
import 'package:foxy/feature/integrity/model/integrity_models.dart';
import 'package:foxy/feature/integrity/use_case/integrity_check_use_case.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

import '../feature/integrity/support/in_memory_integrity_issue_store.dart';
import 'integration_mysql.dart';

void main() {
  test('checks creature settings, direct drops, vendors and referenced groups in order', () async {
    addTearDown(Database.instance.close);
    const tables = {
      'creature_template': 'entry int primary key, lootid int, gossip_menu_id int, pickpocketloot int',
      'gossip_menu': 'MenuID int primary key',
      'creature_loot_template': 'Entry int, Item int, `Reference` int',
      'reference_loot_template': 'Entry int, Item int, `Reference` int',
      'pickpocketing_loot_template': 'Entry int',
      'item_template': 'entry int primary key',
      'npc_vendor': 'entry int, item int',
      'game_event_npc_vendor': 'eventEntry int, guid int, item int',
    };
    await connectIntegrationWorldDatabase([
      for (final table in tables.entries)
        'create table ${table.key} (${table.value})',
    ], schema: '${integrationWorldMysqlConfig().database}_loot_integrity');
    final db = Database.instance.laconic;
    addTearDown(() => db.statement('drop table ${tables.keys.join(', ')}'));
    for (final values in [
      'creature_template values (1,5,7,99),(2,0,0,0)',
      'creature_loot_template values (10,123,0),(11,999,77)',
      'npc_vendor values (1,456)',
      'game_event_npc_vendor values (12,80,789)',
    ]) {
      await db.statement('insert into $values');
    }

    final store = InMemoryIntegrityIssueStore();
    final scan = IntegrityCheckUseCase(
      graph: ReferenceGraph.fromSemantics(GameDataFieldSemantics.values),
      routeKeyColumnsFor: const RouteResolver().routeKeyColumns,
      issueStore: store,
      rules: const [
        IntegrityRuleId.creatureConfigBroken,
        IntegrityRuleId.lootItemMissing,
        IntegrityRuleId.vendorItemMissing,
        IntegrityRuleId.referenceLootBroken,
      ],
    );
    final report = await scan.execute(texts: FoxyTexts.chinese);
    final issues = store.issuesFor(report.scanId);
    expect(issues.map((issue) => (issue.table, issue.reason)), [
      ('creature_template', '掉落编号 lootid = 5 在 creature_loot_template 中不存在'),
      ('creature_template', '对话菜单 gossip_menu_id = 7 在 gossip_menu 中不存在'),
      ('creature_loot_template', '物品 123 在 item_template 中不存在'),
      ('npc_vendor', '出售物品 456 在 item_template 中不存在'),
      ('game_event_npc_vendor', '出售物品 789 在 item_template 中不存在'),
      ('creature_loot_template', '引用的掉落分组 77 在 reference_loot_template 中不存在'),
    ]);
    expect(issues.last.recordKey, 'Entry=11 · Item=999 · Reference=77');

    // Item 999 is a reference slot. It never needs an item_template row.
    for (final values in [
      'item_template values (123),(456),(789)',
      'creature_loot_template values (5,123,0)',
      'reference_loot_template values (77,123,0)',
      'gossip_menu values (7)',
    ]) {
      await db.statement('insert into $values');
    }
    expect((await scan.execute(texts: FoxyTexts.chinese)).totalIssueCount, 0);
  });

  test(
    'quest relations keep their scan order, labels and parent keys',
    () async {
      addTearDown(Database.instance.close);
      const tables = {
        'creature_template': 'entry int primary key',
        'gameobject_template': 'entry int primary key',
        'quest_template': 'ID int primary key',
        'game_event': 'eventEntry int primary key',
        'creature_queststarter': 'id int, quest int',
        'creature_questender': 'id int, quest int',
        'gameobject_queststarter': 'id int, quest int',
        'gameobject_questender': 'id int, quest int',
        'game_event_creature_quest': 'eventEntry int, id int, quest int',
        'game_event_gameobject_quest': 'eventEntry int, id int, quest int',
        'game_event_seasonal_questrelation': 'eventEntry int, questId int',
      };
      await connectIntegrationWorldDatabase([
        for (final table in tables.entries)
          'create table ${table.key} (${table.value})',
      ], schema: '${integrationWorldMysqlConfig().database}_quest_integrity');
      final db = Database.instance.laconic;
      addTearDown(() => db.statement('drop table ${tables.keys.join(', ')}'));
      for (final values in [
        'creature_queststarter values (41,71),(0,0)',
        'creature_questender values (41,71)',
        'gameobject_queststarter values (51,71)',
        'gameobject_questender values (51,71)',
        'game_event_creature_quest values (12,41,71)',
        'game_event_gameobject_quest values (12,51,71)',
        'game_event_seasonal_questrelation values (12,72)',
      ]) {
        await db.statement('insert into $values');
      }

      const resolver = RouteResolver();
      final store = InMemoryIntegrityIssueStore();
      final scan = IntegrityCheckUseCase(
        graph: ReferenceGraph.fromSemantics(GameDataFieldSemantics.values),
        routeKeyColumnsFor: resolver.routeKeyColumns,
        issueStore: store,
        rules: const [IntegrityRuleId.questRelationMissing],
      );
      final report = await scan.execute(texts: FoxyTexts.chinese);
      final issues = store.issuesFor(report.scanId);
      const creature = '生物 41 在 creature_template 中不存在';
      const gameObject = '游戏对象 51 在 gameobject_template 中不存在';
      const quest = '任务 71 在 quest_template 中不存在';
      const event = '世界事件 12 在 game_event 中不存在';
      expect(issues.map((issue) => (issue.table, issue.reason)), [
        ('creature_queststarter', creature),
        ('creature_queststarter', quest),
        ('creature_questender', creature),
        ('creature_questender', quest),
        ('gameobject_queststarter', gameObject),
        ('gameobject_queststarter', quest),
        ('gameobject_questender', gameObject),
        ('gameobject_questender', quest),
        ('game_event_creature_quest', event),
        ('game_event_creature_quest', creature),
        ('game_event_creature_quest', quest),
        ('game_event_gameobject_quest', event),
        ('game_event_gameobject_quest', gameObject),
        ('game_event_gameobject_quest', quest),
        ('game_event_seasonal_questrelation', event),
        ('game_event_seasonal_questrelation', '任务 72 在 quest_template 中不存在'),
      ]);
      expect(report.errorCount, issues.length);
      expect(issues.first.keyValues, {'quest': 71, 'id': 41});
      expect(issues.last.keyValues, {'eventEntry': 12});

      await db.statement('insert into creature_template values (41)');
      await db.statement('insert into gameobject_template values (51)');
      await db.statement('insert into quest_template values (71),(72)');
      await db.statement('insert into game_event values (12)');
      expect((await scan.execute(texts: FoxyTexts.chinese)).totalIssueCount, 0);
    },
  );

  test('spawn references stay type-specific, routable and repairable', () async {
    addTearDown(Database.instance.close);
    await connectIntegrationWorldDatabase([
      'create table creature_template (entry int primary key)',
      'create table gameobject_template (entry int primary key)',
      'create table creature (guid int primary key, id int)',
      'create table gameobject (guid int primary key, id int)',
      'create table creature_addon (guid int primary key, path_id int)',
      'create table creature_movement_override (SpawnId int primary key)',
      'create table gameobject_addon (guid int primary key)',
      'create table creature_formations (leaderGUID int, memberGUID int primary key)',
      'create table waypoint_data (id int, point int)',
      'create table smart_scripts (entryorguid int, source_type int, id int, link int)',
      'create table pool_template (entry int primary key)',
      'create table pool_creature (pool_entry int, guid int)',
      'create table pool_gameobject (pool_entry int, guid int)',
      'create table game_event (eventEntry int primary key)',
      'create table game_event_creature (eventEntry int, guid int)',
      'create table game_event_gameobject (eventEntry int, guid int)',
      'create table game_event_npc_vendor (eventEntry int, guid int, item int)',
    ], schema: '${integrationWorldMysqlConfig().database}_spawn_integrity');
    final db = Database.instance.laconic;
    addTearDown(
      () => db.statement(
        'drop table creature_template, gameobject_template, creature, gameobject, '
        'creature_addon, gameobject_addon, creature_formations, waypoint_data, '
        'creature_movement_override, '
        'smart_scripts, pool_template, pool_creature, pool_gameobject, game_event, '
        'game_event_creature, game_event_gameobject, game_event_npc_vendor',
      ),
    );
    for (final values in [
      'creature_template values (42)',
      'gameobject_template values (52)',
      'creature values (80,42),(81,52),(82,42),(83,42)',
      'gameobject values (90,52),(91,42)',
      'creature_addon values (80,800),(81,0),(82,NULL),(83,830),(90,900)',
      'creature_movement_override values (80),(90)',
      'waypoint_data values (830,1),(830,2)',
      'gameobject_addon values (80)',
      'creature_formations values (80,80),(90,81),(80,90),(93,93)',
      'smart_scripts values (-80,0,0,0),(-90,1,0,0),(-90,0,3,1),'
          '(-80,1,4,2),(90,0,1,0),(-90,2,0,0),(0,0,0,0)',
      'pool_template values (2)',
      'pool_creature values (2,90),(2,80)',
      'pool_gameobject values (2,80),(2,90)',
      'game_event values (12)',
      'game_event_creature values (-12,90),(-12,80)',
      'game_event_gameobject values (12,80),(-13,80)',
      'game_event_npc_vendor values (12,90,77),(12,80,77)',
    ]) {
      await db.statement('insert into $values');
    }

    const resolver = RouteResolver();
    final store = InMemoryIntegrityIssueStore();
    final scan = IntegrityCheckUseCase(
      graph: ReferenceGraph.fromSemantics(GameDataFieldSemantics.values),
      routeKeyColumnsFor: resolver.routeKeyColumns,
      issueStore: store,
    );
    final report = await scan.execute(texts: FoxyTexts.chinese);
    final issues = store.issuesFor(report.scanId);
    List<IntegrityIssue> from(String table) =>
        issues.where((issue) => issue.table == table).toList();
    Object? route(IntegrityIssue issue) =>
        resolver.resolveDetail(issue.table, issue.keyValues)?.route;

    expect(report.errorCount, 17);
    expect(
      {
        for (final result in report.ruleResults)
          if (result.totalCount > 0) result.rule: result.totalCount,
      },
      {
        IntegrityRuleId.spawnReferenceBroken: 11,
        IntegrityRuleId.poolEventBroken: 6,
      },
    );
    expect(
      route(from('creature').single),
      CreatureDetailRoute(creatureKey: 81),
    );
    expect(
      route(from('gameobject').single),
      GameObjectDetailRoute(gameObjectKey: 91),
    );
    final addon = from('creature_addon');
    expect(addon, hasLength(2));
    expect(addon.singleWhere((i) => !i.canLocate).recordKey, '90');
    final path = addon.singleWhere((i) => i.canLocate);
    expect(path.reason, contains('800'));
    expect(route(path), CreatureDetailRoute(creatureKey: 80));
    expect(from('gameobject_addon').single.canLocate, isFalse);

    final movement = from('creature_movement_override').single;
    expect(movement.recordKey, '90');
    expect(movement.canLocate, isFalse);

    final formation = from('creature_formations');
    expect(formation, hasLength(3));
    expect(
      route(formation.singleWhere((i) => i.canLocate)),
      CreatureDetailRoute(creatureKey: 81),
    );
    expect(formation.where((i) => i.recordKey.contains('93')), hasLength(1));
    expect(
      from('smart_scripts')
          .map((i) => (route(i) as SmartScriptDetailRoute).args!.scriptKey),
      unorderedEquals([
        const SmartScriptKey(entryOrGuid: -90, sourceType: 0, id: 3, link: 1),
        const SmartScriptKey(entryOrGuid: -80, sourceType: 1, id: 4, link: 2),
      ]),
    );
    for (final table in ['pool_creature', 'pool_gameobject']) {
      expect(
        route(from(table).single),
        PoolTemplateDetailRoute(poolTemplateKey: 2),
      );
    }
    final event = from('game_event_creature').single;
    expect(event.recordKey, contains('-12'));
    expect(route(event), GameEventDetailRoute(gameEventKey: 12));
    final objects = from('game_event_gameobject');
    expect(objects.singleWhere((i) => !i.canLocate).recordKey, contains('-13'));
    expect(
      route(objects.singleWhere((i) => i.canLocate)),
      GameEventDetailRoute(gameEventKey: 12),
    );
    final vendor = from('game_event_npc_vendor').single;
    expect(vendor.recordKey, contains('77'));
    expect(route(vendor), GameEventDetailRoute(gameEventKey: 12));

    await db.statement('insert into creature values (90,42),(93,42)');
    await db.statement('insert into gameobject values (80,52)');
    await db.statement('insert into game_event values (13)');
    await db.statement('insert into waypoint_data values (800,1),(900,1)');
    final remaining = store.issuesFor(
      (await scan.execute(texts: FoxyTexts.chinese)).scanId,
    );
    expect(
      remaining.map((issue) => issue.table),
      unorderedEquals(['creature', 'gameobject']),
    );
    await db.statement('insert into creature_template values (52)');
    await db.statement('insert into gameobject_template values (42)');
    expect((await scan.execute(texts: FoxyTexts.chinese)).totalIssueCount, 0);
  });

  test('pool and event references keep their order and labels', () async {
    addTearDown(Database.instance.close);
    const tables = {
      'pool_template': 'entry int primary key',
      'game_event': 'eventEntry int primary key',
      'quest_template': 'ID int primary key',
      'pool_pool': 'mother_pool int, pool_id int',
      'pool_quest': 'pool_entry int, entry int',
      'game_event_pool': 'eventEntry int, pool_entry int',
      'game_event_prerequisite': 'eventEntry int, prerequisite_event int',
    };
    await connectIntegrationWorldDatabase([
      for (final table in tables.entries)
        'create table ${table.key} (${table.value})',
    ], schema: '${integrationWorldMysqlConfig().database}_pool_integrity');
    final db = Database.instance.laconic;
    addTearDown(() => db.statement('drop table ${tables.keys.join(', ')}'));
    await db.statement('insert into pool_pool values (1,2)');
    await db.statement('insert into pool_quest values (2,71)');
    await db.statement('insert into game_event_pool values (12,1)');
    await db.statement('insert into game_event_prerequisite values (12,11)');

    final store = InMemoryIntegrityIssueStore();
    final scan = IntegrityCheckUseCase(
      graph: ReferenceGraph.fromSemantics(GameDataFieldSemantics.values),
      routeKeyColumnsFor: const RouteResolver().routeKeyColumns,
      issueStore: store,
      rules: const [IntegrityRuleId.poolEventBroken],
    );
    final report = await scan.execute(texts: FoxyTexts.chinese);
    expect(store.issuesFor(report.scanId).map((issue) => issue.reason), [
      '父刷新池 mother_pool = 1 在 pool_template 中不存在',
      '子刷新池 pool_id = 2 在 pool_template 中不存在',
      '刷新池 pool_entry = 2 在 pool_template 中不存在',
      '任务 entry = 71 在 quest_template 中不存在',
      '世界事件 eventEntry = 12 在 game_event 中不存在',
      '刷新池 pool_entry = 1 在 pool_template 中不存在',
      '世界事件 eventEntry = 12 在 game_event 中不存在',
      '前置事件 prerequisite_event = 11 在 game_event 中不存在',
    ]);
  });

  test('cycle scans preserve rule order and locate the source rows', () async {
    addTearDown(Database.instance.close);
    await connectIntegrationWorldDatabase([
      '''create table pool_pool (
        mother_pool int not null, pool_id int not null,
        primary key (mother_pool, pool_id)
      )''',
      'create table game_event_prerequisite (eventEntry int not null, prerequisite_event int)',
      '''create table reference_loot_template (
        Entry int not null, Item int not null, Reference int not null
      )''',
    ], schema: '${integrationWorldMysqlConfig().database}_cycle_integrity');
    final db = Database.instance.laconic;
    addTearDown(
      () => db.statement(
        'drop table pool_pool, game_event_prerequisite, reference_loot_template',
      ),
    );
    await db.statement('insert into pool_pool values (2,1),(1,2)');
    await db.statement(
      'insert into game_event_prerequisite values (12,11),(11,12),(13,NULL)',
    );
    // With no unique index, repeated edges locate the smallest Item.
    await db.statement(
      'insert into reference_loot_template values (21,7,22),(22,8,21),(21,4,22)',
    );

    const resolver = RouteResolver();
    final store = InMemoryIntegrityIssueStore();
    final scan = IntegrityCheckUseCase(
      graph: ReferenceGraph.fromSemantics(GameDataFieldSemantics.values),
      routeKeyColumnsFor: resolver.routeKeyColumns,
      issueStore: store,
      rules: const [
        IntegrityRuleId.poolEventBroken,
        IntegrityRuleId.referenceLootBroken,
      ],
    );
    final report = await scan.execute(texts: FoxyTexts.chinese);
    final issues = store.issuesFor(report.scanId);
    expect(report.ruleResults.map((result) => result.totalCount), [4, 2]);
    expect(issues.map((issue) => issue.keyValues), [
      {'mother_pool': 1, 'pool_id': 2},
      {'mother_pool': 2, 'pool_id': 1},
      {'eventEntry': 11},
      {'eventEntry': 12},
      {'Entry': 21, 'Item': 4},
      {'Entry': 22, 'Item': 8},
    ]);
  });

  test('mixed loot warning opens a row in the offending group', () async {
    addTearDown(Database.instance.close);
    await connectIntegrationWorldDatabase([
      '''create table creature_loot_template (
        Entry int not null, Item int not null, Reference int not null,
        GroupId int not null, Chance float not null,
        primary key (Entry, Item, Reference, GroupId)
      )''',
    ]);
    final db = Database.instance.laconic;
    addTearDown(() => db.statement('drop table creature_loot_template'));
    // In group 3 the lowest Item and Reference belong to different rows.
    await db.statement(
      'insert into creature_loot_template values '
      '(42, 1, 0, 2, 100), (42, 1, 800, 3, 60), (42, 19019, 0, 3, 60)',
    );

    const resolver = RouteResolver();
    final store = InMemoryIntegrityIssueStore();
    final scan = IntegrityCheckUseCase(
      graph: ReferenceGraph.fromSemantics(const {}),
      routeKeyColumnsFor: resolver.routeKeyColumns,
      issueStore: store,
      rules: const [IntegrityRuleId.lootGroupChanceExceeded],
    );
    final report = await scan.execute(texts: FoxyTexts.chinese);
    final issue = store.issuesFor(report.scanId).single;
    expect(issue.reason, '分组 3 概率合计 120%，超过 100%');

    final resolved = resolver.resolveDetail(issue.table, issue.keyValues);
    final route = resolved!.route as CreatureLootTemplateDetailRoute;
    final key = route.args!.creatureLootTemplateKey!;
    final repository = CreatureLootTemplateRepository();
    final row = await repository.getCreatureLootTemplate(key);
    expect(row, isNotNull, reason: 'No loot row for $key');
    expect(row!.entry, 42);
    expect(row.groupId, 3);
  });
}
