import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/world/entity/player_create_info_entity.dart';
import 'package:foxy/feature/game_data/world/entity/player_create_info_item_entity.dart';
import 'package:foxy/feature/game_data/world/repository/player_create_info_item_repository.dart';
import 'package:foxy/feature/game_data/world/view_model/player_create_info_item_linked_list_view_model.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const first = PlayerCreateInfoKey(race: 1, class_: 2);
  const second = PlayerCreateInfoKey(race: 1, class_: 3);
  late _Items repo;
  late PlayerCreateInfoItemLinkedListViewModel vm;

  setUp(() {
    repo = _Items();
    GetIt.instance.registerSingleton<PlayerCreateInfoItemRepository>(repo);
    vm = PlayerCreateInfoItemLinkedListViewModel();
    addTearDown(vm.dispose);
  });

  tearDown(() => GetIt.instance.reset());

  test(
    'Changing only the class drops old rows and ignores a late page',
    () async {
      await vm.setLinkKey(first);
      expect(vm.items.value.single.class_, 2);
      final stale = vm.paginate(2);
      await repo.pageStarted.future;
      repo.failCount = true;
      await vm.setLinkKey(second);
      expect(vm.refreshError.value, isNotNull);
      expect(vm.items.value, isEmpty);
      expect(vm.total.value, 0);
      expect(vm.page.value, 1);
      repo.page.complete([const BriefPlayerCreateInfoItemEntity(class_: 2)]);
      await stale;
      expect(vm.items.value, isEmpty);
      expect(vm.loading.value, isFalse);
      repo.failCount = false;
      await vm.setLinkKey(second);
      expect(vm.items.value.single.class_, 3);
    },
  );

  test('A failed save preserves the parent and draft', () async {
    await vm.setLinkKey(first);
    await vm.create();
    vm.itemIdController.init(12);
    await expectLater(vm.persist(), throwsA(isA<DuplicateKeyException>()));
    expect(vm.linkKey.value, first);
    expect(vm.itemIdController.collect(), 12);
    expect(vm.submitting.value, isFalse);
    expect(vm.errorMessage.value, isNotNull);
  });
}

class _Items extends PlayerCreateInfoItemRepository {
  final page = Completer<List<BriefPlayerCreateInfoItemEntity>>();
  final pageStarted = Completer<void>();
  bool failCount = false;

  @override
  Future<int> countPlayerCreateInfoItems(int race, int class_) async {
    if (failCount) throw StateError('count failed');
    return kPageSize + 1;
  }

  @override
  Future<List<BriefPlayerCreateInfoItemEntity>> getBriefPlayerCreateInfoItems(
    int race,
    int class_, {
    int page = 1,
  }) async {
    if (page == 2) {
      pageStarted.complete();
      return this.page.future;
    }
    return [BriefPlayerCreateInfoItemEntity(race: race, class_: class_)];
  }

  @override
  Future<void> storePlayerCreateInfoItem(
    PlayerCreateInfoItemEntity playerCreateInfoItem,
  ) async {
    throw DuplicateKeyException('duplicate item');
  }
}
