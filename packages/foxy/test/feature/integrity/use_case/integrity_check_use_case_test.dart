import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/catalog/reference_graph.dart';
import 'package:foxy/app/router/route_resolver.dart';
import 'package:foxy/feature/game_data/semantics/game_data_field_semantics.dart';
import 'package:foxy/feature/integrity/model/integrity_models.dart';
import 'package:foxy/feature/integrity/use_case/integrity_check_use_case.dart';
import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

import '../support/in_memory_integrity_issue_store.dart';

void main() {
  test(
    'runs every rule on a clean database, reports progress, and skips no DBC',
    () async {
      final db = _FakeDb(_allTables());
      final store = InMemoryIntegrityIssueStore();
      final progress = <IntegrityProgress>[];
      final report = await _useCase(
        db,
        store: store,
      ).execute(texts: FoxyTexts.chinese, onProgress: progress.add);

      expect(report.cancelled, isFalse);
      expect(report.scanId, isNotEmpty);
      expect(store.issuesFor(report.scanId), isEmpty);
      expect(await store.loadLatestReport(), isNotNull);
      expect(store.purgedKeepIds, [report.scanId]);
      expect(report.ruleResults, hasLength(IntegrityRuleId.values.length));
      expect(report.totalIssueCount, 0);
      expect(report.skippedDbcTables, isEmpty);
      expect(report.scannedRuleCount, IntegrityRuleId.values.length);
      expect(report.scannedTableCount, greaterThan(20));
      expect(progress.last.completedRules, IntegrityRuleId.values.length);
      expect(progress.last.tablesScanned, report.scannedTableCount);

      final dataCalls = db.dataCalls();
      expect(
        dataCalls.where((call) => call.sql.contains('information_schema')),
        isEmpty,
      );
      expect(
        dataCalls.every((call) => call.sql.trimLeft().startsWith('SELECT')),
        isTrue,
      );
    },
  );

  test(
    'skips unimported DBC tables and marks the DBC rule as skipped',
    () async {
      final tables = _allTables()..remove('dbc_item_extended_cost');
      tables.remove('dbc_faction_template');
      final db = _FakeDb(tables);
      final progress = <IntegrityProgress>[];
      final report = await _useCase(
        db,
        rules: const [IntegrityRuleId.worldDbcReferenceMissing],
      ).execute(texts: FoxyTexts.chinese, onProgress: progress.add);

      expect(report.skippedDbcTables.map((table) => table.fileName).toSet(), {
        'ItemExtendedCost.dbc',
        'FactionTemplate.dbc',
      });
      expect(report.scannedRuleCount, 1);
      expect(progress.last.skipped, isTrue);
      expect(progress.any((entry) => entry.skipped), isTrue);
    },
  );

  test(
    'missing vendor lists report the list ID and keep the signed row key',
    () async {
      final db = _FakeDb(
        _allTables(),
        handler: (sql, params, db) {
          if (sql.contains('FROM `npc_vendor` t') &&
              sql.contains('FROM `npc_vendor` d')) {
            expect(sql, contains('d.`entry` = -t.`item`'));
            expect(sql, contains('t.`item` < 0'));
            return [
              {'entry': 34043, 'item': -34040, 'ExtendedCost': 0},
            ];
          }
          return const [];
        },
      );
      final store = InMemoryIntegrityIssueStore();
      final check = _useCase(
        db,
        store: store,
        rules: const [IntegrityRuleId.vendorItemMissing],
      );
      final report = await check.execute(texts: FoxyTexts.chinese);
      final issue = store.issuesFor(report.scanId).single;
      expect(issue.reason, '引用的商品列表 34040 在 npc_vendor 中不存在');
      expect(issue.keyValues['item'], -34040);
      final translated = await check.execute(texts: FoxyTexts.english);
      final localized = store.issuesFor(translated.scanId).single;
      expect(
        localized.reason,
        'Vendor list 34040 does not exist in npc_vendor.',
      );
      expect(localized.keyValues, issue.keyValues);
      expect(issue.reason, '引用的商品列表 34040 在 npc_vendor 中不存在');
    },
  );

  test(
    'reports missing loot items, vendor items, and out-of-range group chance',
    () async {
      final db = _FakeDb(
        _allTables(),
        handler: (sql, params, db) {
          if (sql.contains("FROM `creature_loot_template` t") &&
              _isDirectLoot(sql, params)) {
            return [
              {'Entry': 409, 'Item': 4828, 'Reference': 0},
            ];
          }
          if (sql.contains("FROM `npc_vendor` t") &&
              sql.contains('d.`entry` = t.`item`')) {
            return [
              {'entry': 1205, 'item': 19019},
            ];
          }
          if (sql.contains(
                'HAVING SUM(t.`Chance`) > '
                '${IntegrityCheckUseCase.lootGroupChanceLimit}',
              ) &&
              sql.contains("FROM `creature_loot_template` t")) {
            return [
              {'Entry': 8821, 'GroupId': 1, 'Item': 5, 'total_chance': 125.5},
            ];
          }
          if (sql.contains(
                'HAVING SUM(t.`Chance`) > '
                '${IntegrityCheckUseCase.lootGroupChanceLimit}',
              ) &&
              sql.contains("FROM `reference_loot_template` t")) {
            return [
              {'Entry': 33001, 'GroupId': 2, 'Item': 5, 'total_chance': 101},
            ];
          }
          return const [];
        },
      );
      final store = InMemoryIntegrityIssueStore();
      final progress = <IntegrityProgress>[];
      final report = await _useCase(
        db,
        store: store,
        rules: const [
          IntegrityRuleId.lootItemMissing,
          IntegrityRuleId.vendorItemMissing,
          IntegrityRuleId.lootGroupChanceExceeded,
        ],
      ).execute(texts: FoxyTexts.chinese, onProgress: progress.add);
      final issues = store.issuesFor(report.scanId);

      final lootIssue = issues.firstWhere(
        (issue) => issue.rule == IntegrityRuleId.lootItemMissing,
      );
      expect(lootIssue.table, 'creature_loot_template');
      expect(lootIssue.tableLabel, '生物击杀掉落');
      expect(lootIssue.recordKey, 'Entry=409 · Item=4828');
      expect(lootIssue.reason, contains('4828'));
      expect(lootIssue.keyValues['Entry'], 409);
      expect(lootIssue.keyValues['Item'], 4828);
      expect(lootIssue.severity, IntegritySeverity.error);

      final vendorIssue = issues.firstWhere(
        (issue) => issue.rule == IntegrityRuleId.vendorItemMissing,
      );
      expect(vendorIssue.table, 'npc_vendor');
      expect(vendorIssue.recordKey, 'entry=1205 · item=19019');
      expect(vendorIssue.reason, contains('19019'));

      final chanceIssues = issues
          .where(
            (issue) => issue.rule == IntegrityRuleId.lootGroupChanceExceeded,
          )
          .toList();
      expect(chanceIssues, hasLength(2));
      expect(chanceIssues.first.reason, '分组 1 概率合计 125.5%，超过 100%');
      expect(chanceIssues.last.reason, '分组 2 概率合计 101%，超过 100%');
      expect(chanceIssues.last.severity, IntegritySeverity.warning);

      expect(report.totalIssueCount, 4);
      expect(report.errorCount, 2);
      expect(report.warningCount, 2);
      expect(progress.last.completedRules, 3);
      expect(progress.last.totalRules, 3);
      expect(progress.last.issuesFound, report.totalIssueCount);
      expect(progress.last.errorCount, report.errorCount);
      expect(progress.last.warningCount, report.warningCount);
      expect(progress.last.tablesScanned, report.scannedTableCount);

      final lootCalls = db
          .dataCalls()
          .where(
            (call) =>
                call.sql.contains("FROM `creature_loot_template` t") &&
                _isDirectLoot(call.sql, call.params),
          )
          .toList();
      expect(lootCalls, hasLength(1));
      expect(
        lootCalls.single.sql,
        contains('LIMIT ${IntegrityCheckUseCase.scanBatchSize} OFFSET 0'),
      );
    },
  );

  test('every loot table checks direct drops and referenced groups in order', () async {
    final db = _FakeDb(_allTables());
    await _useCase(
      db,
      rules: const [
        IntegrityRuleId.lootItemMissing,
        IntegrityRuleId.referenceLootBroken,
      ],
    ).execute(texts: FoxyTexts.chinese);
    final calls = db.dataCalls().where(
      (call) => call.sql.contains('NOT EXISTS'),
    );
    final tables = db.tables.keys.where(
      (name) => name.endsWith('_loot_template'),
    );
    expect(calls.map((call) => call.sql), [
      for (final table in tables)
        allOf(
          contains('FROM `$table` t'),
          contains('t.`Reference` = ?'),
          contains('FROM `item_template` d WHERE d.`entry` = t.`Item`'),
        ),
      for (final table in tables)
        allOf(
          contains('FROM `$table` t'),
          contains(
            'FROM `reference_loot_template` d WHERE d.`Entry` = t.`Reference`',
          ),
        ),
    ]);
    expect(
      calls.take(tables.length).map((call) => call.params),
      everyElement([0]),
    );
  });

  test('skips direct drops when the condition column is missing', () async {
    final db = _FakeDb({
      'creature_loot_template': ['Entry', 'Item'],
      'item_template': ['entry'],
    });
    await _useCase(
      db,
      rules: const [IntegrityRuleId.lootItemMissing],
    ).execute(texts: FoxyTexts.chinese);
    expect(db.dataCalls(), isEmpty);
  });

  test(
    'streams all matching rows across multiple scan batches without truncation',
    () async {
      const batch = IntegrityCheckUseCase.scanBatchSize;
      final db = _FakeDb(
        _allTables(),
        handler: (sql, params, db) {
          final isCreature =
              sql.contains("FROM `creature_loot_template` t") &&
              _isDirectLoot(sql, params);
          final isFishing =
              sql.contains("FROM `fishing_loot_template` t") &&
              _isDirectLoot(sql, params);
          if (!isCreature && !isFishing) return const [];
          final offset = int.parse(
            RegExp(r'OFFSET (\d+)').firstMatch(sql)!.group(1)!,
          );
          if (isCreature) {
            if (offset == 0) {
              return [
                for (var i = 0; i < batch; i++) {'Entry': i + 1, 'Item': 4828},
              ];
            }
            if (offset == batch) {
              return [
                for (var i = 0; i < 205; i++)
                  {'Entry': batch + i + 1, 'Item': 4828},
              ];
            }
            return const [];
          }
          return [
            for (var i = 0; i < 5; i++) {'Entry': 9000 + i, 'Item': 4828},
          ];
        },
      );
      final store = InMemoryIntegrityIssueStore();
      final report = await _useCase(
        db,
        store: store,
        rules: const [IntegrityRuleId.lootItemMissing],
      ).execute(texts: FoxyTexts.chinese);

      final result = report.ruleResults.single;
      expect(result.totalCount, batch + 210);
      expect(report.totalIssueCount, batch + 210);
      expect(report.errorCount, batch + 210);
      expect(store.issuesFor(report.scanId), hasLength(batch + 210));

      final page2 = await _useCase(
        db,
        store: store,
      ).queryPage(scanId: report.scanId, page: 2, pageSize: 50);
      expect(page2.totalCount, batch + 210);
      expect(page2.page, 2);
      expect(page2.items, hasLength(50));
      expect(page2.items.first.keyValues['Entry'], 51);
    },
  );

  test('locates only references that form a cycle', () async {
    final db = _FakeDb(
      _allTables(),
      handler: (sql, params, db) {
        if (sql.contains("FROM `reference_loot_template` t") &&
            sql.contains('t.`Reference` > 0') &&
            !sql.contains('NOT EXISTS')) {
          return [
            {'Entry': 100, 'Item': 1, 'Reference': 300},
            {'Entry': 100, 'Item': 4, 'Reference': 200},
            {'Entry': 200, 'Item': 2, 'Reference': 100},
            {'Entry': 300, 'Item': 3, 'Reference': 400},
          ];
        }
        if (sql.contains("FROM `pool_pool` t") && !sql.contains('NOT EXISTS')) {
          return [
            {'mother_pool': 500, 'pool_id': 499},
            {'mother_pool': 500, 'pool_id': 501},
            {'mother_pool': 501, 'pool_id': 500},
            {'mother_pool': 600, 'pool_id': 601},
          ];
        }
        if (sql.contains("FROM `game_event_prerequisite` t") &&
            !sql.contains('NOT EXISTS')) {
          return [
            {'eventEntry': 10, 'prerequisite_event': 20},
            {'eventEntry': 20, 'prerequisite_event': 10},
          ];
        }
        return const [];
      },
    );
    final store = InMemoryIntegrityIssueStore();
    final report = await _useCase(
      db,
      store: store,
      rules: const [
        IntegrityRuleId.referenceLootBroken,
        IntegrityRuleId.poolEventBroken,
      ],
    ).execute(texts: FoxyTexts.chinese);
    final issues = store.issuesFor(report.scanId);

    final referenceCycles = issues
        .where(
          (issue) =>
              issue.rule == IntegrityRuleId.referenceLootBroken &&
              issue.reason.contains('循环'),
        )
        .toList();
    expect(referenceCycles.map((issue) => issue.recordKey), [
      'Entry=100 · Item=4',
      'Entry=200 · Item=2',
    ]);
    expect(referenceCycles.first.keyValues, {'Entry': 100, 'Item': 4});

    final poolCycles = issues
        .where(
          (issue) =>
              issue.rule == IntegrityRuleId.poolEventBroken &&
              issue.table == 'pool_pool' &&
              issue.reason.contains('循环'),
        )
        .toList();
    expect(poolCycles.map((issue) => issue.keyValues['mother_pool']), [
      500,
      501,
    ]);
    expect(poolCycles.first.keyValues['pool_id'], 501);
    expect(
      const RouteResolver().resolveDetail(
        poolCycles.first.table,
        poolCycles.first.keyValues,
      ),
      isNotNull,
    );

    final eventCycles = issues
        .where(
          (issue) =>
              issue.rule == IntegrityRuleId.poolEventBroken &&
              issue.table == 'game_event_prerequisite' &&
              issue.reason.contains('循环'),
        )
        .toList();
    expect(eventCycles.map((issue) => issue.keyValues['eventEntry']), [10, 20]);

    final referenceResult = report.ruleResults.firstWhere(
      (result) => result.rule == IntegrityRuleId.referenceLootBroken,
    );
    expect(referenceResult.totalCount, 2);
    final eventResult = report.ruleResults.firstWhere(
      (result) => result.rule == IntegrityRuleId.poolEventBroken,
    );
    expect(eventResult.totalCount, 4);
  });

  test('keeps one cycle edge per node and skips bridges', () async {
    final db = _FakeDb(
      {
        'pool_pool': ['mother_pool', 'pool_id'],
      },
      handler: (sql, params, db) => [
        {'mother_pool': 1, 'pool_id': 2},
        {'mother_pool': 2, 'pool_id': 3},
        {'mother_pool': 3, 'pool_id': 2},
        {'mother_pool': 3, 'pool_id': 4},
        {'mother_pool': 4, 'pool_id': 2},
        {'mother_pool': 5, 'pool_id': 1},
        {'mother_pool': 5, 'pool_id': 5},
      ],
    );
    final store = InMemoryIntegrityIssueStore();
    final report = await _useCase(
      db,
      store: store,
      rules: const [IntegrityRuleId.poolEventBroken],
    ).execute(texts: FoxyTexts.chinese);

    expect(store.issuesFor(report.scanId).map((issue) => issue.keyValues), [
      {'mother_pool': 2, 'pool_id': 3},
      {'mother_pool': 3, 'pool_id': 2},
      {'mother_pool': 4, 'pool_id': 2},
      {'mother_pool': 5, 'pool_id': 5},
    ]);
  });

  test('honors cancellation queued as the last cycle page arrives', () async {
    final token = IntegrityCancelToken();
    final db = _FakeDb(
      {
        'pool_pool': ['mother_pool', 'pool_id'],
      },
      handler: (sql, params, db) {
        // Like a UI event, cancellation cannot run during synchronous traversal.
        Timer.run(token.cancel);
        return [
          for (var i = 1; i < IntegrityCheckUseCase.cycleScanBatchSize; i++)
            {'mother_pool': i, 'pool_id': i + 1},
        ];
      },
    );
    final store = InMemoryIntegrityIssueStore();
    final report = await _useCase(
      db,
      store: store,
      rules: const [IntegrityRuleId.poolEventBroken],
    ).execute(texts: FoxyTexts.chinese, cancelToken: token);

    expect(report.cancelled, isTrue);
    expect(await store.loadLatestReport(), isNull);
  });

  test(
    'pages through every cycle scan row instead of truncating at a cap',
    () async {
      const batch = IntegrityCheckUseCase.cycleScanBatchSize;
      const chainLength = 10000;
      var referencePages = 0;
      final db = _FakeDb(
        _allTables(),
        handler: (sql, params, db) {
          if (sql.contains("FROM `reference_loot_template` t") &&
              sql.contains('t.`Reference` > 0') &&
              !sql.contains('NOT EXISTS')) {
            final start = params.isEmpty ? 1 : (params.first as int) + 1;
            referencePages++;
            // Only the last two nodes form a cycle.
            final last = (start + batch - 1).clamp(0, chainLength + 2);
            return [
              for (var i = start; i <= last; i++)
                {
                  'Entry': i,
                  'Item': 1,
                  'Reference': i == chainLength + 2 ? i - 1 : i + 1,
                },
            ];
          }
          return const [];
        },
      );
      final store = InMemoryIntegrityIssueStore();
      final report = await _useCase(
        db,
        store: store,
        rules: const [IntegrityRuleId.referenceLootBroken],
      ).execute(texts: FoxyTexts.chinese);

      expect(referencePages, (chainLength + 2) ~/ batch + 1);
      final cycles = store
          .issuesFor(report.scanId)
          .where((issue) => issue.reason.contains('循环'))
          .toList();
      expect(cycles.map((issue) => issue.keyValues['Entry']), [
        chainLength + 1,
        chainLength + 2,
      ]);
      expect(
        report.ruleResults.single.totalCount,
        2,
        reason: 'the acyclic prefix must not count as cycles',
      );
    },
  );

  test('reports custom items missing from Item.dbc with exact total', () async {
    final db = _FakeDb(
      _allTables(),
      handler: (sql, params, db) {
        if (sql.contains('NOT EXISTS (SELECT 1 FROM `$_schema`.`dbc_item` d')) {
          return [
            {'entry': 49521},
            {'entry': 49522},
            {'entry': 49523},
          ];
        }
        return const [];
      },
    );
    final store = InMemoryIntegrityIssueStore();
    final report = await _useCase(
      db,
      store: store,
      rules: const [IntegrityRuleId.itemNotSyncedDbc],
    ).execute(texts: FoxyTexts.chinese);
    final issues = store.issuesFor(report.scanId);

    expect(issues, hasLength(3));
    expect(report.ruleResults.single.totalCount, 3);
    expect(issues.first.rule, IntegrityRuleId.itemNotSyncedDbc);
    expect(issues.first.table, 'item_template');
    expect(issues.first.reason, contains('Item.dbc'));
    expect(issues.first.recordKey, '49521');
    expect(issues.first.severity, IntegritySeverity.warning);
    final sql = db
        .dataCalls()
        .firstWhere(
          (call) =>
              call.sql.contains('LIMIT ${IntegrityCheckUseCase.scanBatchSize}'),
        )
        .sql;
    expect(sql, contains('dbc_item'));
  });

  test(
    'checks only quest relation columns without relying on world-to-DBC edges',
    () async {
      const quest = ColumnSemantics.reference(
        label: FoxyMessage.literal('任务'),
        reference: ColumnReference(table: 'quest_template', column: 'ID'),
      );
      final graph = ReferenceGraph.fromSemantics(const {
        'creature_queststarter': {'quest': quest, 'otherQuest': quest},
      });
      final db = _FakeDb({
        'creature_queststarter': ['id', 'quest', 'otherQuest'],
        'quest_template': ['ID'],
      });
      await IntegrityCheckUseCase(
        graph: graph,
        routeKeyColumnsFor: const RouteResolver().routeKeyColumns,
        query: db.query,
        issueStore: InMemoryIntegrityIssueStore(),
        rules: const [IntegrityRuleId.questRelationMissing],
      ).execute(texts: FoxyTexts.chinese);

      final sql = db.dataCalls().single.sql;
      expect(sql, contains('FROM `creature_queststarter` t'));
      expect(sql, contains('FROM `quest_template` d WHERE d.`ID` = t.`quest`'));
    },
  );

  test(
    'creature checks follow the configured target, mode and conditions',
    () async {
      final graph = ReferenceGraph.fromSemantics(
        const {},
        supplementalEdges: const [
          ReferenceEdge(
            sourceTable: 'creature_template',
            sourceColumn: 'lootid',
            fieldLabel: FoxyMessage.literal('生物掉落模板'),
            targetTable: 'custom_loot',
            targetColumn: 'LootKey',
            conditions: [ColumnSemanticCondition.equals('kind', 3)],
            matchMode: ReferenceMatchMode.signed,
          ),
        ],
      );
      final db = _FakeDb(
        {
          'creature_template': ['entry', 'lootid', 'kind', 'gossip_menu_id'],
          'creature_loot_template': ['Entry'],
          'gossip_menu': ['MenuID'],
          'custom_loot': ['LootKey'],
        },
        handler: (_, _, _) => [
          {'entry': 1, 'lootid': -5, 'kind': 3},
        ],
      );
      final store = InMemoryIntegrityIssueStore();
      final report = await IntegrityCheckUseCase(
        graph: graph,
        routeKeyColumnsFor: const RouteResolver().routeKeyColumns,
        query: db.query,
        issueStore: store,
        rules: const [IntegrityRuleId.creatureConfigBroken],
      ).execute(texts: FoxyTexts.chinese);

      final call = db.dataCalls().single;
      expect(call.sql, contains('t.`kind` = ?'));
      expect(call.sql.split(' FROM ').first, isNot(contains('t.`kind`')));
      expect(call.params, [3]);
      expect(
        call.sql,
        contains('FROM `custom_loot` d WHERE d.`LootKey` = ABS(t.`lootid`)'),
      );
      expect(
        store.issuesFor(report.scanId).single.reason,
        '掉落编号 lootid = -5 在 custom_loot 中不存在',
      );
    },
  );

  test('checks world-to-DBC edges against imported DBC tables only', () async {
    final db = _FakeDb(
      _allTables(),
      handler: (sql, params, db) {
        if (sql.contains('FROM `$_schema`.`dbc_item_extended_cost` d')) {
          return [
            {'entry': 7, 'item': 1205, 'ExtendedCost': 99},
          ];
        }
        return const [];
      },
    );
    final store = InMemoryIntegrityIssueStore();
    final report = await _useCase(
      db,
      store: store,
      rules: const [IntegrityRuleId.worldDbcReferenceMissing],
    ).execute(texts: FoxyTexts.chinese);
    final issues = store.issuesFor(report.scanId);

    expect(report.skippedDbcTables, isEmpty);
    expect(issues, hasLength(1));
    final issue = issues.single;
    expect(issue.rule, IntegrityRuleId.worldDbcReferenceMissing);
    expect(issue.table, 'npc_vendor');
    expect(issue.reason, contains('99'));
    expect(issue.reason, contains('ItemExtendedCost.dbc'));
    expect(issue.keyValues['ExtendedCost'], 99);
  });

  test(
    'also checks world *_dbc override tables when present alongside foxy.dbc_*',
    () async {
      final tables = {
        ..._allTables(),
        'spell_linked_spell': const ['spell_trigger', 'spell_effect', 'type'],
        'dbc_spell': const ['ID'],
        'spell_dbc': const ['ID'],
        'factiontemplate_dbc': const ['ID'],
      };
      final db = _FakeDb(tables);
      final graph = ReferenceGraph.fromSemantics({
        'creature_template': const {
          'faction': ColumnSemantics.reference(
            label: FoxyMessage.literal('阵营模板'),
            reference: ColumnReference(
              table: 'foxy.dbc_faction_template',
              column: 'ID',
            ),
          ),
        },
        'spell_linked_spell': {
          'spell_trigger': GameDataFieldSemantics
              .values['spell_linked_spell']!['spell_trigger']!,
        },
      });
      final report = await IntegrityCheckUseCase(
        graph: graph,
        routeKeyColumnsFor: const RouteResolver().routeKeyColumns,
        query: db.query,
        issueStore: InMemoryIntegrityIssueStore(),
        rules: const [IntegrityRuleId.worldDbcReferenceMissing],
      ).execute(texts: FoxyTexts.chinese);

      expect(report.skippedDbcTables, isEmpty);
      final spellCall = db.dataCalls().singleWhere(
        (call) => call.sql.contains('FROM `spell_linked_spell` t'),
      );
      expect(
        spellCall.sql,
        contains(
          'NOT EXISTS (SELECT 1 FROM `$_schema`.`dbc_spell` d '
          'WHERE d.`ID` = ABS(t.`spell_trigger`))',
        ),
      );
      expect(
        spellCall.sql,
        contains(
          'NOT EXISTS (SELECT 1 FROM `spell_dbc` d1 '
          'WHERE d1.`ID` = ABS(t.`spell_trigger`))',
        ),
      );

      final factionCall = db.dataCalls().singleWhere(
        (call) => call.sql.contains('FROM `creature_template` t'),
      );
      expect(
        factionCall.sql,
        contains(
          'NOT EXISTS (SELECT 1 FROM `$_schema`.`dbc_faction_template` d '
          'WHERE d.`ID` = t.`faction`)',
        ),
      );
      expect(
        factionCall.sql,
        contains(
          'NOT EXISTS (SELECT 1 FROM `factiontemplate_dbc` d1 '
          'WHERE d1.`ID` = t.`faction`)',
        ),
      );
    },
  );

  test(
    'still skips missing foxy.dbc_* even when world *_dbc override exists',
    () async {
      final tables = {
        ..._allTables(),
        'spell_linked_spell': const ['spell_trigger', 'spell_effect', 'type'],
        'spell_dbc': const ['ID'],
      };
      final db = _FakeDb(tables);
      final graph = ReferenceGraph.fromSemantics({
        'spell_linked_spell': {
          'spell_trigger': GameDataFieldSemantics
              .values['spell_linked_spell']!['spell_trigger']!,
        },
      });
      final report = await IntegrityCheckUseCase(
        graph: graph,
        routeKeyColumnsFor: const RouteResolver().routeKeyColumns,
        query: db.query,
        issueStore: InMemoryIntegrityIssueStore(),
        rules: const [IntegrityRuleId.worldDbcReferenceMissing],
      ).execute(texts: FoxyTexts.chinese);

      expect(report.skippedDbcTables.map((table) => table.fileName), [
        'Spell.dbc',
      ]);
      expect(db.dataCalls(), isEmpty);
    },
  );

  test('stops early when cancelled, deletes partial rows, and preserves prior scan', () async {
    final db = _FakeDb(
      _allTables(),
      handler: (sql, params, db) {
        if (sql.contains("FROM `creature_loot_template` t") &&
            _isDirectLoot(sql, params)) {
          return [
            {'Entry': 409, 'Item': 4828, 'Reference': 0},
          ];
        }
        return const [];
      },
    );
    final store = InMemoryIntegrityIssueStore();
    const existing = IntegrityReport(
      scanId: 'previous-scan',
      ruleResults: [
        IntegrityRuleResult(
          rule: IntegrityRuleId.lootItemMissing,
          totalCount: 1,
        ),
      ],
      skippedDbcTables: [],
      scannedTableCount: 1,
      scannedRuleCount: 1,
    );
    await store.storeReport(existing);

    final token = IntegrityCancelToken();
    final report =
        await _useCase(
          db,
          store: store,
          scanIdGenerator: () => 'cancelled-scan',
        ).execute(
          texts: FoxyTexts.chinese,
          cancelToken: token,
          onProgress: (progress) {
            if (progress.completedRules >= 1) token.cancel();
          },
        );

    expect(report.cancelled, isTrue);
    expect(report.scanId, isEmpty);
    expect(report.scannedRuleCount, lessThan(IntegrityRuleId.values.length));
    expect(report.scannedRuleCount, 1);
    expect(report.ruleResults, hasLength(1));
    expect(store.deletedScans, contains('cancelled-scan'));
    expect(store.issuesFor('cancelled-scan'), isEmpty);
    expect((await store.loadLatestReport())?.scanId, 'previous-scan');
  });

  test(
    'a failed query removes flushed rows and keeps the prior report',
    () async {
      final store = InMemoryIntegrityIssueStore();
      final previous = await _useCase(
        _FakeDb({}),
        store: store,
        rules: const [],
        scanIdGenerator: () => 'previous',
      ).execute(texts: FoxyTexts.chinese);
      final failure = StateError('query failed');
      final db = _FakeDb(
        _allTables(),
        handler: (sql, params, db) {
          if (sql.contains('FROM `npc_vendor` t') &&
              sql.contains('FROM `item_template` d')) {
            return [
              {'entry': 1205, 'item': 19019},
            ];
          }
          if (sql.contains('FROM `item_template` t')) {
            expect(
              store.issuesFor('failed').single.rule,
              IntegrityRuleId.vendorItemMissing,
            );
            throw failure;
          }
          return const [];
        },
      );
      final scan = _useCase(
        db,
        store: store,
        scanIdGenerator: () => 'failed',
        rules: const [
          IntegrityRuleId.vendorItemMissing,
          IntegrityRuleId.itemNotSyncedDbc,
        ],
      );
      await expectLater(
        scan.execute(texts: FoxyTexts.chinese),
        throwsA(same(failure)),
      );
      expect(store.issuesFor('failed'), isEmpty);
      expect(await store.loadLatestReport(), same(previous));
    },
  );

  test('orphaned addons retain their GUID without a broken repair link', () async {
    final db = _FakeDb(
      {
        'creature_addon': ['guid', 'path_id'],
        'creature': ['guid'],
        'gameobject_addon': ['guid'],
      },
      handler: (sql, params, db) => [
        {'guid': 8101},
      ],
    );
    final store = InMemoryIntegrityIssueStore();
    final scan = _useCase(
      db,
      store: store,
      rules: const [IntegrityRuleId.spawnReferenceBroken],
    );
    final report = await scan.execute(texts: FoxyTexts.chinese);
    // Missing target tables must not turn every row into a dangling reference.
    expect(report.errorCount, 1);
    final page = await scan.queryPage(
      scanId: report.scanId,
      page: 1,
      pageSize: 10,
      query: '8101',
    );
    final issue = page.items.single;
    expect(issue.table, 'creature_addon');
    expect(issue.recordKey, '8101');
    expect(issue.canLocate, isFalse);
  });

  test('supports dense composite keys in keyValues for routing', () async {
    final db = _FakeDb(
      _allTables(),
      handler: (sql, params, db) {
        if (sql.contains("FROM `creature_loot_template` t") &&
            _isDirectLoot(sql, params)) {
          return [
            {'Entry': 409, 'Item': 4828, 'Reference': 0, 'GroupId': 3},
          ];
        }
        return const [];
      },
    );
    final store = InMemoryIntegrityIssueStore();
    final report = await _useCase(
      db,
      store: store,
      rules: const [IntegrityRuleId.lootItemMissing],
    ).execute(texts: FoxyTexts.chinese);

    final issue = store.issuesFor(report.scanId).single;
    expect(issue.recordKey, 'Entry=409 · Item=4828');
    final resolved = const RouteResolver().resolveDetail(
      issue.table,
      issue.keyValues,
    );
    expect(resolved, isNotNull);
    expect(resolved!.isDetailRoute, isTrue);
    expect(issue.canLocate, isTrue);
  });

  test(
    'applies float tolerance to loot group chance and formats up to 4 decimals',
    () async {
      final db = _FakeDb(
        _allTables(),
        handler: (sql, params, db) {
          if (sql.contains("FROM `skinning_loot_template` t") &&
              sql.contains('GROUP BY')) {
            return [
              {
                'Entry': 745,
                'GroupId': 1,
                'Item': 4234,
                'total_chance': 100.002,
              },
              {
                'Entry': 746,
                'GroupId': 2,
                'Item': 4235,
                'total_chance': 100.0015,
              },
              {
                'Entry': 747,
                'GroupId': 3,
                'Item': 4236,
                'total_chance': 100.001001,
              },
            ];
          }
          return const [];
        },
      );
      final store = InMemoryIntegrityIssueStore();
      final report = await _useCase(
        db,
        store: store,
        rules: const [IntegrityRuleId.lootGroupChanceExceeded],
      ).execute(texts: FoxyTexts.chinese);

      final chanceCalls = db
          .dataCalls()
          .where((call) => call.sql.contains("FROM `skinning_loot_template` t"))
          .toList();
      expect(chanceCalls, hasLength(1));
      expect(
        chanceCalls.single.sql,
        contains(
          'HAVING SUM(t.`Chance`) > '
          '${IntegrityCheckUseCase.lootGroupChanceLimit}',
        ),
      );

      expect(store.issuesFor(report.scanId).map((issue) => issue.reason), [
        '分组 1 概率合计 100.002%，超过 100%',
        '分组 2 概率合计 100.0015%，超过 100%',
        '分组 3 概率合计 100.001%，超过 100%',
      ]);
    },
  );

  test(
    'uses a composite keyset cursor for multi-page reference scans',
    () async {
      const batch = IntegrityCheckUseCase.scanBatchSize;
      var pages = 0;
      final db = _FakeDb(
        {
          'creature_loot_template': const [
            'Entry',
            'Item',
            'Reference',
            'Chance',
            'GroupId',
          ],
          'item_template': const ['entry'],
        },
        uniqueKeys: const {
          'creature_loot_template': ['Entry', 'Item'],
        },
        handler: (sql, params, db) {
          if (!sql.contains('FROM `creature_loot_template` t') ||
              !sql.contains('NOT EXISTS')) {
            return const [];
          }
          pages++;
          if (pages == 1) {
            return [
              for (var i = 0; i < batch; i++) {'Entry': 1, 'Item': i + 1},
            ];
          }
          if (pages == 2) {
            return [
              {'Entry': 2, 'Item': 1},
              {'Entry': 2, 'Item': 2},
            ];
          }
          return const [];
        },
      );
      final store = InMemoryIntegrityIssueStore();
      final report = await _useCase(
        db,
        store: store,
        rules: const [IntegrityRuleId.lootItemMissing],
      ).execute(texts: FoxyTexts.chinese);

      expect(report.ruleResults.single.totalCount, batch + 2);
      final calls = db
          .dataCalls()
          .where(
            (call) =>
                call.sql.contains('FROM `creature_loot_template` t') &&
                call.sql.contains('NOT EXISTS'),
          )
          .toList();
      expect(calls, hasLength(2));
      expect(calls.first.sql, isNot(contains('OFFSET')));
      expect(calls.first.sql, isNot(contains(') > (')));
      expect(calls.last.sql, contains('(t.`Entry`, t.`Item`) > (?, ?)'));
      expect(calls.last.sql, isNot(contains('OFFSET')));
      expect(calls.first.params, [0]);
      expect(calls.last.params, [0, 1, batch]);
    },
  );

  test('uses a keyset cursor for item/DBC sync scans', () async {
    const batch = IntegrityCheckUseCase.scanBatchSize;
    var pages = 0;
    final db = _FakeDb(
      {
        'item_template': const ['entry'],
        'dbc_item': const ['ID'],
      },
      uniqueKeys: const {
        'item_template': ['entry'],
      },
      handler: (sql, params, db) {
        if (!sql.contains('FROM `item_template` t') ||
            !sql.contains('NOT EXISTS') ||
            !sql.contains('dbc_item')) {
          return const [];
        }
        pages++;
        if (pages == 1) {
          return [
            for (var i = 0; i < batch; i++) {'entry': i + 1},
          ];
        }
        return const [];
      },
    );
    final store = InMemoryIntegrityIssueStore();
    final report = await _useCase(
      db,
      store: store,
      rules: const [IntegrityRuleId.itemNotSyncedDbc],
    ).execute(texts: FoxyTexts.chinese);

    expect(report.ruleResults.single.totalCount, batch);
    final calls = db
        .dataCalls()
        .where(
          (call) =>
              call.sql.contains('FROM `item_template` t') &&
              call.sql.contains('NOT EXISTS'),
        )
        .toList();
    expect(calls, hasLength(2));
    expect(calls.first.sql, contains('ORDER BY t.`entry`'));
    expect(calls.first.sql, isNot(contains('OFFSET')));
    expect(calls.last.sql, contains('t.`entry` > ?'));
    expect(calls.last.sql, isNot(contains('OFFSET')));
    expect(calls.last.params, [batch]);
  });

  test('keysets grouped loot scans before GROUP BY', () async {
    const batch = IntegrityCheckUseCase.scanBatchSize;
    var pages = 0;
    final db = _FakeDb(
      {
        'creature_loot_template': const [
          'Entry',
          'Item',
          'Reference',
          'Chance',
          'GroupId',
        ],
      },
      handler: (sql, params, db) {
        if (!sql.contains('FROM `creature_loot_template` t') ||
            !sql.contains('HAVING SUM')) {
          return const [];
        }
        pages++;
        if (pages == 1) {
          return [
            for (var i = 1; i <= batch; i++)
              {'Entry': i, 'GroupId': 1, 'Item': 1, 'total_chance': 101},
          ];
        }
        if (pages == 2) {
          return [
            {'Entry': batch + 1, 'GroupId': 2, 'Item': 1, 'total_chance': 102},
          ];
        }
        return const [];
      },
    );
    final store = InMemoryIntegrityIssueStore();
    final report = await _useCase(
      db,
      store: store,
      rules: const [IntegrityRuleId.lootGroupChanceExceeded],
    ).execute(texts: FoxyTexts.chinese);

    expect(report.ruleResults.single.totalCount, batch + 1);
    final calls = db
        .dataCalls()
        .where(
          (call) =>
              call.sql.contains('FROM `creature_loot_template` t') &&
              call.sql.contains('HAVING SUM'),
        )
        .toList();
    expect(calls, hasLength(2));
    final sql = calls.last.sql;
    const predicate = '(t.`Entry`, t.`GroupId`) > (?, ?)';
    expect(sql, contains(predicate));
    expect(sql.indexOf(predicate), lessThan(sql.indexOf('GROUP BY')));
    expect(sql.indexOf('GROUP BY'), lessThan(sql.indexOf('HAVING')));
    expect(sql, isNot(contains('OFFSET')));
    expect(calls.last.params, [batch, 1]);
  });

  test('falls back to OFFSET when a unique key column is nullable', () async {
    final db = _FakeDb(
      {
        'creature_loot_template': const [
          'Entry',
          'Item',
          'Reference',
          'Chance',
          'GroupId',
        ],
        'item_template': const ['entry'],
      },
      uniqueKeys: const {
        'creature_loot_template': ['Entry', 'Item'],
      },
      nullableColumns: const {
        'creature_loot_template': {'Entry', 'Item'},
      },
      handler: (sql, params, db) {
        if (sql.contains('FROM `creature_loot_template` t') &&
            sql.contains('NOT EXISTS')) {
          return [
            {'Entry': 1, 'Item': 2},
          ];
        }
        return const [];
      },
    );
    final store = InMemoryIntegrityIssueStore();
    final report = await _useCase(
      db,
      store: store,
      rules: const [IntegrityRuleId.lootItemMissing],
    ).execute(texts: FoxyTexts.chinese);

    expect(report.ruleResults.single.totalCount, 1);
    final call = db.dataCalls().firstWhere(
      (call) =>
          call.sql.contains('FROM `creature_loot_template` t') &&
          call.sql.contains('NOT EXISTS'),
    );
    expect(
      call.sql,
      contains('LIMIT ${IntegrityCheckUseCase.scanBatchSize} OFFSET 0'),
    );
    expect(call.sql, isNot(contains(') > (')));
  });

  test('pages cycle scans with a composite keyset cursor', () async {
    const batch = IntegrityCheckUseCase.cycleScanBatchSize;
    var pages = 0;
    final db = _FakeDb(
      {
        'pool_pool': const ['mother_pool', 'pool_id'],
      },
      uniqueKeys: const {
        'pool_pool': ['mother_pool', 'pool_id'],
      },
      handler: (sql, params, db) {
        if (!sql.contains('FROM `pool_pool` t')) return const [];
        pages++;
        if (pages == 1) {
          return [
            for (var i = 0; i < batch; i++)
              {'mother_pool': i + 1, 'pool_id': i + 2},
          ];
        }
        if (pages == 2) {
          return [
            {'mother_pool': 2000, 'pool_id': 2001},
            {'mother_pool': 2001, 'pool_id': 2000},
          ];
        }
        return const [];
      },
    );
    final store = InMemoryIntegrityIssueStore();
    final report = await _useCase(
      db,
      store: store,
      rules: const [IntegrityRuleId.poolEventBroken],
    ).execute(texts: FoxyTexts.chinese);

    final cycles = store
        .issuesFor(report.scanId)
        .where((issue) => issue.reason.contains('循环'))
        .toList();
    expect(cycles.map((issue) => issue.keyValues['mother_pool']), [2000, 2001]);
    final calls = db
        .dataCalls()
        .where((call) => call.sql.contains('FROM `pool_pool` t'))
        .toList();
    expect(calls, hasLength(2));
    expect(calls.last.sql, contains('(t.`mother_pool`, t.`pool_id`) > (?, ?)'));
    expect(calls.last.sql, isNot(contains('OFFSET')));
    expect(calls.last.params, [batch, batch + 1]);
  });

  test('pages keyless cycle scans with a distinct projection cursor', () async {
    const batch = IntegrityCheckUseCase.cycleScanBatchSize;
    var pages = 0;
    final db = _FakeDb(
      {
        'pool_pool': const ['mother_pool', 'pool_id'],
      },
      handler: (sql, params, db) {
        if (!sql.contains('FROM `pool_pool` t')) return const [];
        pages++;
        if (pages == 1) {
          return [
            for (var i = 0; i < batch; i++)
              {'mother_pool': i + 1, 'pool_id': i + 2},
          ];
        }
        if (pages == 2) {
          return [
            {'mother_pool': 2000, 'pool_id': 2001},
            {'mother_pool': 2001, 'pool_id': 2000},
          ];
        }
        return const [];
      },
    );
    final store = InMemoryIntegrityIssueStore();
    final report = await _useCase(
      db,
      store: store,
      rules: const [IntegrityRuleId.poolEventBroken],
    ).execute(texts: FoxyTexts.chinese);

    final cycles = store
        .issuesFor(report.scanId)
        .where((issue) => issue.reason.contains('循环'))
        .toList();
    expect(cycles.map((issue) => issue.keyValues['mother_pool']), [2000, 2001]);
    final calls = db
        .dataCalls()
        .where((call) => call.sql.contains('FROM `pool_pool` t'))
        .toList();
    expect(calls, hasLength(2));
    expect(calls.first.sql, contains('SELECT DISTINCT'));
    expect(calls.last.sql, contains('SELECT DISTINCT'));
    expect(calls.last.sql, contains('(t.`mother_pool`, t.`pool_id`) > (?, ?)'));
    expect(calls.last.sql, isNot(contains('OFFSET')));
    expect(calls.last.params, [batch, batch + 1]);
  });

  test('keysets keyless reference loot cycles by grouped edge keys', () async {
    final db = _FakeDb(
      _allTables(),
      handler: (sql, params, db) {
        if (sql.contains("FROM `reference_loot_template` t") &&
            sql.contains('t.`Reference` > 0') &&
            !sql.contains('NOT EXISTS')) {
          return [
            {'Entry': 100, 'Item': 4, 'Reference': 200},
            {'Entry': 200, 'Item': 2, 'Reference': 100},
          ];
        }
        return const [];
      },
    );
    final store = InMemoryIntegrityIssueStore();
    final report = await _useCase(
      db,
      store: store,
      rules: const [IntegrityRuleId.referenceLootBroken],
    ).execute(texts: FoxyTexts.chinese);

    expect(report.ruleResults.single.totalCount, 2);
    final call = db.dataCalls().firstWhere(
      (call) =>
          call.sql.contains("FROM `reference_loot_template` t") &&
          call.sql.contains('t.`Reference` > 0') &&
          !call.sql.contains('NOT EXISTS'),
    );
    expect(call.sql, contains('MIN(t.`Item`) AS `Item`'));
    expect(call.sql, contains('GROUP BY t.`Entry`, t.`Reference`'));
    expect(call.sql, isNot(contains('OFFSET')));
  });

  test('partitions keyless reference scans by an indexed column', () async {
    final db = _FakeDb(
      {
        'creature_loot_template': const [
          'Entry',
          'Item',
          'Reference',
          'Chance',
          'GroupId',
        ],
        'item_template': const ['entry'],
      },
      indexes: const {
        'creature_loot_template': ['Entry'],
      },
      handler: (sql, params, db) {
        if (sql.contains('SELECT DISTINCT t.`Entry`') &&
            sql.contains('FROM `creature_loot_template` t')) {
          return [
            {'Entry': 1},
            {'Entry': 2},
          ];
        }
        if (sql.contains('FROM `creature_loot_template` t') &&
            sql.contains('NOT EXISTS') &&
            sql.contains('t.`Entry` IN (?, ?)')) {
          return [
            {'Entry': 1, 'Item': 10},
            {'Entry': 2, 'Item': 20},
          ];
        }
        return const [];
      },
    );
    final store = InMemoryIntegrityIssueStore();
    final report = await _useCase(
      db,
      store: store,
      rules: const [IntegrityRuleId.lootItemMissing],
    ).execute(texts: FoxyTexts.chinese);

    expect(report.ruleResults.single.totalCount, 2);
    final issues = store.issuesFor(report.scanId);
    expect(issues.map((issue) => issue.keyValues['Entry']), [1, 2]);
    final outer = db.dataCalls().firstWhere(
      (call) => call.sql.contains('SELECT DISTINCT t.`Entry`'),
    );
    expect(outer.sql, contains("ORDER BY `Entry`"));
    expect(outer.sql, isNot(contains('OFFSET')));
    final inner = db.dataCalls().firstWhere(
      (call) =>
          call.sql.contains('NOT EXISTS') &&
          call.sql.contains('t.`Entry` IN (?, ?)'),
    );
    expect(inner.params, [0, 1, 2]);
    expect(
      inner.sql,
      contains('LIMIT ${IntegrityCheckUseCase.scanBatchSize} OFFSET 0'),
    );
  });
}

