import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/page/glyph_property/glyph_property_list_page.dart';
import 'package:foxy/repository/glyph_property_repository.dart';
import 'package:foxy/view_model/glyph_property_list_view_model.dart';
import 'package:get_it/get_it.dart';
import 'package:laconic/laconic.dart';
import 'package:laconic_mysql/laconic_mysql.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  tearDown(() => GetIt.instance.reset());

  testWidgets(
    'Shows spell IDs and applies the filter to both rows and total count',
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

      final spellHeader = tester.getTopLeft(find.text('法术编号'));
      expect(
        spellHeader.dx,
        greaterThan(tester.getTopLeft(find.text('编号')).dx),
      );
      expect(spellHeader.dx, lessThan(tester.getTopLeft(find.text('法术')).dx));
      expect(find.text('12345'), findsOneWidget);

      final idInput = find.widgetWithText(ShadInput, '编号（ID）');
      final spellIdInput = find.widgetWithText(ShadInput, '法术编号（SpellID）');
      await tester.enterText(idInput, '7');
      await tester.enterText(spellIdInput, '12345');
      queries.clear();
      await tester.tap(find.text('查询'));
      await tester.pumpAndSettle();

      final spellCondition = RegExp(r'`?gp`?\.`?SpellID`? = \?');
      expect(queries, hasLength(2));
      for (final query in queries) {
        expect(query.sql, contains(spellCondition));
        expect(query.bindings.take(2), ['7', 12345]);
      }

      queries.clear();
      await tester.tap(find.text('重置'));
      await tester.pumpAndSettle();

      expect(spellIdInput, findsOneWidget);
      expect(queries, hasLength(2));
      for (final query in queries) {
        expect(query.sql, isNot(contains(spellCondition)));
      }
    },
  );

  testWidgets(
    'Shows spell description column after spell and falls back to enUS',
    (tester) async {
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

      final descriptionHeader = tester.getTopLeft(find.text('法术描述'));
      expect(
        descriptionHeader.dx,
        greaterThan(tester.getTopLeft(find.text('法术')).dx),
      );
      expect(
        descriptionHeader.dx,
        lessThan(tester.getTopLeft(find.text('雕文类型')).dx),
      );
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
    },
  );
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
