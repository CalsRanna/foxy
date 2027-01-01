import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/router/router.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/feature/game_data/item/entity/glyph_property_entity.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_entity.dart';
import 'package:foxy/feature/game_data/spell/page/spell/spell_effect_section_view.dart';
import 'package:foxy/feature/game_data/spell/page/spell/spell_view.dart';
import 'package:foxy/feature/game_data/spell/repository/spell_repository.dart';
import 'package:foxy/feature/game_data/spell/view_model/spell_detail_view_model.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _MemorySpellRepository repository;
  late EventBus bus;

  setUp(() {
    repository = _MemorySpellRepository();
    bus = EventBus(sync: true);
    GetIt.instance
      ..registerSingleton<EventBus>(bus)
      ..registerSingleton<RouterFacade>(RouterFacade())
      ..registerSingleton<SpellRepository>(repository);
  });

  tearDown(() async {
    bus.destroy();
    await GetIt.instance.reset();
  });

  testWidgets(
    'Switching Effect or EffectAura with a lone minus draft adapts enum, flag, and reference pickers without crashing',
    (tester) async {
      final vm = SpellDetailViewModel();
      addTearDown(vm.dispose);
      await vm.initSignals(key: 1);

      await _pumpEffectSection(tester, vm, index: 0);

      // Start in numeric mode and enter a valid value followed by a lone '-'.
      expect(_numberInput('EffectMiscValue0'), findsOneWidget);
      expect(_numberInput('EffectMiscValueB0'), findsOneWidget);

      await tester.enterText(
        _textFieldIn(_numberInput('EffectMiscValue0')),
        '33',
      );
      await tester.enterText(
        _textFieldIn(_numberInput('EffectMiscValue0')),
        '-',
      );
      await tester.enterText(
        _textFieldIn(_numberInput('EffectMiscValueB0')),
        '4',
      );
      await tester.enterText(
        _textFieldIn(_numberInput('EffectMiscValueB0')),
        '-',
      );
      await tester.pump();

      // Switch to APPLY_AURA (6) + aura 182 (MiscValue -> flags, MiscValueB -> enum).
      vm.effectAura0Controller.init(182);
      await tester.pump();
      // Still Effect = 0 (numeric mode), so drafts must remain intact.
      expect(_numberInput('EffectMiscValue0'), findsOneWidget);
      expect(_numberInput('EffectMiscValueB0'), findsOneWidget);
      expect(vm.effectMiscValue0Group.numberController.controller.text, '-');
      expect(vm.effectMiscValueB0Group.numberController.controller.text, '-');

      vm.effect0Controller.init(6);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(_flagPicker('EffectMiscValue0'), findsOneWidget);
      expect(_enumPicker('EffectMiscValueB0'), findsOneWidget);
      expect(vm.effectMiscValue0Group.flagController.collect(), 33);
      expect(vm.effectMiscValueB0Group.enumController.collect(), 4);
      expect(
        tester
            .widget<FoxyFlagPicker>(_flagPicker('EffectMiscValue0'))
            .controller,
        same(vm.effectMiscValue0Group.flagController),
      );
      expect(
        tester
            .widget<FoxyEnumPicker<int>>(_enumPicker('EffectMiscValueB0'))
            .controller,
        same(vm.effectMiscValueB0Group.enumController),
      );

      // Switch to aura 220 (MiscValue -> number, MiscValueB -> enum), leave '-' in MiscValue,
      // then switch to Effect 30 (ENERGIZE: MiscValue -> enum, MiscValueB -> number).
      vm.effectAura0Controller.init(220);
      await tester.pumpAndSettle();
      expect(_numberInput('EffectMiscValue0'), findsOneWidget);
      expect(_enumPicker('EffectMiscValueB0'), findsOneWidget);

      await tester.enterText(
        _textFieldIn(_numberInput('EffectMiscValue0')),
        '-7',
      );
      await tester.enterText(
        _textFieldIn(_numberInput('EffectMiscValue0')),
        '-',
      );
      await tester.pump();

      vm.effect0Controller.init(30);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(_enumPicker('EffectMiscValue0'), findsOneWidget);
      expect(_numberInput('EffectMiscValueB0'), findsOneWidget);
      expect(vm.effectMiscValue0Group.enumController.collect(), -7);

      // Switch back to numeric, type valid value then '-', then switch to APPLY_GLYPH (74 -> reference).
      vm.effect0Controller.init(0);
      await tester.pumpAndSettle();
      await tester.enterText(
        _textFieldIn(_numberInput('EffectMiscValue0')),
        '123',
      );
      await tester.enterText(
        _textFieldIn(_numberInput('EffectMiscValue0')),
        '-',
      );
      await tester.pump();

      vm.effect0Controller.init(74);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(_glyphPicker('EffectMiscValue0'), findsOneWidget);
      expect(vm.effectMiscValue0Group.numberController.controller.text, '123');
      expect(
        tester
            .widget<FoxyEntityPicker<BriefGlyphPropertyEntity>>(
              _glyphPicker('EffectMiscValue0'),
            )
            .controller,
        same(vm.effectMiscValue0Group.numberController),
      );

      await tester.pumpWidget(const SizedBox());
    },
  );

  testWidgets(
    'Unchanged editor preserves invalid numeric draft and save validation blocks submission',
    (tester) async {
      final vm = SpellDetailViewModel();
      addTearDown(vm.dispose);
      await vm.initSignals(key: 1);

      await _pumpSpellView(tester, vm);

      final misc0 = _numberInput('EffectMiscValue0');
      await tester.scrollUntilVisible(
        misc0,
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();

      await tester.enterText(_textFieldIn(misc0), '-15');
      await tester.enterText(_textFieldIn(misc0), '-');
      await tester.pump();

      // Changing to another numeric-mode effect (2: SCHOOL_DAMAGE) preserves '-'.
      vm.effect0Controller.init(2);
      await tester.pumpAndSettle();
      expect(_numberInput('EffectMiscValue0'), findsOneWidget);
      expect(vm.effectMiscValue0Group.numberController.controller.text, '-');

      // Re-selecting the same effect (2) also preserves '-'.
      vm.effect0Controller.init(2);
      await tester.pumpAndSettle();
      expect(vm.effectMiscValue0Group.numberController.controller.text, '-');

      // Submitting in numeric mode triggers validation error dialog and blocks write.
      await tester.tap(find.text('保存'));
      await tester.pumpAndSettle();
      expect(find.textContaining('保存失败'), findsOneWidget);
      expect(repository.row.effectMiscValue0, 11);

      await tester.tap(find.text('确定'));
      await tester.pumpAndSettle();

      // Switching MiscValue0 to enum mode restores -15 while MiscValueB0's draft stays untouched.
      vm.effectMiscValueB0Group.numberController.controller.text = '-';
      vm.effect0Controller.init(30);
      await tester.pumpAndSettle();
      expect(_enumPicker('EffectMiscValue0'), findsOneWidget);
      expect(vm.effectMiscValue0Group.enumController.collect(), -15);
      expect(vm.effectMiscValueB0Group.numberController.controller.text, '-');

      // MiscValueB0 is still in numeric mode with '-', so save still fails validation.
      await tester.tap(find.text('保存'));
      await tester.pumpAndSettle();
      expect(find.textContaining('保存失败'), findsOneWidget);
      expect(repository.row.effectMiscValue0, 11);

      await tester.tap(find.text('确定'));
      await tester.pumpAndSettle();

      // Fix MiscValueB0 and save in enum mode for MiscValue0.
      vm.effectMiscValueB0Group.numberController.controller.text = '99';
      vm.effectMiscValue0Group.enumController.init(3);
      await tester.tap(find.text('保存'));
      await tester.pumpAndSettle();
      expect(repository.row.effect0, 30);
      expect(repository.row.effectMiscValue0, 3);
      expect(repository.row.effectMiscValueB0, 99);

      await tester.pumpWidget(const SizedBox());
    },
  );

  testWidgets('A typed effect mask saves only after the full input is valid', (
    tester,
  ) async {
    final vm = SpellDetailViewModel();
    addTearDown(vm.dispose);
    await vm.initSignals(key: 1);
    vm.effectAura0Controller.init(174);
    vm.effect0Controller.init(6);
    await _pumpEffectSection(tester, vm, index: 0);

    final field = _textFieldIn(_flagPicker('EffectMiscValue0'));
    await tester.enterText(field, '3 extra');
    await tester.pump();
    await expectLater(vm.persist(), throwsFormatException);
    expect(repository.row.effectMiscValue0, 11);

    await tester.enterText(field, '33');
    await tester.pump();
    await vm.persist();
    expect(repository.row.effectMiscValue0, 33);
    expect(repository.row.effectMiscValue1, 12);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets(
    'All three effect slots bind independently to their own controller groups',
    (tester) async {
      final vm = SpellDetailViewModel();
      addTearDown(vm.dispose);
      await vm.initSignals(key: 1);

      await _pumpAllEffectSections(tester, vm);

      // Put an invalid draft in slot 0 and slot 2 while switching slot 1.
      vm.effectMiscValue0Group.numberController.controller.text = '-';
      vm.effectMiscValue2Group.numberController.controller.text = '-';
      vm.effectMiscValue1Group.numberController.controller.text = '17';
      vm.effectMiscValue1Group.numberController.controller.text = '-';

      // Switch slot 1 to APPLY_AURA (6) + aura 174 (flags + enum).
      vm.effectAura1Controller.init(174);
      vm.effect1Controller.init(6);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      expect(_numberInput('EffectMiscValue0'), findsOneWidget);
      expect(_flagPicker('EffectMiscValue1'), findsOneWidget);
      expect(_enumPicker('EffectMiscValueB1'), findsOneWidget);
      expect(_numberInput('EffectMiscValue2'), findsOneWidget);

      // Slot 1 restored 17; slot 0 and slot 2 kept their '-' drafts.
      expect(vm.effectMiscValue1Group.flagController.collect(), 17);
      expect(vm.effectMiscValue0Group.numberController.controller.text, '-');
      expect(vm.effectMiscValue2Group.numberController.controller.text, '-');

      // Switch slot 2 to APPLY_GLYPH (74 -> reference).
      vm.effect2Controller.init(74);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(_glyphPicker('EffectMiscValue2'), findsOneWidget);
      expect(vm.effectMiscValue2Group.numberController.controller.text, '13');
      expect(vm.effectMiscValue0Group.numberController.controller.text, '-');

      // Interactive enum selection on slot 1 MiscValueB1 updates the group and saves after clearing slot 0.
      await tester.tap(_enumPicker('EffectMiscValueB1'));
      await tester.pumpAndSettle();
      await tester.tap(
        find.text(FoxyTexts.chinese.resolve(SpellEnums.statsEnumOptions[2]!)),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('确定'));
      await tester.pumpAndSettle();
      expect(vm.effectMiscValueB1Group.collect(), 2);

      await tester.pumpWidget(const SizedBox());
    },
  );
}

Finder _enumPicker(String placeholder) => find.byWidgetPredicate(
  (widget) =>
      widget is FoxyEnumPicker<int> && widget.placeholder == placeholder,
);

Finder _flagPicker(String placeholder) => find.byWidgetPredicate(
  (widget) => widget is FoxyFlagPicker && widget.placeholder == placeholder,
);

Finder _glyphPicker(String placeholder) => find.byWidgetPredicate(
  (widget) =>
      widget is FoxyEntityPicker<BriefGlyphPropertyEntity> &&
      widget.placeholder == placeholder,
);

Finder _numberInput(String placeholder) => find.byWidgetPredicate(
  (widget) =>
      widget is FoxyNumberInput<int> && widget.placeholder == placeholder,
);

Future<void> _pumpAllEffectSections(
  WidgetTester tester,
  SpellDetailViewModel viewModel,
) async {
  tester.view.physicalSize = const Size(1600, 1200);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(
    ShadApp(
      navigatorKey: FoxyRouter.router.navigatorKey,
      home: Scaffold(
        body: SingleChildScrollView(
          child: Column(
            children: [
              SpellEffectSectionView(
                viewModel: viewModel,
                title: '效果 0',
                index: 0,
              ),
              SpellEffectSectionView(
                viewModel: viewModel,
                title: '效果 1',
                index: 1,
              ),
              SpellEffectSectionView(
                viewModel: viewModel,
                title: '效果 2',
                index: 2,
              ),
            ],
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  expect(tester.takeException(), isNull);
}

Future<void> _pumpEffectSection(
  WidgetTester tester,
  SpellDetailViewModel viewModel, {
  required int index,
}) async {
  tester.view.physicalSize = const Size(1600, 1000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(
    ShadApp(
      navigatorKey: FoxyRouter.router.navigatorKey,
      home: Scaffold(
        body: SingleChildScrollView(
          child: SpellEffectSectionView(
            viewModel: viewModel,
            title: '效果 $index',
            index: index,
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  expect(tester.takeException(), isNull);
}

Future<void> _pumpSpellView(
  WidgetTester tester,
  SpellDetailViewModel viewModel,
) async {
  tester.view.physicalSize = const Size(1600, 1000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(
    ShadApp(
      navigatorKey: FoxyRouter.router.navigatorKey,
      home: Scaffold(body: SpellView(viewModel: viewModel)),
    ),
  );
  await tester.pumpAndSettle();
  expect(tester.takeException(), isNull);
}

Finder _textFieldIn(Finder parent) =>
    find.descendant(of: parent, matching: find.byType(EditableText));

class _MemorySpellRepository extends SpellRepository {
  SpellEntity row = const SpellEntity(
    id: 1,
    effectMiscValue0: 11,
    effectMiscValue1: 12,
    effectMiscValue2: 13,
    effectMiscValueB0: 21,
    effectMiscValueB1: 22,
    effectMiscValueB2: 23,
  );

  @override
  Future<SpellEntity?> getSpell(int key) async => row;

  @override
  Future<void> updateSpell(int originalKey, SpellEntity spell) async {
    row = spell;
  }
}
