import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/router/router.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_linked_spell_entity.dart';
import 'package:foxy/feature/game_data/spell/page/spell/spell_linked_spell_view.dart';
import 'package:foxy/feature/game_data/spell/repository/spell_linked_spell_repository.dart';
import 'package:foxy/feature/game_data/spell/view_model/spell_linked_spell_linked_list_view_model.dart';
import 'package:foxy/shared/state/foxy_state_view_model.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() async => GetIt.instance.reset());

  testWidgets(
    'Displays positive and negative linked spells without fake icons for zero or missing references',
    (tester) async {
      final repo = _FakeSpellLinkedSpellRepository();
      await _pumpSpellLinkedSpellView(tester, repo);

      expect(find.text('101'), findsOneWidget);
      expect(find.text('-101'), findsOneWidget);
      expect(find.text('-104'), findsOneWidget);
      expect(find.text('0'), findsOneWidget);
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
    'Context menu keeps copy alongside edit and delete for signed linked spells',
    (tester) async {
      final repo = _FakeSpellLinkedSpellRepository();
      final vm = await _pumpSpellLinkedSpellView(tester, repo);
      const negativeKey = SpellLinkedSpellKey(
        spellTrigger: -12,
        spellEffect: -101,
        type: 1,
      );

      await _secondaryTapText(tester, '-101');
      expect(find.text('编辑'), findsOneWidget);
      expect(find.text('复制'), findsOneWidget);
      expect(find.text('删除'), findsOneWidget);

      vm.selectedKey.value = null;
      await tester.tap(find.text('复制'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(ShadButton, '复制'));
      await tester.pumpAndSettle();
      expect(repo.copiedKeys, [negativeKey]);

      await _secondaryTapText(tester, '-101');
      repo.loadedKeys.clear();
      vm.selectedKey.value = null;
      await tester.tap(find.text('编辑'));
      await tester.pumpAndSettle();
      expect(repo.loadedKeys, [negativeKey]);
      expect(find.text('编辑关联法术'), findsOneWidget);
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

Future<SpellLinkedSpellLinkedListViewModel> _pumpSpellLinkedSpellView(
  WidgetTester tester,
  _FakeSpellLinkedSpellRepository repo,
) async {
  tester.view.physicalSize = const Size(1600, 800);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  GetIt.instance.registerSingleton(FoxyStateViewModel());
  GetIt.instance.registerSingleton<EventBus>(EventBus(sync: true));
  GetIt.instance.registerSingleton<SpellLinkedSpellRepository>(repo);
  final vm = SpellLinkedSpellLinkedListViewModel();
  GetIt.instance.registerFactory(() => vm);

  await tester.pumpWidget(
    ShadApp(
      navigatorKey: FoxyRouter.router.navigatorKey,
      home: const Scaffold(body: SpellLinkedSpellView(spellId: 12)),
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

class _FakeSpellLinkedSpellRepository extends SpellLinkedSpellRepository {
  final copiedKeys = <SpellLinkedSpellKey>[];
  final destroyedKeys = <SpellLinkedSpellKey>[];
  final loadedKeys = <SpellLinkedSpellKey>[];

  @override
  Future<SpellLinkedSpellKey> copySpellLinkedSpell(
    SpellLinkedSpellKey key,
  ) async {
    copiedKeys.add(key);
    return SpellLinkedSpellKey(
      spellTrigger: key.spellTrigger,
      spellEffect: key.spellEffect,
      type: (key.type + 1) % 3,
    );
  }

  @override
  Future<int> countSpellLinkedSpells(int spellTrigger) async => 5;

  @override
  Future<void> destroySpellLinkedSpell(SpellLinkedSpellKey key) async {
    destroyedKeys.add(key);
  }

  @override
  Future<List<BriefSpellLinkedSpellEntity>> getBriefSpellLinkedSpells(
    int spellTrigger, {
    int page = 1,
  }) async => const [
    BriefSpellLinkedSpellEntity(
      spellTrigger: 12,
      spellEffect: 101,
      type: 0,
      comment: '正数效果',
      effectSpellName: '火球术',
      effectSpellTextureFilename: 'icon.tga',
    ),
    BriefSpellLinkedSpellEntity(
      spellTrigger: -12,
      spellEffect: -101,
      type: 1,
      comment: '负数移除',
      effectSpellName: '火球术',
      effectSpellTextureFilename: 'icon.tga',
    ),
    BriefSpellLinkedSpellEntity(
      spellTrigger: 12,
      spellEffect: -104,
      type: 1,
      comment: '缺图标保留名称',
      effectSpellName: '暴风雪',
    ),
    BriefSpellLinkedSpellEntity(
      spellTrigger: 12,
      spellEffect: 0,
      type: 0,
      comment: '零关联',
    ),
    BriefSpellLinkedSpellEntity(
      spellTrigger: 12,
      spellEffect: -999,
      type: 2,
      comment: '缺失关联',
    ),
  ];

  @override
  Future<SpellLinkedSpellEntity?> getSpellLinkedSpell(
    SpellLinkedSpellKey key,
  ) async {
    loadedKeys.add(key);
    return SpellLinkedSpellEntity(
      spellTrigger: key.spellTrigger,
      spellEffect: key.spellEffect,
      type: key.type,
    );
  }
}