const _schema = Database.foxySchema;

// Use real world references, with only the two DBC fields in the fixture.
final _graph = ReferenceGraph.fromSemantics(
  const {},
  supplementalEdges: [
    for (final edge in ReferenceGraph.fromSemantics(
      GameDataFieldSemantics.values,
    ).allEdges)
      if (!edge.isTargetDbcTable ||
          const {
            ('npc_vendor', 'ExtendedCost'),
            ('creature_template', 'faction'),
          }.contains((edge.sourceTable, edge.sourceColumn)))
        edge,
  ],
);

Map<String, List<String>> _allTables() => {
  for (final table in const [
    'creature_loot_template',
    'disenchant_loot_template',
    'fishing_loot_template',
    'gameobject_loot_template',
    'item_loot_template',
    'mail_loot_template',
    'milling_loot_template',
    'pickpocketing_loot_template',
    'prospecting_loot_template',
    'reference_loot_template',
    'skinning_loot_template',
    'spell_loot_template',
  ])
    table: const ['Entry', 'Item', 'Reference', 'Chance', 'GroupId'],
  'item_template': const ['entry', 'name'],
  'npc_vendor': const ['entry', 'item', 'ExtendedCost'],
  'game_event_npc_vendor': const ['eventEntry', 'guid', 'slot', 'item'],
  'creature_queststarter': const ['id', 'quest'],
  'creature_questender': const ['id', 'quest'],
  'gameobject_queststarter': const ['id', 'quest'],
  'gameobject_questender': const ['id', 'quest'],
  'game_event_creature_quest': const ['eventEntry', 'id', 'quest'],
  'game_event_gameobject_quest': const ['eventEntry', 'id', 'quest'],
  'game_event_seasonal_questrelation': const ['eventEntry', 'questId'],
  'creature_template': const ['entry', 'lootid', 'gossip_menu_id', 'faction'],
  'gossip_menu': const ['MenuID', 'TextID'],
  'pool_template': const ['entry'],
  'pool_pool': const ['pool_id', 'mother_pool'],
  'pool_creature': const ['guid', 'pool_entry'],
  'pool_gameobject': const ['guid', 'pool_entry'],
  'pool_quest': const ['entry', 'pool_entry'],
  'game_event': const ['eventEntry'],
  'game_event_pool': const ['eventEntry', 'pool_entry'],
  'game_event_prerequisite': const ['eventEntry', 'prerequisite_event'],
  'quest_template': const ['ID'],
  'gameobject_template': const ['entry'],
  'dbc_item': const ['ID'],
  'dbc_item_extended_cost': const ['ID'],
  'dbc_faction_template': const ['ID'],
};

