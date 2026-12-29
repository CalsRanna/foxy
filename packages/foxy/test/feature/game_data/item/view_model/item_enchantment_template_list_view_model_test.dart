import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/item/entity/item_enchantment_template_entity.dart';
import 'package:foxy/feature/game_data/item/repository/item_enchantment_template_repository.dart';
import 'package:foxy/feature/game_data/item/view_model/item_enchantment_template_detail_view_model.dart';
import 'package:foxy/feature/game_data/item/view_model/item_enchantment_template_list_view_model.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('BriefItemEnchantmentTemplateEntityDisplay', () {
    test(
      'Resolves referenceKind and displayName from item_template counts',
      () {
        const propertyRow = BriefItemEnchantmentTemplateEntity(
          entry: 10,
          ench: 5,
          propertyName: '灵猴之',
          suffixName: '雄鹰之',
          propertyItemCount: 3,
        );
        expect(
          propertyRow.referenceKind,
          ItemEnchantmentReferenceKind.randomProperty,
        );
        expect(
          FoxyTexts.chinese.resolve(propertyRow.referenceKindLabel),
          '随机属性',
        );
        expect(propertyRow.displayName, '灵猴之');

        const suffixRow = BriefItemEnchantmentTemplateEntity(
          entry: 20,
          ench: 5,
          propertyName: '灵猴之',
          suffixName: '雄鹰之',
          suffixItemCount: 2,
        );
        expect(
          suffixRow.referenceKind,
          ItemEnchantmentReferenceKind.randomSuffix,
        );
        expect(FoxyTexts.chinese.resolve(suffixRow.referenceKindLabel), '随机后缀');
        expect(suffixRow.displayName, '雄鹰之');

        const unboundAmbiguous = BriefItemEnchantmentTemplateEntity(
          entry: 30,
          ench: 5,
          propertyName: '灵猴之',
          suffixName: '雄鹰之',
        );
        expect(
          unboundAmbiguous.referenceKind,
          ItemEnchantmentReferenceKind.unbound,
        );
        expect(
          FoxyTexts.chinese.resolve(unboundAmbiguous.referenceKindLabel),
          '未绑定',
        );
        expect(unboundAmbiguous.displayName, '灵猴之 / 雄鹰之');

        const unboundUnique = BriefItemEnchantmentTemplateEntity(
          entry: 31,
          ench: 500,
          propertyName: '灵猴之',
        );
        expect(unboundUnique.displayName, '灵猴之');

        const conflictRow = BriefItemEnchantmentTemplateEntity(
          entry: 40,
          ench: 5,
          propertyName: '灵猴之',
          suffixName: '雄鹰之',
          propertyItemCount: 1,
          suffixItemCount: 1,
        );
        expect(
          conflictRow.referenceKind,
          ItemEnchantmentReferenceKind.conflict,
        );
        expect(FoxyTexts.chinese.resolve(conflictRow.referenceKindLabel), '冲突');
        expect(conflictRow.displayName, '灵猴之 / 雄鹰之');
      },
    );
  });

  group('ItemEnchantmentTemplateListViewModel', () {
    const firstRow = BriefItemEnchantmentTemplateEntity(
      entry: 10,
      ench: 1,
      propertyName: '灵猴之',
      propertyItemCount: 2,
    );
    const lastRow = BriefItemEnchantmentTemplateEntity(
      entry: 10,
      ench: 51,
      suffixName: '雄鹰之',
      suffixItemCount: 1,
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

        viewModel.entryController.init(10);
        viewModel.enchController.init('灵猴');
        await viewModel.search();

        expect(viewModel.page.value, 1);
        expect(repository.lastFilter?.entry, 10);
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

    test('Resolves referenceKind on load and when entry changes', () async {
      const key = ItemEnchantmentTemplateKey(entry: 200, ench: 15);
      repository.rows[key] = const ItemEnchantmentTemplateEntity(
        entry: 200,
        ench: 15,
        chance: 25.5,
      );
      repository.referenceKinds[200] =
          ItemEnchantmentReferenceKind.randomSuffix;
      repository.referenceKinds[10] =
          ItemEnchantmentReferenceKind.randomProperty;

      await viewModel.initSignals(key: key);
      expect(
        viewModel.referenceKind.value,
        ItemEnchantmentReferenceKind.randomSuffix,
      );

      viewModel.entryController.init(10);
      await Future<void>.delayed(Duration.zero);
      expect(
        viewModel.referenceKind.value,
        ItemEnchantmentReferenceKind.randomProperty,
      );

      viewModel.entryController.init(999);
      await Future<void>.delayed(Duration.zero);
      expect(
        viewModel.referenceKind.value,
        ItemEnchantmentReferenceKind.unbound,
      );
    });

    test(
      'Creates records and falls back to unbound when lookup fails',
      () async {
        repository.throwOnResolve = true;
        await viewModel.initSignals();

        expect(
          viewModel.referenceKind.value,
          ItemEnchantmentReferenceKind.unbound,
        );
        expect(viewModel.persistedKey.value, isNull);

        viewModel.entryController.init(200);
        viewModel.enchController.init(15);
        viewModel.chanceController.init(25.5);
        await viewModel.persist();

        const key = ItemEnchantmentTemplateKey(entry: 200, ench: 15);
        expect(viewModel.persistedKey.value, key);
        expect(
          repository.rows[key],
          const ItemEnchantmentTemplateEntity(
            entry: 200,
            ench: 15,
            chance: 25.5,
          ),
        );
      },
    );
  });
}

class _EnchantmentRepository extends ItemEnchantmentTemplateRepository {
  int totalCount = 0;
  final pages = <int, List<BriefItemEnchantmentTemplateEntity>>{};
  final rows = <ItemEnchantmentTemplateKey, ItemEnchantmentTemplateEntity>{};
  final referenceKinds = <int, ItemEnchantmentReferenceKind>{};
  bool throwOnResolve = false;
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
  Future<ItemEnchantmentTemplateEntity> createItemEnchantmentTemplate() async =>
      const ItemEnchantmentTemplateEntity(entry: 1);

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
  Future<ItemEnchantmentReferenceKind> resolveReferenceKind(int entry) async {
    if (throwOnResolve) {
      throw StateError('database unavailable');
    }
    return referenceKinds[entry] ?? ItemEnchantmentReferenceKind.unbound;
  }

  @override
  Future<void> storeItemEnchantmentTemplate(
    ItemEnchantmentTemplateEntity entity,
  ) async {
    rows[ItemEnchantmentTemplateKey.fromEntity(entity)] = entity;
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
