import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_entity.dart';
import 'package:foxy/feature/game_data/spell/repository/spell_repository.dart';
import 'package:foxy/feature/game_data/spell/view_model/spell_detail_view_model.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:get_it/get_it.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late _MemorySpellRepository repository;
  late SpellDetailViewModel vm;

  setUp(() async {
    repository = _MemorySpellRepository();
    final bus = EventBus();
    addTearDown(bus.destroy);
    GetIt.instance
      ..registerSingleton<EventBus>(bus)
      ..registerSingleton<SpellRepository>(repository);
    vm = SpellDetailViewModel();
    addTearDown(vm.dispose);
    await vm.initSignals(key: 1);
  });

  tearDown(() => GetIt.instance.reset());

  test('Returning to the original effect clears the dirty state', () {
    vm.markClean();
    vm.effect0Controller.init(30);
    expect(vm.dirtyListenable.value, isTrue);
    vm.effect0Controller.init(0);
    expect(vm.hasUnsavedChanges, isFalse);
    expect(vm.dirtyListenable.value, isFalse);

    vm.effect0Controller.init(30);
    vm.markClean();
    vm.effect0Controller.init(0);
    vm.effectMiscValue0Controller.controller.text = '-';
    vm.effect0Controller.init(30);
    expect(vm.hasUnsavedChanges, isFalse);
    expect(vm.dirtyListenable.value, isFalse);
  });

  test('Only a real editor change discards a partial integer', () async {
    final value = vm.effectMiscValue0Controller;
    value.controller.text = '-7';
    value.controller.text = '-';
    vm.effectMiscValueB0Controller.controller.text = '-';
    vm.effectMiscValue1Controller.controller.text = '-';
    vm.effect0Controller.init(2);
    expect(value.controller.text, '-');
    await expectLater(vm.persist(), throwsFormatException);
    expect(repository.row.effectMiscValue0, 11);

    vm.effect0Controller.init(30);
    // The existing page reads the numeric controller to seed its adapter.
    expect(value.collect(), -7);
    expect(vm.effectMiscValueB0Controller.controller.text, '-');
    expect(vm.effectMiscValue1Controller.controller.text, '-');
    await expectLater(vm.persist(), throwsFormatException);

    await vm.initSignals(key: 1);
    expect(value.collect(), 11);
    expect(vm.effectMiscValueB0Controller.collect(), 21);
    expect(vm.effectMiscValue1Controller.collect(), 12);
  });

  test(
    'Switching pickers never exposes a hidden invalid number to the page',
    () async {
      vm.effect0Controller.init(30);
      vm.effectMiscValue0Group.enumController.init(3);
      vm.effectMiscValue0Controller.controller.text = '-';
      await vm.persist();
      expect(repository.row.effectMiscValue0, 3);

      vm.effectAura0Controller.init(13);
      vm.effect0Controller.init(6);
      expect(vm.effectMiscValue0Controller.collect(), 3);
      expect(vm.effectMiscValue0Group.flagController.collect(), 3);
    },
  );

  for (var slot = 0; slot < 3; slot++) {
    test(
      'MiscValue pair $slot follows effect and aura through save and reload',
      () async {
        final (effect, aura, value, valueB) = [
          (
            vm.effect0Controller,
            vm.effectAura0Controller,
            vm.effectMiscValue0Group,
            vm.effectMiscValueB0Group,
          ),
          (
            vm.effect1Controller,
            vm.effectAura1Controller,
            vm.effectMiscValue1Group,
            vm.effectMiscValueB1Group,
          ),
          (
            vm.effect2Controller,
            vm.effectAura2Controller,
            vm.effectMiscValue2Group,
            vm.effectMiscValueB2Group,
          ),
        ][slot];
        final number = value.numberController.controller;
        final numberB = valueB.numberController.controller;
        number.text = '33';
        number.text = '-';
        numberB.text = '4';
        numberB.text = '-';
        aura.init(182);
        expect(number.text, '-');
        expect(numberB.text, '-');

        effect.init(6);
        expect(value.editor, IntegerFieldEditor.flags);
        expect(value.flagController.collect(), 33);
        expect(valueB.editor, IntegerFieldEditor.enumValue);
        expect(valueB.enumController.collect(), 4);
        value.flagController.init(65);
        valueB.enumController.init(2);
        number.text = '-';
        numberB.text = '-';
        await vm.persist();
        effect.init(0);
        await vm.initSignals(key: 1);
        expect(value.editor, IntegerFieldEditor.flags);
        expect(value.collect(), 65);
        expect(valueB.editor, IntegerFieldEditor.enumValue);
        expect(valueB.collect(), 2);

        aura.init(220);
        expect(value.editor, IntegerFieldEditor.number);
        number.text = '3';
        number.text = '-';
        expect(valueB.editor, IntegerFieldEditor.enumValue);
        await expectLater(vm.persist(), throwsFormatException);
        aura.init(137);
        expect(value.editor, IntegerFieldEditor.enumValue);
        expect(value.collect(), 3);
        expect(valueB.editor, IntegerFieldEditor.number);
        value.enumController.init(-1);
        numberB.text = '-42';
        number.text = '-';
        await vm.persist();
        await vm.initSignals(key: 1);
        expect(value.collect(), -1);
        expect(valueB.collect(), -42);

        effect.init(74);
        expect(value.editor, IntegerFieldEditor.reference);
        expect(number.text, '-1');
        number.text = '123';
        await vm.persist();
        await vm.initSignals(key: 1);
        expect(value.collect(), 123);
        number.text = '-';
        await expectLater(vm.persist(), throwsFormatException);
        effect.init(0);
        expect(value.editor, IntegerFieldEditor.number);
        expect(value.collect(), 123);
        number.text = '-5';
        await vm.persist();
        await vm.initSignals(key: 1);
        expect(value.collect(), -5);
      },
    );
  }
}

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
