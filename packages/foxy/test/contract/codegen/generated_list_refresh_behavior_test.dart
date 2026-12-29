import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_quest_item_entity.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_quest_item_repository.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_quest_item_linked_list_view_model.dart';
import 'package:foxy/feature/game_data/dialogue/entity/emote_text_entity.dart';
import 'package:foxy/feature/game_data/dialogue/repository/emote_text_repository.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/emote_text_list_view_model.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  tearDown(() => GetIt.instance.reset());

  group('Generated ListViewModel refresh', () {
    late _ListRepository repository;
    late EmoteTextListViewModel vm;
    const latestItems = [BriefEmoteTextEntity(id: 2, name: 'new')];

    setUp(() {
      repository = _ListRepository();
      GetIt.instance.registerSingleton<EmoteTextRepository>(repository);
      vm = EmoteTextListViewModel();
      addTearDown(vm.dispose);
    });

    Future<void> search(String name) {
      vm.nameController.init(name);
      return vm.search();
    }

    for (final fails in [false, true]) {
      test(
        'A completed newer query supersedes the older query ${fails ? 'error' : 'result'}',
        () async {
          final oldRequest = search('old');
          final newRequest = search('new');
          repository.latest.complete(2, latestItems);
          await newRequest;

          repository.old.count.complete(1);
          if (fails) {
            repository.old.items.completeError(StateError('old query failed'));
          } else {
            repository.old.items.complete([const BriefEmoteTextEntity(id: 1)]);
          }
          await oldRequest;

          expect(vm.items.value, latestItems);
          expect(vm.total.value, 2);
          expect(vm.errorMessage.value, isNull);
          expect(vm.refreshError.value, isNull);
          expect(vm.loading.value, isFalse);
        },
      );
    }

    test(
      'Query failures notify the UI and write failures propagate to the caller',
      () async {
        final request = search('new');
        repository.latest.count.complete(0);
        repository.latest.items.completeError(StateError('query failed'));
        await request;
        expect(
          FoxyTexts.chinese.resolve(vm.refreshError.value!),
          startsWith('刷新列表失败'),
        );
        expect(vm.refreshError.value, isA<FoxyMessage>());
        expect(
          FoxyTexts.english.resolve(vm.refreshError.value!),
          startsWith('Could not refresh the list.'),
        );

        await expectLater(vm.copy(1), throwsStateError);
        expect(vm.errorMessage.value, isNotNull);
        expect(
          FoxyTexts.chinese.resolve(vm.refreshError.value!),
          startsWith('刷新列表失败'),
        );
      },
    );

    test('Completing an older query leaves the newer query loading', () async {
      final oldRequest = search('old');
      final newRequest = search('new');
      repository.old.complete(1, [const BriefEmoteTextEntity(id: 1)]);
      await oldRequest;

      expect(vm.loading.value, isTrue);

      repository.latest.complete(2, latestItems);
      await newRequest;
      expect(vm.loading.value, isFalse);
    });
  });

  group('Generated LinkedListViewModel refresh', () {
    late _LinkedListRepository repository;
    late CreatureQuestItemLinkedListViewModel vm;
    const oldItems = [BriefCreatureQuestItemEntity(creatureEntry: 10, idx: 1)];
    const latestItems = [
      BriefCreatureQuestItemEntity(creatureEntry: 20, idx: 2),
    ];

    setUp(() {
      repository = _LinkedListRepository();
      GetIt.instance.registerSingleton<CreatureQuestItemRepository>(repository);
      vm = CreatureQuestItemLinkedListViewModel();
      addTearDown(vm.dispose);
    });

    test('A count from the previous parent cannot start a list query after the parent changes', () async {
      final oldRequest = vm.setLinkKey(10);
      final newRequest = vm.setLinkKey(20);
      repository.latest.complete(2, latestItems);
      await newRequest;
      repository.old.complete(1, oldItems);
      await oldRequest;

      expect(repository.old.listStarted.isCompleted, isFalse);
    });

    for (final fails in [false, true]) {
      test(
        'Changing the parent discards the previous list query ${fails ? 'error' : 'result'}',
        () async {
          final oldRequest = vm.setLinkKey(10);
          repository.old.count.complete(1);
          await repository.old.listStarted.future;
          final newRequest = vm.setLinkKey(20);
          repository.latest.complete(2, latestItems);
          await newRequest;

          if (fails) {
            repository.old.items.completeError(StateError('old list failed'));
          } else {
            repository.old.items.complete(oldItems);
          }
          await oldRequest;

          expect(vm.items.value, latestItems);
          expect(vm.total.value, 2);
          expect(vm.errorMessage.value, isNull);
          expect(vm.refreshError.value, isNull);
        },
      );
    }

    test(
      'The previous parent response leaves the current parent loading',
      () async {
        final oldRequest = vm.setLinkKey(10);
        repository.old.count.complete(1);
        await repository.old.listStarted.future;
        final newRequest = vm.setLinkKey(20);
        repository.old.items.complete(oldItems);
        await oldRequest;

        expect(vm.loading.value, isTrue);

        repository.latest.complete(2, latestItems);
        await newRequest;
        expect(vm.loading.value, isFalse);
      },
    );
  });
}

class _LinkedListRepository extends CreatureQuestItemRepository {
  final old = _PendingQuery<BriefCreatureQuestItemEntity>();
  final latest = _PendingQuery<BriefCreatureQuestItemEntity>();

  @override
  Future<int> countCreatureQuestItems(int creatureEntry) =>
      (creatureEntry == 10 ? old : latest).count.future;

  @override
  Future<List<BriefCreatureQuestItemEntity>> getBriefCreatureQuestItems(
    int creatureEntry, {
    int page = 1,
  }) => (creatureEntry == 10 ? old : latest).fetchItems();
}

class _ListRepository extends EmoteTextRepository {
  final old = _PendingQuery<BriefEmoteTextEntity>();
  final latest = _PendingQuery<BriefEmoteTextEntity>();

  @override
  Future<int> copyEmoteText(int key) async => throw StateError('copy failed');

  @override
  Future<int> countEmoteTexts({EmoteTextFilter? filter}) =>
      (filter!.name == 'old' ? old : latest).count.future;

  @override
  Future<List<BriefEmoteTextEntity>> getBriefEmoteTexts({
    int page = 1,
    EmoteTextFilter? filter,
  }) => (filter!.name == 'old' ? old : latest).fetchItems();
}

class _PendingQuery<T> {
  final count = Completer<int>();
  final items = Completer<List<T>>();
  final listStarted = Completer<void>();

  void complete(int total, List<T> data) {
    count.complete(total);
    items.complete(data);
  }

  Future<List<T>> fetchItems() {
    listStarted.complete();
    return items.future;
  }
}
