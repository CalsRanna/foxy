import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/agent/model/agent_record_context.dart';
import 'package:foxy/feature/agent/use_case/load_record_context_summary_use_case.dart';
import 'package:foxy_agent/foxy_agent.dart';

void main() {
  group('LoadRecordContextSummaryUseCase', () {
    test('queries parameterized row, filters noise and foreign DBC locales, and prioritizes key columns', () async {
      String? executedSql;
      List<Object?>? executedParams;
      final useCase = LoadRecordContextSummaryUseCase.custom(
        getCatalog: () async => const TableCatalog([
          TableInfo(
            name: 'dbc_spell',
            database: 'foxy',
            label: '法术',
            isBaseTable: true,
            columns: [
              ColumnInfo(name: 'ID', label: '', type: 'int', primaryKey: true),
              ColumnInfo(name: 'Name_lang_enUS', label: '', type: 'text'),
              ColumnInfo(name: 'Name_lang_zhCN', label: '', type: 'text'),
              ColumnInfo(name: 'Name_lang_koKR', label: '', type: 'text'),
              ColumnInfo(
                name: 'SchoolMask',
                label: '法术学派',
                type: 'int',
                semantics: ColumnSemantics.flags(
                  label: '法术学派',
                  flags: [ColumnFlag(value: 16, label: 'Frost')],
                ),
              ),
              ColumnInfo(name: 'Effect1', label: '', type: 'int'),
              ColumnInfo(name: 'UnusedZero', label: '', type: 'int'),
              ColumnInfo(name: 'Description', label: '', type: 'text'),
            ],
          ),
        ]),
        query: (sql, [params = const []]) async {
          executedSql = sql;
          executedParams = params;
          return [
            {
              'ID': 116,
              'Name_lang_enUS': 'Frostbolt',
              'Name_lang_zhCN': '寒冰箭',
              'Name_lang_koKR': '얼음 화살',
              'SchoolMask': 16,
              'Effect1': 2,
              'UnusedZero': 0,
              'Description': List.filled(100, '冰').join(),
            },
          ];
        },
        maxFields: 5,
      );

      final summary = await useCase.execute(
        const AgentRecordContext(
          table: 'foxy.dbc_spell',
          tableLabel: '法术',
          recordKey: '#116',
          recordName: '寒冰箭',
          keyValues: {'ID': 116},
        ),
      );

      expect(executedSql, contains('FROM `foxy`.`dbc_spell`'));
      expect(executedSql, contains('WHERE `ID` = ?'));
      expect(executedParams, [116]);
      expect(summary.containsKey('ID'), isFalse);
      expect(summary.containsKey('Name_lang_koKR'), isFalse);
      expect(summary.containsKey('UnusedZero'), isFalse);
      expect(summary['Name_lang_zhCN'], '寒冰箭');
      expect(summary['Name_lang_enUS'], 'Frostbolt');
      expect(summary['Effect1'], '2');
      expect(summary['Description']!.endsWith('…'), isTrue);
      expect(summary['Description']!.length, 80);
      expect(summary.length, 5);
    });

    test(
      'returns empty map when table is missing or key values are empty',
      () async {
        final useCase = LoadRecordContextSummaryUseCase.custom(
          getCatalog: () async => const TableCatalog([]),
          query: (_, [_ = const []]) async => const [],
        );

        expect(
          await useCase.execute(
            const AgentRecordContext(
              table: 'missing_table',
              tableLabel: '缺失表',
              recordKey: '#1',
              keyValues: {'id': 1},
            ),
          ),
          isEmpty,
        );
        expect(
          await useCase.execute(
            const AgentRecordContext(
              table: 'item_template',
              tableLabel: '物品模板',
              recordKey: '#1',
            ),
          ),
          isEmpty,
        );
      },
    );
  });
}
