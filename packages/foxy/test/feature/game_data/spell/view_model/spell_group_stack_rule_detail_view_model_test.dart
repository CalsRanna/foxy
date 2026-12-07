import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_group_stack_rule_entity.dart';
import 'package:foxy/feature/game_data/spell/repository/spell_group_stack_rule_repository.dart';
import 'package:foxy/feature/game_data/spell/view_model/spell_group_stack_rule_detail_view_model.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _MemorySpellGroupStackRuleRepository repository;
  late SpellGroupStackRuleDetailViewModel viewModel;

  setUp(() {
    repository = _MemorySpellGroupStackRuleRepository();
    final eventBus = EventBus();
    addTearDown(eventBus.destroy);
    GetIt.instance
      ..registerSingleton<EventBus>(eventBus)
      ..registerSingleton<SpellGroupStackRuleRepository>(repository);
    viewModel = SpellGroupStackRuleDetailViewModel();
    addTearDown(viewModel.dispose);
  });

  tearDown(() => GetIt.instance.reset());

  test('Opening a ruleless spell group loads persistedKey and creates rule on save', () async {
    repository.memberGroups.add(1012);

    await viewModel.initSignals(key: 1012);

    expect(viewModel.persistedKey.value, 1012);
    expect(viewModel.hasStackRule.value, isFalse);
    expect(viewModel.groupIdController.collect(), 1012);

    viewModel.stackRuleController.init(1);
    viewModel.descriptionController.init('Added Stack Rule');
    await viewModel.persist();

    expect(repository.storedKeys, [1012]);
    expect(repository.updatedKeys, isEmpty);
    expect(viewModel.hasStackRule.value, isTrue);
    expect(viewModel.persistedKey.value, 1012);

    viewModel.descriptionController.init('Updated Stack Rule');
    await viewModel.persist();

    expect(repository.updatedKeys, [1012]);
    expect(repository.rules[1012]?.description, 'Updated Stack Rule');
  });

  test(
    'Opening a group with an existing stack rule updates it on save',
    () async {
      repository.rules[1001] = const SpellGroupStackRuleEntity(
        groupId: 1001,
        stackRule: 1,
        description: 'Well Fed',
      );

      await viewModel.initSignals(key: 1001);

      expect(viewModel.persistedKey.value, 1001);
      expect(viewModel.hasStackRule.value, isTrue);

      viewModel.descriptionController.init('Well Fed Updated');
      await viewModel.persist();

      expect(repository.storedKeys, isEmpty);
      expect(repository.updatedKeys, [1001]);
      expect(repository.rules[1001]?.description, 'Well Fed Updated');
    },
  );

  test('Opening a group with neither rule nor members throws', () async {
    await expectLater(
      viewModel.initSignals(key: 9999),
      throwsA(isA<RecordNotFoundException>()),
    );
  });
}

class _MemorySpellGroupStackRuleRepository
    extends SpellGroupStackRuleRepository {
  final rules = <int, SpellGroupStackRuleEntity>{};
  final memberGroups = <int>{};
  final storedKeys = <int>[];
  final updatedKeys = <int>[];

  @override
  Future<SpellGroupStackRuleEntity> createSpellGroupStackRule() async {
    return const SpellGroupStackRuleEntity(groupId: 2000);
  }

  @override
  Future<SpellGroupStackRuleEntity?> getSpellGroupStackRule(int key) async {
    return rules[key];
  }

  @override
  Future<bool> hasSpellGroupMembers(int key) async {
    return memberGroups.contains(key);
  }

  @override
  Future<int> storeSpellGroupStackRule(
    SpellGroupStackRuleEntity spellGroupStackRule,
  ) async {
    rules[spellGroupStackRule.groupId] = spellGroupStackRule;
    storedKeys.add(spellGroupStackRule.groupId);
    return spellGroupStackRule.groupId;
  }

  @override
  Future<void> updateSpellGroupStackRule(
    int originalKey,
    SpellGroupStackRuleEntity spellGroupStackRule,
  ) async {
    rules.remove(originalKey);
    rules[spellGroupStackRule.groupId] = spellGroupStackRule;
    updatedKeys.add(originalKey);
  }
}
