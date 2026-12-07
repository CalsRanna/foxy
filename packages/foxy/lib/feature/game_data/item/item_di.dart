import 'package:foxy/feature/game_data/item/repository/currency_category_repository.dart';
import 'package:foxy/feature/game_data/item/repository/currency_type_repository.dart';
import 'package:foxy/feature/game_data/item/repository/dbc_item_repository.dart';
import 'package:foxy/feature/game_data/item/repository/gem_property_repository.dart';
import 'package:foxy/feature/game_data/item/repository/glyph_property_repository.dart';
import 'package:foxy/feature/game_data/item/repository/item_bag_family_repository.dart';
import 'package:foxy/feature/game_data/item/repository/item_display_info_repository.dart';
import 'package:foxy/feature/game_data/item/repository/item_enchantment_template_repository.dart';
import 'package:foxy/feature/game_data/item/repository/item_extended_cost_repository.dart';
import 'package:foxy/feature/game_data/item/repository/item_limit_category_repository.dart';
import 'package:foxy/feature/game_data/item/repository/item_purchase_group_repository.dart';
import 'package:foxy/feature/game_data/item/repository/item_random_properties_repository.dart';
import 'package:foxy/feature/game_data/item/repository/item_random_suffix_repository.dart';
import 'package:foxy/feature/game_data/item/repository/item_set_repository.dart';
import 'package:foxy/feature/game_data/item/repository/item_template_locale_repository.dart';
import 'package:foxy/feature/game_data/item/repository/item_template_repository.dart';
import 'package:foxy/feature/game_data/item/repository/item_visual_effect_repository.dart';
import 'package:foxy/feature/game_data/item/repository/item_visuals_repository.dart';
import 'package:foxy/feature/game_data/item/repository/scaling_stat_distribution_repository.dart';
import 'package:foxy/feature/game_data/item/repository/scaling_stat_value_repository.dart';
import 'package:foxy/feature/game_data/item/repository/totem_category_repository.dart';
import 'package:foxy/feature/game_data/item/use_case/copy_item_template_use_case.dart';
import 'package:foxy/feature/game_data/item/use_case/destroy_item_template_use_case.dart';
import 'package:foxy/feature/game_data/item/use_case/save_item_template_use_case.dart';
import 'package:foxy/feature/game_data/item/view_model/currency_type_detail_view_model.dart';
import 'package:foxy/feature/game_data/item/view_model/currency_type_list_view_model.dart';
import 'package:foxy/feature/game_data/item/view_model/gem_property_detail_view_model.dart';
import 'package:foxy/feature/game_data/item/view_model/gem_property_list_view_model.dart';
import 'package:foxy/feature/game_data/item/view_model/glyph_property_detail_view_model.dart';
import 'package:foxy/feature/game_data/item/view_model/glyph_property_list_view_model.dart';
import 'package:foxy/feature/game_data/item/view_model/item_display_info_detail_view_model.dart';
import 'package:foxy/feature/game_data/item/view_model/item_display_info_list_view_model.dart';
import 'package:foxy/feature/game_data/item/view_model/item_enchantment_template_detail_view_model.dart';
import 'package:foxy/feature/game_data/item/view_model/item_enchantment_template_list_view_model.dart';
import 'package:foxy/feature/game_data/item/view_model/item_extended_cost_detail_view_model.dart';
import 'package:foxy/feature/game_data/item/view_model/item_extended_cost_list_view_model.dart';
import 'package:foxy/feature/game_data/item/view_model/item_random_properties_detail_view_model.dart';
import 'package:foxy/feature/game_data/item/view_model/item_random_properties_list_view_model.dart';
import 'package:foxy/feature/game_data/item/view_model/item_random_suffix_detail_view_model.dart';
import 'package:foxy/feature/game_data/item/view_model/item_random_suffix_list_view_model.dart';
import 'package:foxy/feature/game_data/item/view_model/item_set_detail_view_model.dart';
import 'package:foxy/feature/game_data/item/view_model/item_set_list_view_model.dart';
import 'package:foxy/feature/game_data/item/view_model/item_template_detail_view_model.dart';
import 'package:foxy/feature/game_data/item/view_model/item_template_list_view_model.dart';
import 'package:foxy/feature/game_data/item/view_model/scaling_stat_distribution_detail_view_model.dart';
import 'package:foxy/feature/game_data/item/view_model/scaling_stat_distribution_list_view_model.dart';
import 'package:foxy/feature/game_data/item/view_model/scaling_stat_value_detail_view_model.dart';
import 'package:foxy/feature/game_data/item/view_model/scaling_stat_value_list_view_model.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';

