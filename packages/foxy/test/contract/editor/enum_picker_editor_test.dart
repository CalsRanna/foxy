import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/creature/picker/creature_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/item/entity/item_template_entity.dart';
import 'package:foxy/feature/game_data/item/page/item_template/item_template_view.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/item/repository/item_template_repository.dart';
import 'package:foxy/feature/game_data/item/view_model/item_template_detail_view_model.dart';
import 'package:foxy/feature/game_data/rule/entity/smart_script_entity.dart';
import 'package:foxy/feature/game_data/rule/page/condition/condition_view.dart';
import 'package:foxy/feature/game_data/rule/page/smart_script/smart_script_view.dart';
import 'package:foxy/feature/game_data/rule/repository/condition_repository.dart';
import 'package:foxy/feature/game_data/rule/repository/smart_script_repository.dart';
import 'package:foxy/feature/game_data/rule/view_model/condition_detail_view_model.dart';
import 'package:foxy/feature/game_data/rule/view_model/smart_script_detail_view_model.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_entity.dart';
import 'package:foxy/feature/game_data/spell/page/spell/spell_view.dart';
import 'package:foxy/feature/game_data/spell/repository/spell_repository.dart';
import 'package:foxy/feature/game_data/spell/view_model/spell_detail_view_model.dart';
import 'package:foxy/shared/state/foxy_state_view_model.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  setUp(() {
    GetIt.instance.registerSingleton(FoxyStateViewModel());
  });

  tearDown(() => GetIt.instance.reset());

  testWidgets(
    'item labels, quality and pagination update without changing the draft',
    (tester) async {
      GetIt.instance.registerSingleton<ItemTemplateRepository>(
        _ItemRepository(),
      );
      final vm = ItemTemplateDetailViewModel();
      await vm.initSignals();
      vm.qualityController.init(4);
      vm.nameController.init('Handmade');
      final language = ValueNotifier(FoxyTexts.chinese);
      addTearDown(language.dispose);
      await _pumpEditor(
        tester,
        ValueListenableBuilder(
          valueListenable: language,
          child: Column(
            children: [
              Expanded(child: ItemTemplateView(viewModel: vm)),
              const FoxyPagination(total: 21),
            ],
          ),
          builder: (_, texts, child) =>
              FoxyTextScope(texts: texts, child: child!),
        ),
      );
      expect(find.text('共 21 条'), findsOneWidget);
      expect(
        FoxyTexts.chinese.resolve(
          tester.widget<FoxyEnumPicker<int>>(_picker('品质')).options[4]!,
        ),
        '史诗',
      );
      expect(_picker('材质'), findsOneWidget);
      language.value = FoxyTexts.english;
      await tester.pumpAndSettle();
      expect(find.text('21 results'), findsOneWidget);
      expect(_picker('Material'), findsOneWidget);
      expect(find.text('Basic info'), findsOneWidget);
      expect(
        FoxyTexts.english.resolve(
          tester.widget<FoxyEnumPicker<int>>(_picker('Quality')).options[4]!,
        ),
        'Epic',
      );
      language.value = LanguageEdition.community('en-US', {
        'modules/item_template.yaml':
            'fields:\n  quality: Rarity\n  material: Substance',
        'common.yaml': 'basicInfo: Overview',
        'game/item.yaml': 'quality:\n  "4": Extraordinary\n  "99": Unknown',
      }).texts;
      await tester.pumpAndSettle();
      expect(_picker('Substance'), findsOneWidget);
      expect(find.text('Overview'), findsOneWidget);
      final options = tester
          .widget<FoxyEnumPicker<int>>(_picker('Rarity'))
          .options;
      expect(options.keys, orderedEquals(ItemEnums.itemQualityOptions.keys));
      expect(language.value.resolve(options[4]!), 'Extraordinary');
      final german = LanguageEdition.community('de-DE', {
        'common.yaml': 'fields:\n  name: Name',
        'modules/item_template.yaml':
            'fields:\n  quality: Gegenstandsqualitätsstufe\n  name: 这个物品的完整名称',
      });
      language.value = german.texts;
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(
        german.report.invalid,
        unorderedEquals([
          'modules.itemTemplate.fields.quality',
          'modules.itemTemplate.fields.name',
        ]),
      );
      expect(language.value.modules.itemTemplate.fields.name, 'Name');
      expect(_picker('品质'), findsOneWidget);
      expect(vm.qualityController.collect(), 4);
      expect(vm.nameController.collect(), 'Handmade');
      expect(find.text('共 21 条'), findsOneWidget);
      await tester.pumpWidget(const SizedBox());
      vm.dispose();
    },
  );

  testWidgets('learning item triggers update without changing drafts', (
    tester,
  ) async {
    GetIt.instance.registerSingleton<ItemTemplateRepository>(_ItemRepository());
    final vm = ItemTemplateDetailViewModel();
    await vm.initSignals();
    vm.spellTrigger2Controller.init(2);
    await _pumpEditor(tester, ItemTemplateView(viewModel: vm));
    for (final first in [0, 483, 55884, 100]) {
      vm.spellId1Controller.init(first);
      await tester.pumpAndSettle();
      for (var i = 1; i <= 5; i++) {
        final options = tester
            .widget<FoxyEnumPicker<int>>(_picker('法术 $i · 触发类型'))
            .options;
        expect(
          options.keys,
          first == 483 || first == 55884 ? [i == 2 ? 6 : 0] : [0, 1, 2, 4, 5],
        );
      }
      expect(vm.spellTrigger2Controller.collect(), 2);
    }
    await tester.pumpWidget(const SizedBox());
    vm.dispose();
  });

  testWidgets(
    'Item ammo and page material use the shared options and write back their IDs',
    (tester) async {
      GetIt.instance.registerSingleton<ItemTemplateRepository>(
        _ItemRepository(),
      );
      final vm = ItemTemplateDetailViewModel();
      await vm.initSignals();
      await _pumpEditor(tester, ItemTemplateView(viewModel: vm));

      final ammo = tester.widget<FoxyEnumPicker<int>>(_picker('弹药类型'));
      final material = tester.widget<FoxyEnumPicker<int>>(_picker('页面材质'));
      expect(ammo.options, ItemEnums.itemAmmoTypeOptions);
      expect(material.options, ItemEnums.itemPageMaterialOptions);
      await _pick(tester, '弹药类型', 3);
      await _pick(tester, '页面材质', 1);
      expect(vm.ammoTypeController.collect(), 3);
      expect(vm.pageMaterialController.collect(), 1);

      await tester.pumpWidget(const SizedBox());
      vm.dispose();
    },
  );

  testWidgets(
    'Confirming an item category updates subcategory choices and canceling preserves the category',
    (tester) async {
      GetIt.instance.registerSingleton<ItemTemplateRepository>(
        _ItemRepository(),
      );
      final vm = ItemTemplateDetailViewModel();
      await vm.initSignals();
      await _pumpEditor(tester, ItemTemplateView(viewModel: vm));
      await _pick(tester, '类别', 2, confirm: false);
      expect(vm.classNameController.collect(), 0);
      await _pick(tester, '类别', 2);
      expect(vm.classNameController.collect(), 2);
      final subclass = tester.widget<FoxyEnumPicker<int>>(_picker('子类别'));
      expect(subclass.options, ItemConstants.itemSubclasses[2].asMap());
      await _pick(tester, '子类别', 1);
      expect(vm.subclassController.collect(), 1);
      await tester.pumpWidget(const SizedBox());
      vm.dispose();
    },
  );

  testWidgets(
    'Confirming a SmartAI action changes the dynamic enum and writes back to the parameter group',
    (tester) async {
      GetIt.instance.registerSingleton<SmartScriptRepository>(
        _SmartRepository(),
      );
      final vm = SmartScriptDetailViewModel();
      await vm.initSignals();
      await _pumpEditor(tester, SmartScriptView(viewModel: vm));
      await _pick(tester, '动作类型', 1, confirm: false);
      expect(vm.selectedActionType.value, 0);
      expect(_picker('使用动作目标'), findsNothing);
      await _pick(tester, '动作类型', 1);
      expect(vm.selectedActionType.value, 1);
      expect(vm.actionParam3Controller.editor, IntegerFieldEditor.enumValue);
      await _pick(tester, '使用动作目标', 1);
      expect(vm.actionParam3Controller.collect(), 1);
      await _pick(tester, '动作类型', 4);
      expect(_picker('使用动作目标'), findsNothing);
      expect(_picker('仅自身'), findsOneWidget);
      await tester.pumpWidget(const SizedBox());
      vm.dispose();
    },
  );

  testWidgets(
    'An enum selection commits its value and switching the condition editor back to numbers preserves it',
    (tester) async {
      GetIt.instance.registerSingleton<ConditionRepository>(
        ConditionRepository(),
      );
      final vm = ConditionDetailViewModel();
      await vm.initSignals();
      await _pumpEditor(tester, ConditionView(viewModel: vm));
      await _pick(tester, '条件类型', 6);
      expect(vm.selectedConditionType.value, 6);
      expect(vm.conditionValue1Controller.editor, IntegerFieldEditor.enumValue);
      await _pick(tester, '阵营', 469);
      expect(vm.conditionValue1Controller.collect(), 469);
      await _pick(tester, '条件类型', 27);
      expect(vm.conditionValue1Controller.editor, IntegerFieldEditor.number);
      expect(vm.conditionValue1Controller.collect(), 469);
      expect(_picker('阵营'), findsNothing);
      await tester.pumpWidget(const SizedBox());
      vm.dispose();
    },
  );

  testWidgets('subclass flags switch dictionaries without replacing the mask', (
    tester,
  ) async {
    GetIt.instance.registerSingleton<SpellRepository>(_SpellRepository());
    final vm = SpellDetailViewModel();
    await vm.initSignals();
    vm.equippedItemSubclassController.init(3);
    await _pumpEditor(tester, SpellView(viewModel: vm));
    final picker = _flagPicker('装备子类（0 不限）');
    for (final id in [2, 4, -1, 99, 16]) {
      vm.equippedItemClassController.init(id);
      await tester.pumpAndSettle();
      if (id == -1 || id == 99) {
        expect(picker, findsNothing);
      } else {
        final widget = tester.widget<FoxyFlagPicker>(picker);
        expect(widget.controller, same(vm.equippedItemSubclassController));
        expect(
          widget.flags.map((bit) => bit.label),
          ItemConstants.itemSubclassOptions(id).values,
        );
      }
      expect(vm.equippedItemSubclassController.collect(), 3);
    }
    await tester.pumpWidget(const SizedBox());
    vm.dispose();
  });

  testWidgets(
    'Confirming a spell miscellaneous enum writes to the original field through its adapter',
    (tester) async {
      GetIt.instance.registerSingleton<SpellRepository>(_SpellRepository());
      final vm = SpellDetailViewModel();
      await vm.initSignals();
      await _pumpEditor(tester, SpellView(viewModel: vm));
      await _pick(tester, '效果 0 · 类型', 30);
      expect(_picker('效果 0 · 资源类型'), findsOneWidget);
      await _pick(tester, '效果 0 · 资源类型', 1, confirm: false);
      expect(vm.effectMiscValue0Controller.collect(), 0);
      await _pick(tester, '效果 0 · 资源类型', 1);
      expect(vm.effectMiscValue0Controller.collect(), 1);
      await _pick(tester, '效果 0 · 类型', 0);
      expect(_picker('效果 0 · 资源类型'), findsNothing);
      expect(vm.effectMiscValue0Controller.collect(), 1);
      await tester.pumpWidget(const SizedBox());
      vm.dispose();
    },
  );

  testWidgets(
    'switching spell targets preserves the original numeric parameter',
    (tester) async {
      GetIt.instance.registerSingleton<SpellRepository>(_SpellRepository());
      final vm = SpellDetailViewModel();
      await vm.initSignals();
      vm.effectMiscValue0Controller.init(42);
      await _pumpEditor(tester, SpellView(viewModel: vm));
      final picker = find.byWidgetPredicate(
        (w) => w is FoxyEntityPicker && w.placeholder == 'EffectMiscValue0',
      );
      for (final effect in [28, 74, 77]) {
        vm.effect0Controller.init(effect);
        await tester.pumpAndSettle();
        if (effect == 77) {
          expect(picker, findsNothing);
        } else {
          expect(
            tester.widget<FoxyEntityPicker<dynamic>>(picker).delegate,
            same(
              effect == 28
                  ? CreatureEntityPickerDelegates.creatureTemplate
                  : ItemEntityPickerDelegates.glyphProperty,
            ),
          );
        }
        expect(vm.effectMiscValue0Group.collect(), 42);
      }
      await tester.pumpWidget(const SizedBox());
      vm.dispose();
    },
  );

  testWidgets(
    'each effect owns three consecutive words of its flag96 in Spell.dbc',
    (tester) async {
      GetIt.instance.registerSingleton<SpellRepository>(_SpellRepository());
      GetIt.instance.registerSingleton(EventBus(sync: true));
      final vm = SpellDetailViewModel();
      await vm.initSignals();
      await _pumpEditor(tester, SpellView(viewModel: vm));
      final pickers = tester
          .widgetList<FoxyFlagPicker>(
            find.byWidgetPredicate(
              (w) =>
                  w is FoxyFlagPicker &&
                  (w.placeholder?.startsWith('EffectSpellClassMask') ?? false),
            ),
          )
          .toList();
      expect(pickers, hasLength(9));
      final fields = DbcDefinitions.byTable['dbc_spell']!.schema.fields
          .toList();
      for (var i = 0; i < 9; i++) {
        pickers[i].controller.init(1 << i);
      }
      await vm.persist();
      final saved = vm.entity.value!.toJson();
      for (var i = 0; i < 9; i++) {
        final column = fields[122 + i].name;
        expect(saved[column], 1 << i, reason: column);
        expect(pickers[i].placeholder, column);
      }
      pickers[0].controller.init(99);
      await vm.persist();
      final changed = vm.entity.value!.toJson();
      for (var i = 0; i < 9; i++) {
        final column = fields[122 + i].name;
        expect(changed[column], i == 0 ? 99 : saved[column], reason: column);
      }
      await tester.pumpWidget(const SizedBox());
      vm.dispose();
    },
  );

  testWidgets(
    'Spell aura MiscValue and MiscValueB pickers match AzerothCore stat and school-mask semantics',
    (tester) async {
      GetIt.instance.registerSingleton<SpellRepository>(_SpellRepository());
      final vm = SpellDetailViewModel();
      await vm.initSignals();
      await _pumpEditor(tester, SpellView(viewModel: vm));

      // Aura 268 (MOD_ATTACK_POWER_OF_STAT_PERCENT): MiscValue uses Stats enum (0..4).
      await _pick(tester, '效果 0 · 类型', 6);
      await _pick(tester, '效果 0 · 光环', 268);
      final statPicker = tester.widget<FoxyEnumPicker<int>>(
        _picker('效果 0 · 属性ID'),
      );
      expect(statPicker.options, SpellEnums.statsEnumOptions);
      await _pick(tester, '效果 0 · 属性ID', 1);
      expect(vm.effectMiscValue0Controller.collect(), 1);
      await _pick(tester, '效果 0 · 属性ID', 2);
      expect(vm.effectMiscValue0Controller.collect(), 2);

      // Only MOD_STAT accepts the alternate all-stats value.
      await _pick(tester, '效果 0 · 光环', 29);
      expect(
        tester.widget<FoxyEnumPicker<int>>(_picker('效果 0 · 属性ID')).options.keys,
        unorderedEquals([-2, -1, 0, 1, 2, 3, 4]),
      );
      await _pick(tester, '效果 0 · 属性ID', -2);
      expect(vm.effectMiscValue0Controller.collect(), -2);
      await _pick(tester, '效果 0 · 光环', 80);
      expect(
        tester.widget<FoxyEnumPicker<int>>(_picker('效果 0 · 属性ID')).options,
        SpellEnums.statTypeOptions,
      );
      expect(vm.effectMiscValue0Controller.collect(), -2);

      // Aura 137 (MOD_TOTAL_STAT_PERCENTAGE): MiscValue includes -1 wildcard.
      await _pick(tester, '效果 0 · 光环', 137);
      final allStatPicker = tester.widget<FoxyEnumPicker<int>>(
        _picker('效果 0 · 属性ID'),
      );
      expect(allStatPicker.options, SpellEnums.statTypeOptions);
      await _pick(tester, '效果 0 · 属性ID', -1);
      expect(vm.effectMiscValue0Controller.collect(), -1);

      // Aura 182 (MOD_RESISTANCE_OF_STAT_PERCENT): MiscValue is school mask, MiscValueB is Stats.
      await _pick(tester, '效果 0 · 光环', 182);
      expect(_flagPicker('效果 0 · 法术学派掩码'), findsOneWidget);
      final miscBPicker = tester.widget<FoxyEnumPicker<int>>(
        _picker('效果 0 · 属性ID'),
      );
      expect(miscBPicker.options, SpellEnums.statsEnumOptions);

      // Aura 22 (MOD_RESISTANCE): MiscValue is school mask, not single school index.
      await _pick(tester, '效果 0 · 光环', 22);
      final mask = _flagPicker('效果 0 · 抗性掩码');
      expect(mask, findsOneWidget);
      await tester.ensureVisible(mask);
      await tester.pumpAndSettle();
      await tester.tap(
        find.descendant(
          of: mask,
          matching: find.byIcon(HugeIcons.strokeRoundedSlidersHorizontal),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('抗性掩码选择器'), findsOneWidget);
      await tester.tap(find.widgetWithText(ShadButton, '取消'));
      await tester.pumpAndSettle();

      await tester.pumpWidget(const SizedBox());
      vm.dispose();
    },
  );
}