bool _isDirectLoot(String sql, List<Object?> params) =>
    sql.contains('t.`Reference` = ?') && params.firstOrNull == 0;

IntegrityCheckUseCase _useCase(
  _FakeDb db, {
  InMemoryIntegrityIssueStore? store,
  String Function()? scanIdGenerator,
  List<IntegrityRuleId>? rules,
}) {
  return IntegrityCheckUseCase(
    graph: _graph,
    routeKeyColumnsFor: const RouteResolver().routeKeyColumns,
    query: db.query,
    issueStore: store ?? InMemoryIntegrityIssueStore(),
    scanIdGenerator: scanIdGenerator,
    rules: rules,
  );
}

final class _FakeDb {
  /// Bare physical table name -> columns.
  final Map<String, List<String>> tables;

  /// Optional bare table name -> primary-key columns in index order.
  final Map<String, List<String>> uniqueKeys;

  /// Optional bare table name -> non-unique index columns in index order.
  final Map<String, List<String>> indexes;

  /// Optional bare table name -> nullable column names.
  final Map<String, Set<String>> nullableColumns;

  /// Optional handler for non-metadata queries; returns rows.
  final List<Map<String, Object?>> Function(
    String sql,
    List<Object?> params,
    _FakeDb db,
  )?
  handler;

