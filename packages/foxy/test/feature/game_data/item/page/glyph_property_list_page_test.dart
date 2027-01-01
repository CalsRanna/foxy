import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/item/page/glyph_property/glyph_property_list_page.dart';
import 'package:foxy/feature/game_data/item/repository/glyph_property_repository.dart';
import 'package:foxy/feature/game_data/item/view_model/glyph_property_list_view_model.dart';
import 'package:get_it/get_it.dart';
import 'package:laconic/laconic.dart';
import 'package:laconic_mysql/laconic_mysql.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  tearDown(() => GetIt.instance.reset());

  testWidgets(
    'Shows spell names without spell IDs and filters both rows and totals',
    (tester) async {
      final queries = <LaconicQuery>[];
      GetIt.instance.registerSingleton<GlyphPropertyRepository>(
        _GlyphPropertyRepository(Laconic(_ReadDriver(), listen: queries.add)),
      );
      GetIt.instance.registerFactory(GlyphPropertyListViewModel.new);

      await tester.pumpWidget(
        const ShadApp(home: Scaffold(body: GlyphPropertyListPage())),
      );
      await tester.pumpAndSettle();

      expect(find.text('7'), findsOneWidget);
      expect(find.text('测试法术'), findsOneWidget);
      expect(find.text('12345'), findsNothing);

      await tester.tap(find.widgetWithText(ShadButton, '筛选'));
      await tester.pumpAndSettle();
      final idInput = find.widgetWithText(ShadInput, 'ID');
      final spellNameInput = find.widgetWithText(ShadInput, 'SpellID');
      await tester.enterText(idInput, '7');
      await tester.enterText(spellNameInput, '火球术');
      queries.clear();
      await tester.tap(find.text('查询'));
      await tester.pumpAndSettle();

      final spellJoin = RegExp(r'left join `?foxy`?\.`?dbc_spell`? as `?sp`?');
      final zhCondition = RegExp(r'`?sp`?\.`?Name_lang_zhCN`? like \?');
      final enCondition = RegExp(r'`?sp`?\.`?Name_lang_enUS`? like \?');
      expect(queries, hasLength(2));
      for (final query in queries) {
        expect(query.sql, contains(spellJoin));
        expect(query.sql, contains(zhCondition));
        expect(query.sql, contains(enCondition));
        expect(query.bindings.take(3), [7, '%火球术%', '%火球术%']);
      }

      queries.clear();
      await tester.tap(find.text('法术名称 火球术'));
      await tester.pumpAndSettle();

      expect(find.text('法术名称 火球术'), findsNothing);
      expect(find.text('编号 7'), findsOneWidget);
      expect(queries, hasLength(2));
      for (final query in queries) {
        expect(query.sql, isNot(contains(zhCondition)));
        expect(query.sql, isNot(contains(enCondition)));
      }
      final countQuery = queries.firstWhere(
        (query) => query.sql.contains('COUNT(*)'),
      );
      expect(countQuery.sql, isNot(contains(spellJoin)));
    },
  );

  testWidgets('Shows localized spell descriptions and falls back to enUS', (
    tester,
  ) async {
    final queries = <LaconicQuery>[];
    GetIt.instance.registerSingleton<GlyphPropertyRepository>(
      _GlyphPropertyRepository(
        Laconic(
          _ReadDriver(
            rows: [
              {
                'ID': 7,
                'SpellID': 12345,
                'spellName': 'Test Spell',
                'localeSpellName': '测试法术',
                'spellDescription': 'English description',
                'localeSpellDescription': '中文法术描述',
              },
              {
                'ID': 8,
                'SpellID': 12346,
                'spellName': 'Fallback Spell',
                'spellDescription': 'Fallback English description',
                'localeSpellDescription': '',
              },
            ],
          ),
          listen: queries.add,
        ),
      ),
    );
    GetIt.instance.registerFactory(GlyphPropertyListViewModel.new);

    await tester.pumpWidget(
      const ShadApp(home: Scaffold(body: GlyphPropertyListPage())),
    );
    await tester.pumpAndSettle();

    expect(find.text('中文法术描述'), findsOneWidget);
    expect(find.text('Fallback English description'), findsOneWidget);

    final listQuery = queries.firstWhere(
      (query) => !query.sql.contains('COUNT(*)'),
    );
    expect(
      listQuery.sql,
      contains(RegExp(r'Description_lang_enUS`?\s+as\s+`?spellDescription')),
    );
    expect(
      listQuery.sql,
      contains(
        RegExp(r'Description_lang_zhCN`?\s+as\s+`?localeSpellDescription'),
      ),
    );
  });
}

class _GlyphPropertyRepository extends GlyphPropertyRepository {
  @override
  final Laconic laconic;

  _GlyphPropertyRepository(this.laconic);
}

class _ReadDriver implements DatabaseDriver {
  final List<Map<String, Object?>> rows;

  @override
  final SqlGrammar grammar = MysqlGrammar();

  _ReadDriver({
    this.rows = const [
      {'ID': 7, 'SpellID': 12345, 'spellName': '测试法术'},
    ],
  });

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