Finder _flagPicker(String title) => find.byWidgetPredicate(
  (widget) => widget is FoxyFlagPicker && widget.title == title,
);

Future<void> _pick(
  WidgetTester tester,
  String title,
  int value, {
  bool confirm = true,
}) async {
  final picker = _picker(title);
  final field = tester.widget<FoxyFormItem>(
    find.ancestor(of: picker, matching: find.byType(FoxyFormItem)),
  );
  final label = tester.widget<FoxyEnumPicker<int>>(picker).options[value]!;
  await tester.ensureVisible(picker);
  await tester.pumpAndSettle();
  await tester.tap(
    find.descendant(
      of: picker,
      matching: find.byIcon(HugeIcons.strokeRoundedUnfoldMore),
    ),
  );
  await tester.pumpAndSettle();
  expect(find.text('${field.label}选择器'), findsOneWidget);
  final resolvedLabel = FoxyTexts.chinese.resolve(label);
  await tester.enterText(
    find.descendant(
      of: find.byType(ShadDialog),
      matching: find.byType(EditableText),
    ),
    resolvedLabel,
  );
  await tester.tap(
    find.descendant(
      of: find.byType(ShadDialog),
      matching: find.widgetWithText(ShadButton, '查询'),
    ),
  );
  await tester.pumpAndSettle();
  await tester.tap(
    find.descendant(
      of: find.byType(FoxyDataTable<MapEntry<int, FoxyMessage>>),
      matching: find.text(resolvedLabel),
    ),
  );
  await tester.pumpAndSettle();
  await tester.tap(
    find.descendant(
      of: find.byType(ShadDialog),
      matching: find.text(confirm ? '确定' : '取消'),
    ),
  );
  await tester.pumpAndSettle();
  expect(tester.takeException(), isNull);
}

Finder _picker(String title) => find.byWidgetPredicate(
  (widget) => widget is FoxyEnumPicker<int> && widget.title == title,
);

Future<void> _pumpEditor(WidgetTester tester, Widget editor) async {
  tester.view.physicalSize = const Size(1600, 1000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(ShadApp(home: Scaffold(body: editor)));
  await tester.pumpAndSettle();
  expect(tester.takeException(), isNull);
}

class _ItemRepository extends ItemTemplateRepository {
  @override
  Future<ItemTemplateEntity> createItemTemplate() async =>
      const ItemTemplateEntity();
}

class _SmartRepository extends SmartScriptRepository {
  @override
  Future<SmartScriptEntity> createSmartScript({
    int entryOrGuid = 0,
    int sourceType = 0,
  }) async => const SmartScriptEntity();
}

class _SpellRepository extends SpellRepository {
  @override
  Future<SpellEntity> createSpell() async => const SpellEntity();

  @override
  Future<int> storeSpell(SpellEntity spell) async => spell.id;

  @override
  Future<void> updateSpell(int originalKey, SpellEntity spell) async {}
}