  final calls = <_QueryCall>[];

  _FakeDb(
    this.tables, {
    this.uniqueKeys = const {},
    this.indexes = const {},
    this.nullableColumns = const {},
    this.handler,
  });

  List<_QueryCall> dataCalls() => [
    for (final call in calls)
      if (!call.sql.contains('information_schema')) call,
  ];

  Future<List<Map<String, Object?>>> query(
    String sql,
    List<Object?> params,
  ) async {
    calls.add(_QueryCall(sql, params));
    if (sql.contains('FROM information_schema.tables')) {
      final names = params.skip(1).cast<String>();
      return [
        for (final name in names)
          if (tables.containsKey(name))
            {'s': name.startsWith('dbc_') ? _schema : 'world', 't': name},
      ];
    }
    if (sql.contains('FROM information_schema.columns')) {
      final names = params.skip(1).cast<String>();
      return [
        for (final name in names)
          for (final column in tables[name] ?? const <String>[])
            {
              's': name.startsWith('dbc_') ? _schema : 'world',
              't': name,
              'c': column,
              'n': (nullableColumns[name]?.contains(column) ?? false)
                  ? 'YES'
                  : 'NO',
            },
      ];
    }
    if (sql.contains('FROM information_schema.statistics')) {
      final names = params.skip(1).cast<String>();
      return [
        for (final name in names) ...[
          for (final (index, column)
              in (uniqueKeys[name] ?? const <String>[]).indexed)
            {
              's': name.startsWith('dbc_') ? _schema : 'world',
              't': name,
              'i': 'PRIMARY',
              'c': column,
              'o': index + 1,
              'p': null,
              'u': 0,
            },
          for (final (index, column)
              in (indexes[name] ?? const <String>[]).indexed)
            {
              's': name.startsWith('dbc_') ? _schema : 'world',
              't': name,
              'i': 'idx_1',
              'c': column,
              'o': index + 1,
              'p': null,
              'u': 1,
            },
        ],
      ];
    }
    return handler?.call(sql, params, this) ?? const [];
  }
}

final class _QueryCall {
  final String sql;
  final List<Object?> params;

  const _QueryCall(this.sql, this.params);
}
