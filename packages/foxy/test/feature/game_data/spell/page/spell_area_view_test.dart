import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/spell/page/spell/spell_area_view.dart';
import 'package:foxy/feature/game_data/spell/repository/spell_area_repository.dart';
import 'package:foxy/feature/game_data/spell/view_model/spell_area_linked_list_view_model.dart';
import 'package:get_it/get_it.dart';
import 'package:laconic/laconic.dart';
import 'package:laconic_mysql/laconic_mysql.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  tearDown(() => GetIt.instance.reset());

  testWidgets('Shows names alongside keys without losing missing references', (
    tester,
  ) async {
    final queries = <LaconicQuery>[];
    GetIt.instance.registerSingleton<SpellAreaRepository>(
      _Repository(Laconic(_Driver(), listen: queries.add), localeEnabled: true),
    );
    GetIt.instance.registerFactory(SpellAreaLinkedListViewModel.new);
    await tester.binding.setSurfaceSize(const Size(1440, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      const ShadApp(home: Scaffold(body: SpellAreaView(spellId: 12))),
    );
    await tester.pumpAndSettle();

    expect(queries, hasLength(2));
    expect(queries.first.bindings, [12]);
    final list = queries.last;
    expect(list.bindings.take(3), ['zhCN', 'zhCN', 12]);
    expect(
      list.sql,
      contains(
        "IF(qsl.Title REGEXP '[^[:space:]]', qsl.Title, qs.LogTitle) as questStartTitle",
      ),
    );
    expect(
      list.sql,
      contains(
        "IF(qel.Title REGEXP '[^[:space:]]', qel.Title, qe.LogTitle) as questEndTitle",
      ),
    );
    expect(
      list.sql,
      contains(
        "IF(ds.Name_lang_zhCN REGEXP '[^[:space:]]', ds.Name_lang_zhCN, ds.Name_lang_enUS) as auraSpellName",
      ),
    );
    expect(find.text('#42 艾尔文森林'), findsOneWidget);
    expect(find.text('#11 启程'), findsOneWidget);
    expect(find.text('#22 Return'), findsOneWidget);
    expect(find.text('-123'), findsOneWidget);
    expect(find.text('99'), findsOneWidget);
    expect(find.text('98'), findsOneWidget);
    expect(find.text('0'), findsOneWidget);
  });

  test('Skips both quest locale joins when localization is disabled', () async {
    final queries = <LaconicQuery>[];
    final repository = _Repository(
      Laconic(_Driver(), listen: queries.add),
      localeEnabled: false,
    );
    await repository.getBriefSpellAreas(12);
    final query = queries.single;
    expect(query.sql, isNot(contains('quest_template_locale')));
    expect(query.sql, contains('qs.LogTitle as questStartTitle'));
    expect(query.sql, contains('qe.LogTitle as questEndTitle'));
    expect(
      query.sql,
      contains(
        "IF(ds.Name_lang_zhCN REGEXP '[^[:space:]]', ds.Name_lang_zhCN, ds.Name_lang_enUS) as auraSpellName",
      ),
    );
    expect(query.bindings.first, 12);
  });
}

class _Driver extends Fake implements DatabaseDriver {
  @override
  final SqlGrammar grammar = MysqlGrammar();

  @override
  Future<List<LaconicResult>> select(
    String sql, [
    List<Object?> params = const [],
  ]) async {
    if (sql.contains('COUNT(*)')) {
      return [
        LaconicResult.fromMap({'aggregate': 2}),
      ];
    }
    return [
      LaconicResult.fromMap({
        'spell': 12,
        'area': 42,
        'areaName': '艾尔文森林',
        'quest_start': 11,
        'questStartTitle': '启程',
        'quest_end': 22,
        'questEndTitle': 'Return',
        'aura_spell': -123,
        'racemask': 3,
        'gender': 1,
      }),
      LaconicResult.fromMap({
        'spell': 12,
        'area': 99,
        'quest_start': 98,
        'quest_end': 0,
        'aura_spell': 100,
      }),
    ];
  }
}

class _Repository extends SpellAreaRepository {
  @override
  final Laconic laconic;

  @override
  final bool localeEnabled;

  _Repository(this.laconic, {required this.localeEnabled});
}
