import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/router/router.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_area_entity.dart';
import 'package:foxy/feature/game_data/spell/page/spell/spell_area_view.dart';
import 'package:foxy/feature/game_data/spell/repository/spell_area_repository.dart';
import 'package:foxy/feature/game_data/spell/view_model/spell_area_linked_list_view_model.dart';
import 'package:foxy/shared/state/foxy_state_view_model.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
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
    expect(list.sql, contains('ABS(sa.aura_spell)'));
    expect(find.text('#42 艾尔文森林'), findsOneWidget);
    expect(find.text('#11 启程'), findsOneWidget);
    expect(find.text('#22 Return'), findsOneWidget);
    expect(find.text('-123'), findsOneWidget);
    expect(find.text('99'), findsOneWidget);
    expect(find.text('98'), findsOneWidget);
    expect(find.text('0'), findsOneWidget);
    expect(find.byType(FoxyIconText), findsNothing);
    expect(find.byType(FoxyGameAssetIcon), findsNothing);
    expect(find.text('-'), findsNothing);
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

  testWidgets(
    'Displays positive and negative aura spells without fake icons for zero or missing references',
    (tester) async {
      final repo = _FakeSpellAreaRepository();
      await _pumpSpellAreaView(tester, repo);

      expect(find.text('101'), findsOneWidget);
      expect(find.text('-101'), findsOneWidget);
      expect(find.text('-104'), findsOneWidget);
      expect(find.text('-999'), findsOneWidget);
      expect(find.text('暴风雪'), findsOneWidget);
      expect(find.text('-'), findsNothing);

      final iconTexts = tester
          .widgetList<FoxyIconText>(find.byType(FoxyIconText))
          .toList();
      expect(iconTexts, hasLength(2));
      expect(iconTexts.map((widget) => (widget.name, widget.iconPath)), const [
        ('火球术', 'icon.tga'),
        ('火球术', 'icon.tga'),
      ]);
      expect(find.byType(FoxyGameAssetIcon), findsNWidgets(2));
    },
  );

  testWidgets(
    'Context menu omits copy and supports editing and deleting signed rows',
    (tester) async {
      final repo = _FakeSpellAreaRepository();
      final vm = await _pumpSpellAreaView(tester, repo);
      const negativeKey = SpellAreaKey(
        spell: 12,
        area: 42,
        questStart: 0,
        auraSpell: -101,
        racemask: 0,
        gender: 2,
      );

      await _secondaryTapText(tester, '-101');
      expect(find.text('编辑'), findsOneWidget);
      expect(find.text('删除'), findsOneWidget);
      expect(find.text('复制'), findsNothing);

      vm.selectedKey.value = null;
      await tester.tap(find.text('编辑'));
      await tester.pumpAndSettle();

      expect(repo.loadedKeys, [negativeKey]);
      expect(find.text('编辑区域施法条件'), findsOneWidget);
      await tester.tap(find.widgetWithText(ShadButton, '取消'));
      await tester.pumpAndSettle();

      await _secondaryTapText(tester, '-101');
      vm.selectedKey.value = null;
      await tester.tap(find.text('删除'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(ShadButton, '删除'));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(repo.destroyedKeys, [negativeKey]);
    },
  );
}

Future<SpellAreaLinkedListViewModel> _pumpSpellAreaView(
  WidgetTester tester,
  _FakeSpellAreaRepository repo,
) async {
  tester.view.physicalSize = const Size(1600, 800);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  GetIt.instance.registerSingleton(FoxyStateViewModel());
  GetIt.instance.registerSingleton<EventBus>(EventBus(sync: true));
  GetIt.instance.registerSingleton<SpellAreaRepository>(repo);
  final vm = SpellAreaLinkedListViewModel();
  GetIt.instance.registerFactory(() => vm);

  await tester.pumpWidget(
    ShadApp(
      navigatorKey: FoxyRouter.router.navigatorKey,
      home: const Scaffold(body: SpellAreaView(spellId: 12)),
    ),
  );
  await tester.pumpAndSettle();
  return vm;
}

Future<void> _secondaryTapText(WidgetTester tester, String text) async {
  final center = tester.getCenter(find.text(text));
  await tester.tapAt(center, buttons: kSecondaryMouseButton);
  await tester.pumpAndSettle();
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

class _FakeSpellAreaRepository extends SpellAreaRepository {
  final destroyedKeys = <SpellAreaKey>[];
  final loadedKeys = <SpellAreaKey>[];

  @override
  Future<int> countSpellAreas(int spell) async => 5;

  @override
  Future<void> destroySpellArea(SpellAreaKey key) async {
    destroyedKeys.add(key);
  }

  @override
  Future<List<BriefSpellAreaEntity>> getBriefSpellAreas(
    int spell, {
    int page = 1,
  }) async => const [
    BriefSpellAreaEntity(
      spell: 12,
      area: 42,
      areaName: '艾尔文森林',
      auraSpell: 101,
      auraSpellName: '火球术',
      auraSpellTextureFilename: 'icon.tga',
    ),
    BriefSpellAreaEntity(
      spell: 12,
      area: 42,
      areaName: '艾尔文森林',
      auraSpell: -101,
      auraSpellName: '火球术',
      auraSpellTextureFilename: 'icon.tga',
    ),
    BriefSpellAreaEntity(
      spell: 12,
      area: 42,
      areaName: '艾尔文森林',
      auraSpell: -104,
      auraSpellName: '暴风雪',
    ),
    BriefSpellAreaEntity(spell: 12, area: 42, areaName: '艾尔文森林', auraSpell: 0),
    BriefSpellAreaEntity(
      spell: 12,
      area: 42,
      areaName: '艾尔文森林',
      auraSpell: -999,
    ),
  ];

  @override
  Future<SpellAreaEntity?> getSpellArea(SpellAreaKey key) async {
    loadedKeys.add(key);
    return SpellAreaEntity(
      spell: key.spell,
      area: key.area,
      questStart: key.questStart,
      auraSpell: key.auraSpell,
      racemask: key.racemask,
      gender: key.gender,
    );
  }
}

class _Repository extends SpellAreaRepository {
  @override
  final Laconic laconic;

  @override
  final bool localeEnabled;

  _Repository(this.laconic, {required this.localeEnabled});
}
