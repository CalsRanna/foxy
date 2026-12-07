import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/spell/page/talent/talent_list_page.dart';
import 'package:foxy/feature/game_data/spell/repository/talent_repository.dart';
import 'package:foxy/feature/game_data/spell/view_model/talent_list_view_model.dart';
import 'package:get_it/get_it.dart';
import 'package:laconic/laconic.dart';
import 'package:laconic_mysql/laconic_mysql.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  tearDown(() => GetIt.instance.reset());

  testWidgets(
    'Shows spell description column at the end and falls back to enUS',
    (tester) async {
      final queries = <LaconicQuery>[];
      GetIt.instance.registerSingleton<TalentRepository>(
        _TalentRepository(
          Laconic(
            _ReadDriver(
              rows: [
                {
                  'ID': 10,
                  'TabID': 1,
                  'TierID': 0,
                  'ColumnIndex': 1,
                  'SpellRank0': 1001,
                  'tabNameZhCN': '武器',
                  'spellNameEnUS': 'Test Talent',
                  'spellNameZhCN': '测试天赋',
                  'spellDescriptionEnUS': 'English talent description',
                  'spellDescriptionZhCN': '中文天赋描述',
                },
                {
                  'ID': 11,
                  'TabID': 1,
                  'TierID': 0,
                  'ColumnIndex': 2,
                  'SpellRank0': 1002,
                  'tabNameZhCN': '武器',
                  'spellNameEnUS': 'Fallback Talent',
                  'spellDescriptionEnUS': 'Fallback English talent description',
                  'spellDescriptionZhCN': '',
                },
              ],
            ),
            listen: queries.add,
          ),
        ),
      );
      GetIt.instance.registerFactory(TalentListViewModel.new);

      await tester.pumpWidget(
        const ShadApp(home: Scaffold(body: TalentListPage())),
      );
      await tester.pumpAndSettle();

      final descriptionHeader = tester.getTopLeft(find.text('法术描述'));
      expect(
        descriptionHeader.dx,
        greaterThan(tester.getTopLeft(find.text('法术')).dx),
      );
      expect(find.text('中文天赋描述'), findsOneWidget);
      expect(find.text('Fallback English talent description'), findsOneWidget);

      final listQuery = queries.firstWhere(
        (query) => !query.sql.contains('COUNT(*)'),
      );
      expect(
        listQuery.sql,
        contains(
          RegExp(r'Description_lang_enUS`?\s+as\s+`?spellDescriptionEnUS'),
        ),
      );
      expect(
        listQuery.sql,
        contains(
          RegExp(r'Description_lang_zhCN`?\s+as\s+`?spellDescriptionZhCN'),
        ),
      );
    },
  );
}

class _ReadDriver implements DatabaseDriver {
  final List<Map<String, Object?>> rows;

  @override
  final SqlGrammar grammar = MysqlGrammar();

  _ReadDriver({required this.rows});

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);

  @override
  Future<List<LaconicResult>> select(
    String sql, [
    List<Object?> params = const [],
  ]) async => sql.contains('COUNT(*) as aggregate')
      ? [
          LaconicResult.fromMap({'aggregate': rows.length}),
        ]
      : rows.map(LaconicResult.fromMap).toList();
}

class _TalentRepository extends TalentRepository {
  @override
  final Laconic laconic;

  _TalentRepository(this.laconic);
}
