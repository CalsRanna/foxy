import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/catalog/reference_graph.dart';
import 'package:foxy/app/router/route_resolver.dart';
import 'package:foxy/feature/integrity/model/integrity_models.dart';
import 'package:foxy/feature/integrity/use_case/integrity_check_use_case.dart';
import 'package:foxy_agent/foxy_agent.dart';

void main() {
  test(
    'runs every rule on a clean database, reports progress, and skips no DBC',
    () async {
      final db = _FakeDb(_allTables());
      final progress = <IntegrityProgress>[];
      final report = await _useCase(db).execute(onProgress: progress.add);

      expect(report.cancelled, isFalse);
      expect(report.issues, isEmpty);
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
      ).execute(onProgress: progress.add);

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
    'reports missing loot items, vendor items, and out-of-range group chance',
    () async {
      final db = _FakeDb(
        _allTables(),
        handler: (sql, params, db) {
          if (sql.contains("FROM `creature_loot_template` t") &&
              sql.contains('t.`Reference` = 0')) {
            if (sql.contains('SELECT COUNT(*) AS total')) {
              return [
                {'total': 1},
              ];
            }
            return [
              {'Entry': 409, 'Item': 4828, 'Reference': 0},
            ];
          }
          if (sql.contains("FROM `npc_vendor` t") &&
              sql.contains('d.`entry` = t.`item`')) {
            if (sql.contains('SELECT COUNT(*) AS total')) {
              return [
                {'total': 1},
              ];
            }
            return [
              {'entry': 1205, 'item': 19019},
            ];
          }
          if (sql.contains(
                'HAVING SUM(t.`Chance`) > '
                '${IntegrityCheckUseCase.lootGroupChanceLimit}',
              ) &&
              sql.contains("FROM `creature_loot_template` t")) {
            if (sql.contains('FROM (SELECT 1 ')) {
              return [
                {'total': 1},
              ];
            }
            return [
              {'Entry': 8821, 'GroupId': 1, 'Item': 5, 'total_chance': 125.5},
            ];
          }
          if (sql.contains(
                'HAVING SUM(t.`Chance`) > '
                '${IntegrityCheckUseCase.lootGroupChanceLimit}',
              ) &&
              sql.contains("FROM `reference_loot_template` t")) {
            if (sql.contains('FROM (SELECT 1 ')) {
              return [
                {'total': 1},
              ];
            }
            return [
              {'Entry': 33001, 'GroupId': 2, 'Item': 5, 'total_chance': 101},
            ];
          }
          return const [];
        },
      );
      final report = await _useCase(
        db,
        rules: const [
          IntegrityRuleId.lootItemMissing,
          IntegrityRuleId.vendorItemMissing,
          IntegrityRuleId.lootGroupChanceExceeded,
        ],
      ).execute();

      final lootIssue = report.issues.firstWhere(
        (issue) => issue.rule == IntegrityRuleId.lootItemMissing,
      );
      expect(lootIssue.table, 'creature_loot_template');
      expect(lootIssue.tableLabel, '生物击杀掉落');
      expect(lootIssue.recordKey, 'Entry=409 · Item=4828');
      expect(lootIssue.reason, contains('4828'));
      expect(lootIssue.keyValues['Entry'], 409);
      expect(lootIssue.keyValues['Item'], 4828);
      expect(lootIssue.severity, IntegritySeverity.error);

      final vendorIssue = report.issues.firstWhere(
        (issue) => issue.rule == IntegrityRuleId.vendorItemMissing,
      );
      expect(vendorIssue.table, 'npc_vendor');
      expect(vendorIssue.recordKey, 'entry=1205 · item=19019');
      expect(vendorIssue.reason, contains('19019'));

      final chanceIssues = report.issues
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

      final lootCalls = db
          .dataCalls()
          .where(
            (call) =>
                call.sql.contains("FROM `creature_loot_template` t") &&
                call.sql.contains('t.`Reference` = 0'),
          )
          .toList();
      expect(lootCalls, hasLength(2));
      expect(lootCalls.first.sql, contains('SELECT COUNT(*) AS total'));
      expect(lootCalls.last.sql, contains('LIMIT 200'));
    },
  );

  test(
    'keeps scanning all tables after the display cap and reports exact totals',
    () async {
      final db = _FakeDb(
        _allTables(),
        handler: (sql, params, db) {
          final isCreature =
              sql.contains("FROM `creature_loot_template` t") &&
              sql.contains('t.`Reference` = 0');
          final isFishing =
              sql.contains("FROM `fishing_loot_template` t") &&
              sql.contains('t.`Reference` = 0');
          if (!isCreature && !isFishing) return const [];
          if (sql.contains('SELECT COUNT(*) AS total')) {
            return [
              {'total': isCreature ? 250 : 5},
            ];
          }
          expect(sql, contains('LIMIT 200'));
          return [
            for (var i = 0; i < 200; i++)
              {'Entry': isCreature ? i + 1 : 900 + i, 'Item': 4828},
          ];
        },
      );
      final report = await _useCase(
        db,
        rules: const [IntegrityRuleId.lootItemMissing],
      ).execute();

      final result = report.ruleResults.single;
      expect(result.totalCount, 255);
      expect(result.displayedCount, 200);
      expect(result.truncated, isTrue);
      expect(report.issues, hasLength(200));
      expect(report.totalIssueCount, 255);
      expect(report.errorCount, 255);
      expect(report.truncated, isTrue);

      final fishingCalls = db
          .dataCalls()
          .where((call) => call.sql.contains("FROM `fishing_loot_template` t"))
          .toList();
      expect(fishingCalls, hasLength(1));
      expect(fishingCalls.single.sql, contains('SELECT COUNT(*) AS total'));
    },
  );

  test('detects reference loot and event prerequisite cycles', () async {
    final db = _FakeDb(
      _allTables(),
      handler: (sql, params, db) {
        if (sql.contains("FROM `reference_loot_template` t") &&
            sql.contains('t.`Reference` > 0') &&
            !sql.contains('NOT EXISTS') &&
            !sql.contains('GROUP BY')) {
          return [
            {'Entry': 100, 'Item': 1, 'Reference': 200},
            {'Entry': 200, 'Item': 2, 'Reference': 100},
            {'Entry': 300, 'Item': 3, 'Reference': 400},
          ];
        }
        if (sql.contains("FROM `pool_pool` t") && !sql.contains('NOT EXISTS')) {
          return [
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
    final report = await _useCase(
      db,
      rules: const [
        IntegrityRuleId.referenceLootBroken,
        IntegrityRuleId.poolEventBroken,
      ],
    ).execute();

    final referenceCycles = report.issues
        .where(
          (issue) =>
              issue.rule == IntegrityRuleId.referenceLootBroken &&
              issue.reason.contains('循环'),
        )
        .toList();
    expect(referenceCycles.map((issue) => issue.recordKey), [
      'Entry=100 · Item=1',
      'Entry=200 · Item=2',
    ]);

    final poolCycles = report.issues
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
    expect(
      const RouteResolver().resolveDetail(
        poolCycles.first.table,
        poolCycles.first.keyValues,
      ),
      isNotNull,
    );

    final eventCycles = report.issues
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

  test(
    'pages through every cycle scan row instead of truncating at a cap',
    () async {
      const batch = IntegrityCheckUseCase.cycleScanBatchSize;
      var referencePages = 0;
      final db = _FakeDb(
        _allTables(),
        handler: (sql, params, db) {
          if (sql.contains("FROM `reference_loot_template` t") &&
              sql.contains('t.`Reference` > 0') &&
              sql.contains('OFFSET')) {
            final offset = int.parse(
              RegExp(r'OFFSET (\d+)').firstMatch(sql)!.group(1)!,
            );
            referencePages++;
            if (offset == 0) {
              // A long acyclic chain filling the first batch.
              return [
                for (var i = 1; i <= batch; i++)
                  {'Entry': i, 'Item': 1, 'Reference': i + 1},
              ];
            }
            // Cycle deep past the first batch: batch+1 -> batch+2 -> batch+1.
            return [
              {'Entry': batch + 1, 'Item': 1, 'Reference': batch + 2},
              {'Entry': batch + 2, 'Item': 1, 'Reference': batch + 1},
            ];
          }
          return const [];
        },
      );
      final report = await _useCase(
        db,
        rules: const [IntegrityRuleId.referenceLootBroken],
      ).execute();

      expect(referencePages, 2);
      final cycles = report.issues
          .where((issue) => issue.reason.contains('循环'))
          .toList();
      expect(cycles.map((issue) => issue.keyValues['Entry']), [
        batch + 1,
        batch + 2,
      ]);
      expect(
        report.ruleResults.single.totalCount,
        2,
        reason: 'the acyclic chain entries 1..$batch must not count as cycles',
      );
    },
  );

  test('reports custom items missing from Item.dbc with exact total', () async {
    final db = _FakeDb(
      _allTables(),
      handler: (sql, params, db) {
        if (sql.contains('NOT EXISTS (SELECT 1 FROM `foxy`.`dbc_item` d')) {
          if (sql.contains('SELECT COUNT(*) AS total')) {
            return [
              {'total': 3},
            ];
          }
          return [
            {'entry': 49521},
            {'entry': 49522},
          ];
        }
        return const [];
      },
    );
    final report = await _useCase(
      db,
      rules: const [IntegrityRuleId.itemNotSyncedDbc],
      maxIssuesPerRule: 2,
    ).execute();

    expect(report.issues, hasLength(2));
    expect(report.ruleResults.single.totalCount, 3);
    expect(report.ruleResults.single.displayedCount, 2);
    expect(report.ruleResults.single.truncated, isTrue);
    expect(report.issues.first.rule, IntegrityRuleId.itemNotSyncedDbc);
    expect(report.issues.first.table, 'item_template');
    expect(report.issues.first.reason, contains('Item.dbc'));
    expect(report.issues.first.recordKey, '49521');
    expect(report.issues.first.severity, IntegritySeverity.warning);
    final sql = db
        .dataCalls()
        .firstWhere((call) => call.sql.contains('LIMIT 2'))
        .sql;
    expect(sql, contains('dbc_item'));
  });

  test('checks world-to-DBC edges against imported DBC tables only', () async {
    final db = _FakeDb(
      _allTables(),
      handler: (sql, params, db) {
        if (sql.contains('FROM `foxy`.`dbc_item_extended_cost` d')) {
          if (sql.contains('SELECT COUNT(*) AS total')) {
            return [
              {'total': 1},
            ];
          }
          return [
            {'entry': 7, 'item': 1205, 'ExtendedCost': 99},
          ];
        }
        return const [];
      },
    );
    final report = await _useCase(
      db,
      rules: const [IntegrityRuleId.worldDbcReferenceMissing],
    ).execute();

    expect(report.skippedDbcTables, isEmpty);
    expect(report.issues, hasLength(1));
    final issue = report.issues.single;
    expect(issue.rule, IntegrityRuleId.worldDbcReferenceMissing);
    expect(issue.table, 'npc_vendor');
    expect(issue.reason, contains('99'));
    expect(issue.reason, contains('ItemExtendedCost.dbc'));
    expect(issue.keyValues['ExtendedCost'], 99);
  });

  test('stops early when the cancel token is cancelled', () async {
    final db = _FakeDb(_allTables());
    final token = IntegrityCancelToken();
    final report = await _useCase(db).execute(
      cancelToken: token,
      onProgress: (progress) {
        if (progress.completedRules >= 1) token.cancel();
      },
    );

    expect(report.cancelled, isTrue);
    expect(report.scannedRuleCount, lessThan(IntegrityRuleId.values.length));
    expect(report.scannedRuleCount, 1);
    expect(report.ruleResults, hasLength(1));
  });

  test('supports dense composite keys in keyValues for routing', () async {
    final db = _FakeDb(
      _allTables(),
      handler: (sql, params, db) {
        if (sql.contains("FROM `creature_loot_template` t") &&
            sql.contains('t.`Reference` = 0')) {
          if (sql.contains('SELECT COUNT(*) AS total')) {
            return [
              {'total': 1},
            ];
          }
          return [
            {'Entry': 409, 'Item': 4828, 'Reference': 0, 'GroupId': 3},
          ];
        }
        return const [];
      },
    );
    final report = await _useCase(
      db,
      rules: const [IntegrityRuleId.lootItemMissing],
    ).execute();

    final issue = report.issues.single;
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
            if (sql.contains('FROM (SELECT 1 ')) {
              return [
                {'total': 3},
              ];
            }
            return [
              {'Entry': 745, 'GroupId': 1, 'Item': 4234, 'total_chance': 100.002},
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
      final report = await _useCase(
        db,
        rules: const [IntegrityRuleId.lootGroupChanceExceeded],
      ).execute();

      final chanceCalls = db
          .dataCalls()
          .where((call) => call.sql.contains("FROM `skinning_loot_template` t"))
          .toList();
      expect(chanceCalls, hasLength(2));
      for (final call in chanceCalls) {
        expect(
          call.sql,
          contains(
            'HAVING SUM(t.`Chance`) > '
            '${IntegrityCheckUseCase.lootGroupChanceLimit}',
          ),
        );
      }

      expect(report.issues.map((issue) => issue.reason), [
        '分组 1 概率合计 100.002%，超过 100%',
        '分组 2 概率合计 100.0015%，超过 100%',
        '分组 3 概率合计 100.001%，超过 100%',
      ]);
    },
  );
}

Map<String, List<String>> _allTables() => {
  'creature_loot_template': const [
    'Entry',
    'Item',
    'Reference',
    'Chance',
    'GroupId',
  ],
  'disenchant_loot_template': const [
    'Entry',
    'Item',
    'Reference',
    'Chance',
    'GroupId',
  ],
  'fishing_loot_template': const [
    'Entry',
    'Item',
    'Reference',
    'Chance',
    'GroupId',
  ],
  'gameobject_loot_template': const [
    'Entry',
    'Item',
    'Reference',
    'Chance',
    'GroupId',
  ],
  'item_loot_template': const [
    'Entry',
    'Item',
    'Reference',
    'Chance',
    'GroupId',
  ],
  'mail_loot_template': const [
    'Entry',
    'Item',
    'Reference',
    'Chance',
    'GroupId',
  ],
  'milling_loot_template': const [
    'Entry',
    'Item',
    'Reference',
    'Chance',
    'GroupId',
  ],
  'pickpocketing_loot_template': const [
    'Entry',
    'Item',
    'Reference',
    'Chance',
    'GroupId',
  ],
  'prospecting_loot_template': const [
    'Entry',
    'Item',
    'Reference',
    'Chance',
    'GroupId',
  ],
  'reference_loot_template': const [
    'Entry',
    'Item',
    'Reference',
    'Chance',
    'GroupId',
  ],
  'skinning_loot_template': const [
    'Entry',
    'Item',
    'Reference',
    'Chance',
    'GroupId',
  ],
  'spell_loot_template': const [
    'Entry',
    'Item',
    'Reference',
    'Chance',
    'GroupId',
  ],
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

ReferenceGraph _graph() => ReferenceGraph.fromSemantics(const {
  'npc_vendor': {
    'item': ColumnSemantics.reference(
      label: '物品',
      reference: ColumnReference(table: 'item_template', column: 'entry'),
    ),
    'ExtendedCost': ColumnSemantics.reference(
      label: '兑换费用',
      reference: ColumnReference(
        table: 'foxy.dbc_item_extended_cost',
        column: 'ID',
      ),
    ),
  },
  'creature_template': {
    'faction': ColumnSemantics.reference(
      label: '阵营模板',
      reference: ColumnReference(
        table: 'foxy.dbc_faction_template',
        column: 'ID',
      ),
    ),
  },
}, matchModeOverrides: const {});

IntegrityCheckUseCase _useCase(
  _FakeDb db, {
  List<IntegrityRuleId>? rules,
  int maxIssuesPerRule = IntegrityCheckUseCase.defaultMaxIssuesPerRule,
}) {
  return IntegrityCheckUseCase(
    graph: _graph(),
    routeKeyColumnsFor: const RouteResolver().routeKeyColumns,
    query: db.query,
    rules: rules,
    maxIssuesPerRule: maxIssuesPerRule,
  );
}

final class _FakeDb {
  /// Bare physical table name -> columns.
  final Map<String, List<String>> tables;

  /// Optional handler for non-metadata queries; returns rows.
  final List<Map<String, Object?>> Function(
    String sql,
    List<Object?> params,
    _FakeDb db,
  )?
  handler;

  final calls = <_QueryCall>[];

  _FakeDb(this.tables, {this.handler});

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
            {'s': name.startsWith('dbc_') ? 'foxy' : 'world', 't': name},
      ];
    }
    if (sql.contains('FROM information_schema.columns')) {
      final names = params.skip(1).cast<String>();
      return [
        for (final name in names)
          for (final column in tables[name] ?? const <String>[])
            {
              's': name.startsWith('dbc_') ? 'foxy' : 'world',
              't': name,
              'c': column,
            },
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
