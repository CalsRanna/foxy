import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/quest/entity/quest_faction_reward_entity.dart';
import 'package:foxy/feature/game_data/quest/repository/quest_faction_reward_repository.dart';
import 'package:foxy/feature/game_data/quest/view_model/quest_faction_reward_list_view_model.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _RewardRepository repo;
  late QuestFactionRewardListViewModel vm;
  setUp(() {
    repo = _RewardRepository();
    final bus = EventBus();
    addTearDown(bus.destroy);
    GetIt.instance
      ..registerSingleton<EventBus>(bus)
      ..registerSingleton<QuestFactionRewardRepository>(repo);
    vm = QuestFactionRewardListViewModel();
    addTearDown(vm.dispose);
  });
  tearDown(() => GetIt.instance.reset());

  void expectCapacity(bool available) {
    expect(vm.canCreate, available);
    expect(vm.canCopy, available);
  }

  test(
    'A full table stays full with one or zero matches, including after reset',
    () async {
      expectCapacity(false);
      await vm.initSignals();
      expect(vm.total.value, 2);
      expectCapacity(false);

      vm.idController.init(2);
      await vm.search();
      expect(vm.total.value, 1);
      expect(vm.items.value.single.id, 2);
      expect(vm.items.value.single.difficulty9, 20);
      expectCapacity(false);

      vm.idController.init(3);
      await vm.search();
      expect(vm.items.value, isEmpty);
      expect(vm.total.value, 0);
      expectCapacity(false);

      await vm.reset();
      expect(vm.total.value, 2);
      expectCapacity(false);
    },
  );

  for (final id in [1, 2]) {
    test(
      'Removing ID $id restores capacity and copying fills it again',
      () async {
        vm.idController.init(id);
        await vm.search();
        await vm.destroy(id);
        expect(vm.total.value, 0);
        expect(vm.items.value, isEmpty);
        expectCapacity(true);

        await vm.reset();
        await vm.copy(vm.items.value.single.id);
        expect(vm.total.value, 2);
        expectCapacity(false);
      },
    );
  }

  test('Other IDs do not use a fixed slot, even with no matches', () async {
    repo.ids = {2, 7};
    await vm.initSignals();
    expect(vm.total.value, 2);
    expectCapacity(true);
    vm.idController.init(1);
    await vm.search();
    expect(vm.total.value, 0);
    expectCapacity(true);
  });

  test(
    'Stale refreshes cannot reopen a full table, and failures disable writes',
    () async {
      final pending = Completer<List<QuestFactionRewardEntity>>();
      repo.pending = pending;
      final first = vm.initSignals();
      repo.pending = null;
      await vm.search();
      pending.complete([const QuestFactionRewardEntity(id: 1)]);
      await first;
      expect(vm.total.value, 2);
      expectCapacity(false);

      await vm.destroy(1);
      expectCapacity(true);
      repo.pending = Completer<List<QuestFactionRewardEntity>>();
      final failed = vm.search();
      expectCapacity(false);
      repo.pending!.completeError(const ValidationException('query failed'));
      await failed;
      expect(FoxyTexts.chinese.resolve(vm.refreshError.value!), isNotEmpty);
      expect(vm.loading.value, isFalse);
      expectCapacity(false);
      repo.pending = null;
      await vm.search();
      expect(vm.refreshError.value, isNull);
      expectCapacity(true);
    },
  );
}

class _RewardRepository extends QuestFactionRewardRepository {
  Set<int> ids = {1, 2};
  Completer<List<QuestFactionRewardEntity>>? pending;

  @override
  Future<void> destroyQuestFactionReward(int key) async {
    ids.remove(key);
  }

  @override
  Future<QuestFactionRewardEntity?> getQuestFactionReward(int key) async =>
      ids.contains(key) ? QuestFactionRewardEntity(id: key) : null;

  @override
  Future<List<QuestFactionRewardEntity>> getQuestFactionRewards() async =>
      pending?.future ??
      ids
          .map((id) => QuestFactionRewardEntity(id: id, difficulty9: id * 10))
          .toList();

  @override
  Future<int> storeQuestFactionReward(QuestFactionRewardEntity row) async {
    ids.add(row.id);
    return row.id;
  }
}
