import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/integrity/model/integrity_models.dart';
import 'package:foxy/feature/integrity/repository/integrity_issue_repository.dart';
import 'package:laconic/laconic.dart';
import 'package:laconic_mysql/laconic_mysql.dart';

void main() {
  test(
    'insertBatch chunks rows at 500 and binds DATABASE() isolation',
    () async {
      final driver = _FakeDriver();
      final repo = IntegrityIssueRepository(
        laconicProvider: () => Laconic(driver),
      );

      final issues = [
        for (var i = 1; i <= 502; i++)
          IntegrityIssue(
            rule: IntegrityRuleId.lootItemMissing,
            table: 'creature_loot_template',
            tableLabel: '生物击杀掉落',
            recordKey: 'Entry=$i · Item=4828',
            reason: '物品 4828 在 item_template 中不存在',
            keyValues: {'Entry': i, 'Item': 4828},
          ),
      ];

      await repo.insertBatch(scanId: 'scan-1', issues: issues);

      expect(driver.statements, hasLength(2));
      expect(
        driver.statements.first.sql,
        contains('INSERT INTO `foxy`.`integrity_issues`'),
      );
      expect(driver.statements.first.sql, contains('DATABASE()'));
      expect(driver.statements.first.params, hasLength(500 * 9));
      expect(driver.statements.last.params, hasLength(2 * 9));
    },
  );

  test(
    'storeReport and loadLatestReport round-trip summary metadata',
    () async {
      final driver = _FakeDriver();
      final repo = IntegrityIssueRepository(
        laconicProvider: () => Laconic(driver),
      );

      const report = IntegrityReport(
        scanId: 'scan-42',
        ruleResults: [
          IntegrityRuleResult(
            rule: IntegrityRuleId.lootItemMissing,
            totalCount: 12,
          ),
          IntegrityRuleResult(
            rule: IntegrityRuleId.creatureConfigBroken,
            totalCount: 1675,
          ),
        ],
        skippedDbcTables: [
          IntegritySkippedDbc(
            table: 'foxy.dbc_item',
            label: '物品',
            fileName: 'Item.dbc',
          ),
        ],
        scannedTableCount: 60,
        scannedRuleCount: 9,
      );

      await repo.storeReport(report);
      expect(driver.statements, hasLength(1));
      final savedParams = driver.statements.single.params;

      driver.selectHandler = (sql, params) {
        if (sql.contains('from `foxy`.`integrity_scans`')) {
          return [
            LaconicResult.fromMap({
              'scan_id': savedParams[0],
              'scanned_table_count': savedParams[1],
              'scanned_rule_count': savedParams[2],
              'rule_results_json': savedParams[3],
              'skipped_dbc_json': savedParams[4],
            }),
          ];
        }
        return const [];
      };

      final loaded = await repo.loadLatestReport();
      expect(loaded, isNotNull);
      expect(loaded!.scanId, 'scan-42');
      expect(loaded.scannedTableCount, 60);
      expect(loaded.scannedRuleCount, 9);
      expect(loaded.errorCount, 12);
      expect(loaded.warningCount, 1675);
      expect(loaded.skippedDbcTables.single.fileName, 'Item.dbc');
    },
  );

  test(
    'queryPage filters by severity and escaped keyword with LIMIT/OFFSET',
    () async {
      final driver = _FakeDriver();
      final repo = IntegrityIssueRepository(
        laconicProvider: () => Laconic(driver),
      );

      driver.selectHandler = (sql, params) {
        if (sql.contains('COUNT(*) as aggregate')) {
          return [
            LaconicResult.fromMap({'aggregate': 5}),
          ];
        }
        return [
          LaconicResult.fromMap({
            'rule_id': IntegrityRuleId.creatureConfigBroken.name,
            'table_name': 'creature_template',
            'table_label': '生物模板',
            'record_key': '7770',
            'reason': '对话菜单 gossip_menu_id = 11876 在 gossip_menu 中不存在',
            'key_values_json': jsonEncode({'entry': 7770}),
          }),
        ];
      };

      final page = await repo.queryPage(
        scanId: 'scan-1',
        severity: IntegritySeverity.warning,
        query: 'gossip_100%',
        page: 10,
        pageSize: 2,
      );

      expect(page.totalCount, 5);
      expect(page.totalPages, 3);
      expect(page.page, 3);
      expect(page.items, hasLength(1));
      expect(page.items.single.rule, IntegrityRuleId.creatureConfigBroken);
      expect(page.items.single.keyValues['entry'], 7770);

      expect(driver.selects, hasLength(2));
      final countCall = driver.selects.first;
      expect(countCall.sql, contains('scan_id = ?'));
      expect(countCall.sql, contains('severity = ?'));
      expect(countCall.sql, contains('rule_label like ?'));
      expect(countCall.params[0], 'scan-1');
      expect(countCall.params[1], 'warning');
      expect(countCall.params[2], r'%gossip\_100\%%');

      final pageCall = driver.selects.last;
      expect(
        pageCall.sql,
        contains('order by severity asc, id asc limit ? offset ?'),
      );
      expect(pageCall.params.sublist(pageCall.params.length - 2), [2, 4]);
    },
  );

  test('deleteScan and purgeOtherScans clean both tables', () async {
    final driver = _FakeDriver();
    final repo = IntegrityIssueRepository(
      laconicProvider: () => Laconic(driver),
    );

    await repo.deleteScan('scan-old');
    await repo.purgeOtherScans(keepScanId: 'scan-new');

    expect(driver.affecting.map((entry) => entry.sql), [
      'delete from `foxy`.`integrity_issues` where scan_id = ?',
      'delete from `foxy`.`integrity_scans` where scan_id = ?',
      'delete from `foxy`.`integrity_issues` where (world_database = DATABASE()) and scan_id <> ?',
      'delete from `foxy`.`integrity_scans` where (world_database = DATABASE()) and scan_id <> ?',
    ]);
    expect(driver.affecting.map((entry) => entry.params), [
      ['scan-old'],
      ['scan-old'],
      ['scan-new'],
      ['scan-new'],
    ]);
  });
}

final class _FakeDriver implements DatabaseDriver {
  final statements = <({String sql, List<Object?> params})>[];
  final affecting = <({String sql, List<Object?> params})>[];
  final selects = <({String sql, List<Object?> params})>[];
  List<LaconicResult> Function(String sql, List<Object?> params)? selectHandler;

  @override
  SqlGrammar get grammar => MysqlGrammar();

  @override
  Future<int> affectingStatement(
    String sql, [
    List<Object?> params = const [],
  ]) async {
    affecting.add((sql: sql, params: List<Object?>.of(params)));
    return 1;
  }

  @override
  Future<void> close() async {}

  @override
  Future<int> insertAndGetId(
    String sql, [
    List<Object?> params = const [],
  ]) async => 1;

  @override
  Future<List<LaconicResult>> select(
    String sql, [
    List<Object?> params = const [],
  ]) async {
    selects.add((sql: sql, params: List<Object?>.of(params)));
    return selectHandler?.call(sql, params) ?? const [];
  }

  @override
  Future<void> statement(String sql, [List<Object?> params = const []]) async {
    statements.add((sql: sql, params: List<Object?>.of(params)));
  }

  @override
  Future<T> transaction<T>(Future<T> Function() action) => action();
}
