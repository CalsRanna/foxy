import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/spell/entity/talent_entity.dart';
import 'package:foxy/feature/game_data/spell/page/talent/talent_list_page.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/repository/talent_repository.dart';
import 'package:foxy/feature/game_data/spell/view_model/talent_list_view_model.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/form/foxy_int_filter_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:get_it/get_it.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
import 'package:laconic/laconic.dart';
import 'package:laconic_mysql/laconic_mysql.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  tearDown(() => GetIt.instance.reset());

  testWidgets('Filters rows and totals by spell name or exact rank ID', (
    tester,
  ) async {
    final queries = <LaconicQuery>[];
    GetIt.instance.registerSingleton<TalentRepository>(
      _TalentRepository(Laconic(_ReadDriver(rows: []), listen: queries.add)),
    );
    GetIt.instance.registerFactory(TalentListViewModel.new);
    await tester.pumpWidget(
      const ShadApp(home: Scaffold(body: TalentListPage())),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ShadButton, '筛选'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(FoxyIntFilterInput), '7');

    Future<void> search(String spell) async {
      queries.clear();
      await tester.enterText(find.byType(FoxyStringInput), spell);
      await tester.tap(find.text('查询'));
      await tester.pumpAndSettle();
      expect(queries, hasLength(2));
    }

    await search(r' 火%_\球 ');
    for (final query in queries) {
      expect(query.sql, contains('exists ('));
      expect(query.sql, contains('Name_lang_zhCN like ?'));
      expect(query.sql, contains('Name_lang_enUS like ?'));
      expect(query.bindings.first, 7);
      expect(query.bindings.whereType<String>(), [
        r'%火\%\_\\球%',
        r'%火\%\_\\球%',
      ]);
    }

    await tester.tap(find.widgetWithText(ShadButton, '筛选'));
    await tester.pumpAndSettle();
    await search(' 12345 ');
    for (final query in queries) {
      expect(query.sql, isNot(contains('like ?')));
      expect(query.bindings.take(10), [7, ...List.filled(9, 12345)]);
      for (var rank = 0; rank <= 8; rank++) {
        expect(query.sql, contains('dt.SpellRank$rank = ?'));
      }
    }
  });

  testWidgets('The picker shows the talent tab and returns the talent ID', (
    tester,
  ) async {
    final queries = <LaconicQuery>[];
    final driver = _ReadDriver(
      rows: [
        {
          'ID': 71,
          'TabID': 3,
          'SpellRank0': 12345,
          'tabNameEnUS': 'Arms',
          'spellNameZhCN': '强化打击',
        },
      ],
    );
    GetIt.instance.registerSingleton<TalentRepository>(
      _TalentRepository(Laconic(driver, listen: queries.add)),
    );
    final controller = IntFieldController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      ShadApp(
        home: Scaffold(
          body: FoxyEntityPicker<BriefTalentEntity>(
            controller: controller,
            delegate: SpellEntityPickerDelegates.talent,
          ),
        ),
      ),
    );
    await tester.tap(find.byIcon(HugeIcons.strokeRoundedSearch01));
    await tester.pumpAndSettle();
    queries.clear();
    await tester.enterText(find.byType(ShadInput).last, '打击');
    await tester.tap(find.text('查询'));
    await tester.pumpAndSettle();
    expect(queries, hasLength(2));
    for (final query in queries) {
      expect(query.bindings, contains('%打击%'));
    }
    expect(find.text('Arms'), findsOneWidget);
    expect(find.text('12345'), findsNothing);
    await tester.tap(find.text('强化打击'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('确定'));
    await tester.pumpAndSettle();
    expect(controller.collect(), 71);
  });

  testWidgets('Shows localized spell descriptions and falls back to enUS', (
    tester,
  ) async {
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
  });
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
