import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/router/router.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_entity.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_item_enchantment_entity.dart';
import 'package:foxy/feature/game_data/spell/page/spell_item_enchantment/spell_item_enchantment_view.dart';
import 'package:foxy/feature/game_data/spell/repository/spell_item_enchantment_repository.dart';
import 'package:foxy/feature/game_data/spell/view_model/spell_item_enchantment_detail_view_model.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _MemorySpellItemEnchantmentRepository repository;
  late EventBus bus;

  setUp(() {
    repository = _MemorySpellItemEnchantmentRepository();
    bus = EventBus(sync: true);
    GetIt.instance
      ..registerSingleton<EventBus>(bus)
      ..registerSingleton<RouterFacade>(RouterFacade())
      ..registerSingleton<SpellItemEnchantmentRepository>(repository);
  });

  tearDown(() async {
    bus.destroy();
    await GetIt.instance.reset();
  });

  testWidgets(
    'Loads existing values across three independent slots and aligns each EffectArg editor with ViewModel mode',
    (tester) async {
      final vm = SpellItemEnchantmentDetailViewModel();
      addTearDown(vm.dispose);
      await vm.initSignals(key: 1);

      await _pumpEnchantmentView(tester, vm);

      // Slot 0: Effect 1 (reference -> FoxyEntityPicker<BriefSpellEntity>).
      expect(_formItem('法术 0'), findsOneWidget);
      expect(_spellPicker('EffectArg0'), findsOneWidget);
      expect(vm.effectArg0Controller.editor, IntegerFieldEditor.reference);
      expect(
        tester
            .widget<FoxyEntityPicker<BriefSpellEntity>>(
              _spellPicker('EffectArg0'),
            )
            .controller,
        same(vm.effectArg0Controller.numberController),
      );
      expect(_editableTextValue(tester, _spellPicker('EffectArg0')), '123');

      // Slot 1: Effect 4 (enumValue -> school options).
      expect(_formItem('抗性系别 1'), findsOneWidget);
      expect(_enumPicker('EffectArg1'), findsOneWidget);
      expect(vm.effectArg1Controller.editor, IntegerFieldEditor.enumValue);
      final schoolPicker = tester.widget<FoxyEnumPicker<int>>(
        _enumPicker('EffectArg1'),
      );
      expect(
        schoolPicker.controller,
        same(vm.effectArg1Controller.enumController),
      );
      expect(
        schoolPicker.options,
        SpellItemEnchantmentConstants.spellItemEnchantmentSchoolOptions,
      );
      expect(
        _editableTextValue(tester, _enumPicker('EffectArg1')),
        FoxyTexts.chinese.resolve(
          SpellItemEnchantmentConstants.spellItemEnchantmentSchoolOptions[6]!,
        ),
      );

      // Slot 2: Effect 5 (enumValue -> stat options).
      expect(_formItem('附魔属性 2'), findsOneWidget);
      expect(_enumPicker('EffectArg2'), findsOneWidget);
      expect(vm.effectArg2Controller.editor, IntegerFieldEditor.enumValue);
      final statPicker = tester.widget<FoxyEnumPicker<int>>(
        _enumPicker('EffectArg2'),
      );
      expect(
        statPicker.controller,
        same(vm.effectArg2Controller.enumController),
      );
      expect(
        statPicker.options,
        SpellItemEnchantmentConstants.spellItemEnchantmentStatOptions,
      );
      expect(
        _editableTextValue(tester, _enumPicker('EffectArg2')),
        FoxyTexts.chinese.resolve(
          SpellItemEnchantmentConstants.spellItemEnchantmentStatOptions[29]!,
        ),
      );

      // Switching slot 0 through number (2), reference (3, 7), resistance (4), stat (5)
      // leaves slot 1 and slot 2 untouched.
      vm.effect0Controller.init(2);
      await tester.pumpAndSettle();
      expect(_formItem('效果参数 0'), findsOneWidget);
      expect(_numberInput('EffectArg0'), findsOneWidget);
      expect(vm.effectArg0Controller.editor, IntegerFieldEditor.number);
      expect(_formItem('抗性系别 1'), findsOneWidget);
      expect(_formItem('附魔属性 2'), findsOneWidget);

      vm.effect0Controller.init(3);
      await tester.pumpAndSettle();
      expect(_formItem('法术 0'), findsOneWidget);
      expect(_spellPicker('EffectArg0'), findsOneWidget);
      expect(vm.effectArg0Controller.editor, IntegerFieldEditor.reference);

      vm.effect0Controller.init(7);
      await tester.pumpAndSettle();
      expect(_formItem('法术 0'), findsOneWidget);
      expect(_spellPicker('EffectArg0'), findsOneWidget);
      expect(vm.effectArg0Controller.editor, IntegerFieldEditor.reference);

      vm.effect0Controller.init(4);
      await tester.pumpAndSettle();
      expect(_formItem('抗性系别 0'), findsOneWidget);
      expect(_enumPicker('EffectArg0'), findsOneWidget);
      expect(vm.effectArg0Controller.editor, IntegerFieldEditor.enumValue);

      vm.effect0Controller.init(5);
      await tester.pumpAndSettle();
      expect(_formItem('附魔属性 0'), findsOneWidget);
      expect(_enumPicker('EffectArg0'), findsOneWidget);
      expect(vm.effectArg0Controller.editor, IntegerFieldEditor.enumValue);

      // Slot 1 and slot 2 values remained unchanged.
      expect(vm.effectArg1Controller.collect(), 6);
      expect(vm.effectArg2Controller.collect(), 29);

      await tester.pumpWidget(const SizedBox());
    },
  );

  testWidgets(
    'Switching from numeric draft back to enum saves and reloads without hidden number input blocking',
    (tester) async {
      final vm = SpellItemEnchantmentDetailViewModel();
      addTearDown(vm.dispose);
      await vm.initSignals(key: 1);

      await _pumpEnchantmentView(tester, vm);

      // Switch slot 0 to numeric mode (Effect 2) and enter a valid number then '-'.
      vm.effect0Controller.init(2);
      await tester.pumpAndSettle();
      await tester.enterText(_textFieldIn(_numberInput('EffectArg0')), '15');
      await tester.enterText(_textFieldIn(_numberInput('EffectArg0')), '-');
      await tester.pump();

      // Saving in numeric mode with '-' fails validation and blocks write.
      await tester.tap(find.text('保存'));
      await tester.pumpAndSettle();
      expect(find.textContaining('保存失败'), findsOneWidget);
      expect(repository.row.effectArg0, 123);

      await tester.tap(find.text('确定'));
      await tester.pumpAndSettle();

      // Switch slot 0 to resistance enum (Effect 4) via UI picker.
      await tester.tap(_enumPicker('Effect0'));
      await tester.pumpAndSettle();
      await tester.tap(_dialogText('抗性'));
      await tester.pumpAndSettle();
      await tester.tap(_dialogText('确定'));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(_formItem('抗性系别 0'), findsOneWidget);
      expect(_enumPicker('EffectArg0'), findsOneWidget);
      expect(vm.effectArg0Controller.editor, IntegerFieldEditor.enumValue);
      expect(vm.effectArg0Controller.enumController.collect(), 15);

      // Pick Fire resistance (2) in EffectArg0 picker.
      await tester.tap(_enumPicker('EffectArg0'));
      await tester.pumpAndSettle();
      await tester.tap(_dialogText('火焰'));
      await tester.pumpAndSettle();
      await tester.tap(_dialogText('确定'));
      await tester.pumpAndSettle();
      expect(_editableTextValue(tester, _enumPicker('EffectArg0')), '火焰');

      // Even if the hidden number input holds an invalid draft '-', enum save must succeed.
      vm.effectArg0Controller.numberController.controller.text = '-';
      await tester.tap(find.text('保存'));
      await tester.pumpAndSettle();
      expect(find.textContaining('保存失败'), findsNothing);
      expect(repository.row.effect0, 4);
      expect(repository.row.effectArg0, 2);
      expect(repository.row.effect1, 4);
      expect(repository.row.effectArg1, 6);
      expect(repository.row.effect2, 5);
      expect(repository.row.effectArg2, 29);

      // Reopen with a fresh ViewModel and verify saved enum state renders cleanly.
      final reopened = SpellItemEnchantmentDetailViewModel();
      addTearDown(reopened.dispose);
      await reopened.initSignals(key: 1);
      await _pumpEnchantmentView(tester, reopened);

      expect(_formItem('抗性系别 0'), findsOneWidget);
      expect(_enumPicker('EffectArg0'), findsOneWidget);
      expect(_editableTextValue(tester, _enumPicker('EffectArg0')), '火焰');
      expect(
        reopened.effectArg0Controller.editor,
        IntegerFieldEditor.enumValue,
      );
      expect(reopened.effectArg0Controller.collect(), 2);

      // Also verify switching slot 1 from resistance (4) to stat (5), selecting block value (48),
      // saving with an invalid hidden number draft, and reopening.
      reopened.effect1Controller.init(5);
      await tester.pumpAndSettle();
      expect(_formItem('附魔属性 1'), findsOneWidget);
      await tester.tap(_enumPicker('EffectArg1'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.descendant(
          of: find.byType(ShadDialog),
          matching: find.byType(EditableText),
        ),
        '格挡值',
      );
      await tester.tap(_dialogText('查询'));
      await tester.pumpAndSettle();
      await tester.tap(_dialogText('格挡值'));
      await tester.pumpAndSettle();
      await tester.tap(_dialogText('确定'));
      await tester.pumpAndSettle();
      reopened.effectArg1Controller.numberController.controller.text = '-';

      await tester.tap(find.text('保存'));
      await tester.pumpAndSettle();
      expect(find.textContaining('保存失败'), findsNothing);
      expect(repository.row.effect1, 5);
      expect(repository.row.effectArg1, 48);

      final reopenedAgain = SpellItemEnchantmentDetailViewModel();
      addTearDown(reopenedAgain.dispose);
      await reopenedAgain.initSignals(key: 1);
      await _pumpEnchantmentView(tester, reopenedAgain);

      expect(_formItem('附魔属性 1'), findsOneWidget);
      expect(_editableTextValue(tester, _enumPicker('EffectArg1')), '格挡值');
      expect(reopenedAgain.effectArg1Controller.collect(), 48);

      await tester.pumpWidget(const SizedBox());
    },
  );
}