abstract final class ItemDi {
  static void register(GetIt getIt) {
    getIt.registerFactory(() => ItemTemplateListViewModel());
    getIt.registerFactory(() => ItemTemplateDetailViewModel());
    getIt.registerFactory(() => ItemEnchantmentTemplateListViewModel());
    getIt.registerFactory(() => ItemEnchantmentTemplateDetailViewModel());
    getIt.registerFactory(() => ItemRandomPropertiesListViewModel());
    getIt.registerFactory(() => ItemRandomPropertiesDetailViewModel());
    getIt.registerFactory(() => ItemRandomSuffixListViewModel());
    getIt.registerFactory(() => ItemRandomSuffixDetailViewModel());
    getIt.registerFactory(() => ItemDisplayInfoListViewModel());
    getIt.registerFactory(() => ItemDisplayInfoDetailViewModel());
    getIt.registerFactory(() => ItemExtendedCostListViewModel());
    getIt.registerFactory(() => ItemExtendedCostDetailViewModel());
    getIt.registerFactory(() => ScalingStatDistributionListViewModel());
    getIt.registerFactory(() => ScalingStatDistributionDetailViewModel());
    getIt.registerFactory(() => GemPropertyListViewModel());
    getIt.registerFactory(() => GemPropertyDetailViewModel());
    getIt.registerFactory(() => GlyphPropertyListViewModel());
    getIt.registerFactory(() => GlyphPropertyDetailViewModel());
    getIt.registerFactory(() => CurrencyTypeListViewModel());
    getIt.registerFactory(() => CurrencyTypeDetailViewModel());
    getIt.registerFactory(() => ScalingStatValueListViewModel());
    getIt.registerFactory(() => ScalingStatValueDetailViewModel());
    getIt.registerFactory(() => ItemSetListViewModel());
    getIt.registerFactory(() => ItemSetDetailViewModel());
    getIt.registerLazySingleton(() => CurrencyTypeRepository());
    getIt.registerLazySingleton(() => CurrencyCategoryRepository());
    getIt.registerLazySingleton(() => DbcItemRepository());
    getIt.registerLazySingleton(() => GemPropertyRepository());
    getIt.registerLazySingleton(() => GlyphPropertyRepository());
    getIt.registerLazySingleton(() => ItemDisplayInfoRepository());
    getIt.registerLazySingleton(() => ItemBagFamilyRepository());
    getIt.registerLazySingleton(() => ItemEnchantmentTemplateRepository());
    getIt.registerLazySingleton(() => ItemExtendedCostRepository());
    getIt.registerLazySingleton(() => ItemPurchaseGroupRepository());
    getIt.registerLazySingleton(() => ItemLimitCategoryRepository());
    getIt.registerLazySingleton(() => ItemRandomPropertiesRepository());
    getIt.registerLazySingleton(() => ItemRandomSuffixRepository());
    getIt.registerLazySingleton(() => ItemSetRepository());
    getIt.registerLazySingleton(() => ItemVisualEffectRepository());
    getIt.registerLazySingleton(() => ItemVisualsRepository());
    getIt.registerLazySingleton(() => ItemTemplateLocaleRepository());
    getIt.registerLazySingleton(() => ItemTemplateRepository());
    getIt.registerLazySingleton(() => ScalingStatDistributionRepository());
    getIt.registerLazySingleton(() => ScalingStatValueRepository());
    getIt.registerLazySingleton(() => TotemCategoryRepository());
    getIt.registerLazySingleton(
      () => SaveItemTemplateUseCase(
        itemTemplateRepository: getIt.get<ItemTemplateRepository>(),
        dbcItemRepository: getIt.get<DbcItemRepository>(),
        activityLogService: getIt.get<ActivityLogService>(),
      ),
    );
    getIt.registerLazySingleton(
      () => CopyItemTemplateUseCase(
        itemTemplateRepository: getIt.get<ItemTemplateRepository>(),
        dbcItemRepository: getIt.get<DbcItemRepository>(),
        activityLogService: getIt.get<ActivityLogService>(),
      ),
    );
    getIt.registerLazySingleton(
      () => DestroyItemTemplateUseCase(
        itemTemplateRepository: getIt.get<ItemTemplateRepository>(),
        dbcItemRepository: getIt.get<DbcItemRepository>(),
        activityLogService: getIt.get<ActivityLogService>(),
      ),
    );
  }
}
