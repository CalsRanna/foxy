import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_template_entity.dart';
import 'package:foxy/feature/game_data/creature/page/creature_template/creature_template_view.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_template_repository.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_template_detail_view_model.dart';
import 'package:foxy/feature/game_data/item/entity/item_template_entity.dart';
import 'package:foxy/feature/game_data/item/page/item_template/item_template_view.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/item/repository/item_template_repository.dart';
import 'package:foxy/feature/game_data/item/view_model/item_template_detail_view_model.dart';
import 'package:foxy/feature/game_data/reference/picker/reference_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_entity.dart';
import 'package:foxy/feature/game_data/spell/page/spell/spell_effect_section_view.dart';
import 'package:foxy/feature/game_data/spell/page/spell/spell_view.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/repository/spell_repository.dart';
import 'package:foxy/feature/game_data/spell/view_model/spell_detail_view_model.dart';
import 'package:foxy/feature/game_data/world/entity/game_object_template_addon_entity.dart';
import 'package:foxy/feature/game_data/world/page/game_object_template/game_object_template_addon_view.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/picker/world_locale_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/repository/game_object_template_addon_repository.dart';
import 'package:foxy/feature/game_data/world/view_model/game_object_template_addon_linked_detail_view_model.dart';
import 'package:foxy/shared/state/foxy_state_view_model.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() async => GetIt.instance.reset());

  test(
    'Entity picker delegates omit bare .dbc file names and ArtKit jargon',
    () {
      final delegates = <FoxyEntityPickerDelegate<Object>>[
        ReferenceEntityPickerDelegates.cinematicSequence,
        ReferenceEntityPickerDelegates.light,
        ReferenceEntityPickerDelegates.liquidType,
        ReferenceEntityPickerDelegates.soundAmbience,
        ReferenceEntityPickerDelegates.soundProviderPreferences,
        ReferenceEntityPickerDelegates.taxiPath,
        ReferenceEntityPickerDelegates.zoneIntroMusic,
        ReferenceEntityPickerDelegates.zoneMusic,
        ItemEntityPickerDelegates.currencyCategory,
        ItemEntityPickerDelegates.handEquippableDbcItem,
        ItemEntityPickerDelegates.itemVisuals,
        WorldEntityPickerDelegates.achievement,
        WorldEntityPickerDelegates.achievementCategory,
        WorldEntityPickerDelegates.destructibleModelData,
        WorldEntityPickerDelegates.gameObjectArtKit,
        WorldEntityPickerDelegates.gameObjectDisplayInfo,
        SpellEntityPickerDelegates.spellFocusObject,
        SpellEntityPickerDelegates.spellItemEnchantmentCondition,
        SpellEntityPickerDelegates.talent,
        SpellEntityPickerDelegates.talentTab,
      ];

      for (final delegate in delegates) {
        expect(
          FoxyTexts.chinese.resolve(delegate.errorLabel),
          isNot(contains('.dbc')),
        );
        expect(
          FoxyTexts.chinese.resolve(delegate.title),
          isNot(contains('ArtKit')),
        );
        expect(
          FoxyTexts.chinese.resolve(delegate.errorLabel),
          isNot(contains('ArtKit')),
        );
        for (final filter in delegate.filters) {
          expect(
            FoxyTexts.chinese.resolve(filter.placeholder),
            isNot(contains('ArtKit')),
          );
        }
      }

      expect(
        FoxyTexts.chinese.resolve(
          WorldEntityPickerDelegates.gameObjectArtKit.title,
        ),
        '游戏对象外观套件',
      );
      expect(
        SpellEntityPickerDelegates.spellCastTime.columns.map(
          (c) => FoxyTexts.chinese.resolve(c.header),
        ),
        ['编号', '基础时间(ms)', '每级变化(ms)', '最短时间(ms)'],
      );
      expect(
        SpellEntityPickerDelegates.spellDuration.columns.map(
          (c) => FoxyTexts.chinese.resolve(c.header),
        ),
        ['编号', '持续时间(ms)', '每级增加(ms)', '最大持续时间(ms)'],
      );
    },
  );

  test('GameObject castBarCaption locale delegate matches field title', () {
    expect(
      WorldLocalePickerDelegates.gameObjectCaption.fieldLabels.map(
        FoxyTexts.chinese.resolve,
      ),
      ['语言', '读条显示文本'],
    );
  });

  testWidgets(
    'SpellEffectSectionView displays localized SpellModOp label and (ms) aura period',
    (tester) async {
      final bus = EventBus();
      addTearDown(bus.destroy);
      GetIt.instance
        ..registerSingleton(bus)
        ..registerSingleton(FoxyStateViewModel())
        ..registerSingleton<SpellRepository>(_StubSpellRepository());
      final vm = SpellDetailViewModel();
      addTearDown(vm.dispose);
      await vm.initSignals(key: 1);
      vm.effect0Controller.init(6);
      vm.effectAura0Controller.init(107);

      await _pump(
        tester,
        SingleChildScrollView(
          child: SpellEffectSectionView(title: '效果 1', viewModel: vm, index: 0),
        ),
      );

      expect(find.text('法术修正操作'), findsOneWidget);
      expect(find.text('SpellModOp'), findsNothing);
      expect(find.text('光环周期(ms)'), findsOneWidget);
    },
  );

  testWidgets(
    'GameObjectTemplateAddonView uses Chinese art kit labels instead of ArtKit',
    (tester) async {
      final bus = EventBus();
      addTearDown(bus.destroy);
      GetIt.instance
        ..registerSingleton(bus)
        ..registerSingleton<GameObjectTemplateAddonRepository>(
          _StubGoAddonRepository(),
        )
        ..registerFactory(GameObjectTemplateAddonLinkedDetailViewModel.new);

      await _pump(tester, const GameObjectTemplateAddonView(gameObjectId: 10));

      expect(find.text('外观套件 0'), findsOneWidget);
      expect(find.text('外观套件 1'), findsOneWidget);
      expect(find.text('外观套件 2'), findsOneWidget);
      expect(find.text('外观套件 3'), findsOneWidget);
      expect(find.textContaining('ArtKit'), findsNothing);
    },
  );

  testWidgets(
    'SpellView, CreatureTemplateView, and ItemTemplateView expose (ms), (s), and (%) units',
    (tester) async {
      final bus = EventBus();
      addTearDown(bus.destroy);
      GetIt.instance
        ..registerSingleton(bus)
        ..registerSingleton(FoxyStateViewModel())
        ..registerSingleton<SpellRepository>(_StubSpellRepository())
        ..registerSingleton<CreatureTemplateRepository>(
          _StubCreatureTemplateRepository(),
        )
        ..registerSingleton<ItemTemplateRepository>(
          _StubItemTemplateRepository(),
        );

      final spellVm = SpellDetailViewModel();
      addTearDown(spellVm.dispose);
      await spellVm.initSignals(key: 1);
      await _pump(tester, SpellView(viewModel: spellVm));
      expect(find.text('公共冷却(ms)'), findsOneWidget);
      expect(find.text('冷却时间(ms)'), findsOneWidget);
      expect(find.text('分类冷却(ms)'), findsOneWidget);
      expect(find.text('消耗比例(%)'), findsOneWidget);
      expect(find.text('触发几率(%)'), findsOneWidget);

      final creatureVm = CreatureTemplateDetailViewModel();
      addTearDown(creatureVm.dispose);
      await creatureVm.initSignals(key: 1);
      await _pump(tester, CreatureTemplateView(viewModel: creatureVm));
      expect(find.text('近战间隔(ms)'), findsOneWidget);
      expect(find.text('远程间隔(ms)'), findsOneWidget);

      final itemVm = ItemTemplateDetailViewModel();
      addTearDown(itemVm.dispose);
      await itemVm.initSignals(key: 1);
      await _pump(tester, ItemTemplateView(viewModel: itemVm));
      expect(find.text('持续时间(s)'), findsOneWidget);
      expect(find.text('类别冷却(ms)'), findsWidgets);
    },
  );
}

Future<void> _pump(WidgetTester tester, Widget child) async {
  tester.view.physicalSize = const Size(1600, 1000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(ShadApp(home: Scaffold(body: child)));
  await tester.pumpAndSettle();
}

class _StubCreatureTemplateRepository extends CreatureTemplateRepository {
  @override
  Future<CreatureTemplateEntity?> getCreatureTemplate(int key) async =>
      CreatureTemplateEntity(entry: key);
}

class _StubGoAddonRepository extends GameObjectTemplateAddonRepository {
  @override
  Future<GameObjectTemplateAddonEntity?> getGameObjectTemplateAddon(
    int key,
  ) async => GameObjectTemplateAddonEntity(entry: key);
}

class _StubItemTemplateRepository extends ItemTemplateRepository {
  @override
  Future<ItemTemplateEntity?> getItemTemplate(int key) async =>
      ItemTemplateEntity(entry: key);
}

class _StubSpellRepository extends SpellRepository {
  @override
  Future<SpellEntity?> getSpell(int key) async => SpellEntity(id: key);
}