Finder _dialogText(String text) => find.descendant(
  of: find.byType(ShadDialog),
  matching: find.byWidgetPredicate(
    (widget) => widget is Text && widget.data == text,
  ),
);

String _editableTextValue(WidgetTester tester, Finder parent) {
  return tester.widget<EditableText>(_textFieldIn(parent)).controller.text;
}

Finder _enumPicker(String placeholder) => find.byWidgetPredicate(
  (widget) =>
      widget is FoxyEnumPicker<int> && widget.placeholder == placeholder,
);

Finder _formItem(String label) => find.byWidgetPredicate(
  (widget) => widget is FoxyFormItem && widget.label == label,
);

Finder _numberInput(String placeholder) => find.byWidgetPredicate(
  (widget) =>
      widget is FoxyNumberInput<int> && widget.placeholder == placeholder,
);

Future<void> _pumpEnchantmentView(
  WidgetTester tester,
  SpellItemEnchantmentDetailViewModel viewModel,
) async {
  tester.view.physicalSize = const Size(1600, 1000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(
    ShadApp(
      navigatorKey: FoxyRouter.router.navigatorKey,
      home: Scaffold(body: SpellItemEnchantmentView(viewModel: viewModel)),
    ),
  );
  await tester.pumpAndSettle();
  expect(tester.takeException(), isNull);
}

Finder _spellPicker(String placeholder) => find.byWidgetPredicate(
  (widget) =>
      widget is FoxyEntityPicker<BriefSpellEntity> &&
      widget.placeholder == placeholder,
);

Finder _textFieldIn(Finder parent) =>
    find.descendant(of: parent, matching: find.byType(EditableText));

class _MemorySpellItemEnchantmentRepository
    extends SpellItemEnchantmentRepository {
  SpellItemEnchantmentEntity row = const SpellItemEnchantmentEntity(
    id: 1,
    nameLangZhCN: '测试附魔',
    effect0: 1,
    effect1: 4,
    effect2: 5,
    effectArg0: 123,
    effectArg1: 6,
    effectArg2: 29,
  );

  @override
  Future<SpellItemEnchantmentEntity?> getSpellItemEnchantment(int key) async =>
      row;

  @override
  Future<void> updateSpellItemEnchantment(
    int originalKey,
    SpellItemEnchantmentEntity spellItemEnchantment,
  ) async {
    row = spellItemEnchantment;
  }
}
