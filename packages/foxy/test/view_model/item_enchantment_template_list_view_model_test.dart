import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/entity/brief_item_enchantment_template_entity.dart';
import 'package:foxy/entity/item_enchantment_template_entity.dart';
import 'package:foxy/event/event_bus.dart';
import 'package:foxy/repository/item_enchantment_template_repository.dart';
import 'package:foxy/view_model/item_enchantment_template_detail_view_model.dart';
import 'package:foxy/view_model/item_enchantment_template_list_view_model.dart';
import 'package:get_it/get_it.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('ItemEnchantmentTemplateListViewModel', () {
    const firstRow = BriefItemEnchantmentTemplateEntity(
      entry: 10,
      ench: 1,
      propertyName: '灵猴之',
    );
    const lastRow = BriefItemEnchantmentTemplateEntity(
      entry: 10,
      ench: 51,
      suffixName: '雄鹰之',
    );
    late _EnchantmentRepository repository;
    late ItemEnchantmentTemplateListViewModel viewModel;

    setUp(() {
      repository = _EnchantmentRepository();
      repository.totalCount = 51;
      repository.pages.addAll({
        1: [firstRow],
        2: [lastRow],
      });
      final eventBus = EventBus();
      addTearDown(eventBus.destroy);
      GetIt.instance
        ..registerSingleton<EventBus>(eventBus)
        ..registerSingleton<ItemEnchantmentTemplateRepository>(repository);
      viewModel = ItemEnchantmentTemplateListViewModel();
      addTearDown(viewModel.dispose);
    });

    tearDown(() => GetIt.instance.reset());

    test(
      'Searching by entry and ench resets page and forwards filter',
      () async {
        await viewModel.initSignals();
        await viewModel.paginate(2);

        expect(viewModel.page.value, 2);
        expect(viewModel.items.value, [lastRow]);

        viewModel.entryController.init('10');
        viewModel.enchController.init('灵猴');
        await viewModel.search();

        expect(viewModel.page.value, 1);
        expect(repository.lastFilter?.entry, '10');
        expect(repository.lastFilter?.ench, '灵猴');
      },
    );

    test('Deleting the final row on the last page returns to the previous valid page', () async {
      await viewModel.initSignals();
      await viewModel.paginate(2);
      repository.onDestroy = (key) {
        expect(key, lastRow.key);
        repository.totalCount = 50;
        repository.pages.remove(2);
      };

      await viewModel.destroy(viewModel.items.value.single.key);

      expect(viewModel.page.value, 1);
      expect(viewModel.total.value, 50);
      expect(viewModel.items.value, [firstRow]);
      expect(viewModel.submitting.value, isFalse);
    });
  });

  group('ItemEnchantmentTemplateDetailViewModel', () {
    late _EnchantmentRepository repository;
    late ItemEnchantmentTemplateDetailViewModel viewModel;

    setUp(() {
      repository = _EnchantmentRepository();
      final eventBus = EventBus();
      addTearDown(eventBus.destroy);
      GetIt.instance
        ..registerSingleton<EventBus>(eventBus)
        ..registerSingleton<ItemEnchantmentTemplateRepository>(repository);
      viewModel = ItemEnchantmentTemplateDetailViewModel();
      addTearDown(viewModel.dispose);
    });

    tearDown(() => GetIt.instance.reset());

    test('Creates and updates records while preserving kind', () async {
      await viewModel.initWithKind(
        initialKind: ItemEnchantmentKind.randomSuffix,
      );

      expect(viewModel.kind, ItemEnchantmentKind.randomSuffix);
      expect(viewModel.persistedKey.value, isNull);

      viewModel.entryController.init(200);
      viewModel.enchController.init(15);
      viewModel.chanceController.init(25.5);
      await viewModel.persist();

      const key = ItemEnchantmentTemplateKey(entry: 200, ench: 15);
      expect(viewModel.persistedKey.value, key);
      expect(
        repository.rows[key],
        const ItemEnchantmentTemplateEntity(entry: 200, ench: 15, chance: 25.5),
      );
    });
  });
}

class _EnchantmentRepository extends ItemEnchantmentTemplateRepository {
  int totalCount = 0;
  final pages = <int, List<BriefItemEnchantmentTemplateEntity>>{};
  final rows = <ItemEnchantmentTemplateKey, ItemEnchantmentTemplateEntity>{};
  ItemEnchantmentTemplateFilter? lastFilter;
  void Function(ItemEnchantmentTemplateKey)? onDestroy;

  @override
  Future<int> countItemEnchantmentTemplates({
    ItemEnchantmentTemplateFilter? filter,
  }) async {
    lastFilter = filter;
    return totalCount;
  }

  @override
  Future<ItemEnchantmentTemplateEntity> createItemEnchantmentTemplate([
    int? entry,
  ]) async => ItemEnchantmentTemplateEntity(entry: entry ?? 1);

  @override
  Future<void> destroyItemEnchantmentTemplate(
    ItemEnchantmentTemplateKey key,
  ) async => onDestroy?.call(key);

  @override
  Future<List<BriefItemEnchantmentTemplateEntity>>
  getBriefItemEnchantmentTemplates({
    ItemEnchantmentTemplateFilter? filter,
    int page = 1,
  }) async {
    lastFilter = filter;
    return pages[page] ?? const [];
  }

  @override
  Future<ItemEnchantmentTemplateEntity?> getItemEnchantmentTemplate(
    ItemEnchantmentTemplateKey key,
  ) async => rows[key];

  @override
  Future<ItemEnchantmentTemplateKey> storeItemEnchantmentTemplate(
    ItemEnchantmentTemplateEntity entity,
  ) async {
    final key = ItemEnchantmentTemplateKey.fromEntity(entity);
    rows[key] = entity;
    return key;
  }

  @override
  Future<void> updateItemEnchantmentTemplate(
    ItemEnchantmentTemplateKey originalKey,
    ItemEnchantmentTemplateEntity entity,
  ) async {
    rows.remove(originalKey);
    rows[ItemEnchantmentTemplateKey.fromEntity(entity)] = entity;
  }
}
