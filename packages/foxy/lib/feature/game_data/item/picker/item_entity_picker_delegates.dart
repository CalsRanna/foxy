import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/item/entity/currency_category_entity.dart';
import 'package:foxy/feature/game_data/item/entity/dbc_item_entity.dart';
import 'package:foxy/feature/game_data/item/entity/gem_property_entity.dart';
import 'package:foxy/feature/game_data/item/entity/glyph_property_entity.dart';
import 'package:foxy/feature/game_data/item/entity/item_display_info_entity.dart';
import 'package:foxy/feature/game_data/item/entity/item_enchantment_template_entity.dart';
import 'package:foxy/feature/game_data/item/entity/item_extended_cost_entity.dart';
import 'package:foxy/feature/game_data/item/entity/item_limit_category_entity.dart';
import 'package:foxy/feature/game_data/item/entity/item_purchase_group_entity.dart';
import 'package:foxy/feature/game_data/item/entity/item_random_properties_entity.dart';
import 'package:foxy/feature/game_data/item/entity/item_random_suffix_entity.dart';
import 'package:foxy/feature/game_data/item/entity/item_set_entity.dart';
import 'package:foxy/feature/game_data/item/entity/item_template_entity.dart';
import 'package:foxy/feature/game_data/item/entity/item_visuals_entity.dart';
import 'package:foxy/feature/game_data/item/entity/scaling_stat_distribution_entity.dart';
import 'package:foxy/feature/game_data/item/entity/totem_category_entity.dart';
import 'package:foxy/feature/game_data/item/repository/currency_category_repository.dart';
import 'package:foxy/feature/game_data/item/repository/dbc_item_repository.dart';
import 'package:foxy/feature/game_data/item/repository/gem_property_repository.dart';
import 'package:foxy/feature/game_data/item/repository/glyph_property_repository.dart';
import 'package:foxy/feature/game_data/item/repository/item_display_info_repository.dart';
import 'package:foxy/feature/game_data/item/repository/item_enchantment_template_repository.dart';
import 'package:foxy/feature/game_data/item/repository/item_extended_cost_repository.dart';
import 'package:foxy/feature/game_data/item/repository/item_limit_category_repository.dart';
import 'package:foxy/feature/game_data/item/repository/item_purchase_group_repository.dart';
import 'package:foxy/feature/game_data/item/repository/item_random_properties_repository.dart';
import 'package:foxy/feature/game_data/item/repository/item_random_suffix_repository.dart';
import 'package:foxy/feature/game_data/item/repository/item_set_repository.dart';
import 'package:foxy/feature/game_data/item/repository/item_template_repository.dart';
import 'package:foxy/feature/game_data/item/repository/item_visuals_repository.dart';
import 'package:foxy/feature/game_data/item/repository/scaling_stat_distribution_repository.dart';
import 'package:foxy/feature/game_data/item/repository/totem_category_repository.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';

/// Entity picker delegates for the `item` game-data domain.
class ItemEntityPickerDelegates {
  static final instance = ItemEntityPickerDelegates._();

  static FoxyEntityPickerDelegate<BriefCurrencyCategoryEntity>
  get currencyCategory => instance._currencyCategory;

  static FoxyEntityPickerDelegate<BriefGemPropertyEntity> get gemProperty =>
      instance._gemProperty;

  static FoxyEntityPickerDelegate<BriefGlyphPropertyEntity> get glyphProperty =>
      instance._glyphProperty;

  static FoxyEntityPickerDelegate<BriefDbcItemEntity>
  get handEquippableDbcItem => instance._handEquippableDbcItem;

  static FoxyEntityPickerDelegate<BriefItemDisplayInfoEntity>
  get itemDisplayInfo => instance._itemDisplayInfo;

  static FoxyEntityPickerDelegate<BriefItemExtendedCostEntity>
  get itemExtendedCost => instance._itemExtendedCost;

  static FoxyEntityPickerDelegate<BriefItemLimitCategoryEntity>
  get itemLimitCategory => instance._itemLimitCategory;

  static FoxyEntityPickerDelegate<BriefItemPurchaseGroupEntity>
  get itemPurchaseGroup => instance._itemPurchaseGroup;

  static FoxyEntityPickerDelegate<BriefItemRandomPropertiesEntity>
  get itemRandomProperties => instance._itemRandomProperties;

  static FoxyEntityPickerDelegate<BriefItemRandomSuffixEntity>
  get itemRandomSuffix => instance._itemRandomSuffix;

  static FoxyEntityPickerDelegate<BriefItemSetEntity> get itemSet =>
      instance._itemSet;

  static FoxyEntityPickerDelegate<BriefItemTemplateEntity> get itemTemplate =>
      instance._itemTemplate;

  static FoxyEntityPickerDelegate<BriefItemVisualsEntity> get itemVisuals =>
      instance._itemVisuals;

  static FoxyEntityPickerDelegate<BriefItemEnchantmentTemplateEntity>
  get randomPropertyGroup => instance._randomPropertyGroup;

  static FoxyEntityPickerDelegate<BriefItemEnchantmentTemplateEntity>
  get randomSuffixGroup => instance._randomSuffixGroup;

  static FoxyEntityPickerDelegate<BriefScalingStatDistributionEntity>
  get scalingStatDistribution => instance._scalingStatDistribution;

  static FoxyEntityPickerDelegate<BriefTotemCategoryEntity> get totemCategory =>
      instance._totemCategory;

  late final _currencyCategory =
      FoxyEntityPickerDelegate<BriefCurrencyCategoryEntity>(
        title: FoxyMetadataItemMessages.currencyTypeCategoryId,
        errorLabel:
            FoxyMetadataItemMessages.pickerCurrencyCategoriesSearchFailed,
        filters: const [
          FoxyEntityPickerFilter.integer(
            FoxyMetadataItemMessages.pickerCategoryId,
          ),
          FoxyEntityPickerFilter(FoxyMetadataItemMessages.pickerCategoryName),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyMetadataCreatureMessages.pickerId,
            width: 120,
            text: (BriefCurrencyCategoryEntity row) => row.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataCreatureMessages.pickerName,
            text: (BriefCurrencyCategoryEntity row) => row.nameLangZhCN,
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataItemMessages.pickerFlags,
            width: 120,
            text: (BriefCurrencyCategoryEntity row) => row.flags.toString(),
          ),
        ],
        idOf: (BriefCurrencyCategoryEntity row) => row.id,
        fetch: (page, values) => GetIt.instance
            .get<CurrencyCategoryRepository>()
            .getBriefCurrencyCategories(
              page: page,
              filter: CurrencyCategoryFilter(
                id: values.integer(0),
                name: values.text(1),
              ),
            ),
        count: (values) => GetIt.instance
            .get<CurrencyCategoryRepository>()
            .countCurrencyCategories(
              filter: CurrencyCategoryFilter(
                id: values.integer(0),
                name: values.text(1),
              ),
            ),
      );

  late final _gemProperty = FoxyEntityPickerDelegate<BriefGemPropertyEntity>(
    title: FoxyMetadataMenuMessages.gemPropertyTitle,
    errorLabel: FoxyMetadataItemMessages.pickerGemPropertiesSearchFailed,
    filters: const [
      FoxyEntityPickerFilter.integer(FoxyMessage.literal('ID')),
      FoxyEntityPickerFilter(FoxyMetadataItemMessages.pickerEnchantmentName),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: FoxyMessage.literal('ID'),
        width: 120,
        text: (BriefGemPropertyEntity row) => row.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataItemMessages.pickerEnchanting,
        text: (BriefGemPropertyEntity row) => row.displayEnchantName.isNotEmpty
            ? row.displayEnchantName
            : row.enchantId.toString(),
      ),
    ],
    idOf: (BriefGemPropertyEntity row) => row.id,
    fetch: (page, values) =>
        GetIt.instance.get<GemPropertyRepository>().getBriefGemProperties(
          page: page,
          filter: GemPropertyFilter(
            id: values.integer(0),
            enchantName: values.text(1),
          ),
        ),
    count: (values) =>
        GetIt.instance.get<GemPropertyRepository>().countGemProperties(
          filter: GemPropertyFilter(
            id: values.integer(0),
            enchantName: values.text(1),
          ),
        ),
  );

  late final _glyphProperty =
      FoxyEntityPickerDelegate<BriefGlyphPropertyEntity>(
        title: FoxyMetadataMenuMessages.glyphPropertyTitle,
        errorLabel: FoxyMetadataItemMessages.pickerGlyphPropertiesSearchFailed,
        filters: const [
          FoxyEntityPickerFilter.integer(
            FoxyMetadataItemMessages.pickerGlyphId,
          ),
          FoxyEntityPickerFilter(FoxyMetadataItemMessages.pickerMagicName),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyMetadataCreatureMessages.pickerId,
            width: 120,
            text: (BriefGlyphPropertyEntity t) => t.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataMenuMessages.spellTitle,
            cell: (BriefGlyphPropertyEntity t) => FoxyIconText(
              iconPath: t.textureFilename,
              name: t.displaySpellName,
            ),
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataCreatureMessages.pickerType,
            width: 120,
            cell: (BriefGlyphPropertyEntity t) => Builder(
              builder: (context) {
                final label = GlyphPropertyConstants
                    .glyphPropertySlotTypeOptions[t.glyphSlotFlags];
                return Text(
                  context.t.resolveOr(label, t.glyphSlotFlags.toString()),
                );
              },
            ),
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataItemMessages.pickerIconId,
            text: (BriefGlyphPropertyEntity t) => t.spellIconId.toString(),
          ),
        ],
        idOf: (BriefGlyphPropertyEntity t) => t.id,
        fetch: (page, v) => GetIt.instance
            .get<GlyphPropertyRepository>()
            .getBriefGlyphProperties(
              page: page,
              filter: GlyphPropertyFilter(
                id: v.integer(0),
                spellName: v.text(1),
              ),
            ),
        count: (v) =>
            GetIt.instance.get<GlyphPropertyRepository>().countGlyphProperties(
              filter: GlyphPropertyFilter(
                id: v.integer(0),
                spellName: v.text(1),
              ),
            ),
      );

  late final _handEquippableDbcItem =
      FoxyEntityPickerDelegate<BriefDbcItemEntity>(
        title: FoxyMetadataItemMessages.pickerEquippableItem,
        errorLabel: FoxyMetadataItemMessages.pickerEquippableItemsSearchFailed,
        filters: const [
          FoxyEntityPickerFilter.integer(FoxyMetadataItemMessages.pickerItemId),
          FoxyEntityPickerFilter(FoxyMetadataItemMessages.pickerItemName),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyMetadataItemMessages.pickerItemId,
            width: 120,
            text: (BriefDbcItemEntity t) => t.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataItemMessages.pickerItemName,
            text: (BriefDbcItemEntity t) =>
                t.displayItemName.isEmpty ? '-' : t.displayItemName,
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataItemMessages.pickerClassSubclass,
            width: 120,
            text: (BriefDbcItemEntity t) => '${t.classId} / ${t.subclassId}',
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataItemMessages.dbcItemInventoryType,
            width: 120,
            text: (BriefDbcItemEntity t) => t.inventoryType.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataItemMessages.pickerShowId,
            width: 120,
            text: (BriefDbcItemEntity t) => t.displayInfoId.toString(),
          ),
        ],
        idOf: (BriefDbcItemEntity t) => t.id,
        fetch: (page, v) =>
            GetIt.instance.get<DbcItemRepository>().getBriefDbcItems(
              page: page,
              filter: DbcItemFilter(
                id: v.integer(0),
                name: v.text(1),
                handEquippableOnly: true,
              ),
            ),
        count: (v) => GetIt.instance.get<DbcItemRepository>().countDbcItems(
          filter: DbcItemFilter(
            id: v.integer(0),
            name: v.text(1),
            handEquippableOnly: true,
          ),
        ),
      );

  late final _itemDisplayInfo =
      FoxyEntityPickerDelegate<BriefItemDisplayInfoEntity>(
        title: FoxyMetadataItemMessages.pickerItemDisplayInfo,
        errorLabel: FoxyMetadataItemMessages.pickerDisplayInfoSearchFailed,
        filters: const [
          FoxyEntityPickerFilter.integer(
            FoxyMetadataItemMessages.pickerShowInfoid,
          ),
          FoxyEntityPickerFilter(FoxyMetadataCreatureMessages.pickerModelName),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyMetadataCreatureMessages.pickerId,
            width: 120,
            text: (BriefItemDisplayInfoEntity t) => t.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataCreatureMessages.pickerModelName,
            text: (BriefItemDisplayInfoEntity t) => t.modelName0,
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataDialogueMessages.gossipMenuOptionOptionIcon,
            cell: (BriefItemDisplayInfoEntity t) {
              final icon = t.inventoryIcon0.trim();
              if (icon.isEmpty) return const SizedBox.shrink();
              return FoxyIconText(iconPath: icon, name: icon);
            },
          ),
        ],
        idOf: (BriefItemDisplayInfoEntity t) => t.id,
        fetch: (page, v) => GetIt.instance
            .get<ItemDisplayInfoRepository>()
            .getBriefItemDisplayInfos(
              filter: ItemDisplayInfoFilter(id: v.integer(0), name: v.text(1)),
              page: page,
            ),
        count: (v) => GetIt.instance
            .get<ItemDisplayInfoRepository>()
            .countItemDisplayInfos(
              filter: ItemDisplayInfoFilter(id: v.integer(0), name: v.text(1)),
            ),
      );

  late final _itemExtendedCost =
      FoxyEntityPickerDelegate<BriefItemExtendedCostEntity>(
        title: FoxyMetadataMenuMessages.itemExtendedCostTitle,
        errorLabel: FoxyMetadataItemMessages.pickerExtendedCostsSearchFailed,
        filters: const [
          FoxyEntityPickerFilter.integer(FoxyMetadataCreatureMessages.pickerId),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyMetadataCreatureMessages.pickerId,
            width: 120,
            text: (BriefItemExtendedCostEntity t) => t.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataItemMessages.pickerHonours,
            width: 120,
            text: (BriefItemExtendedCostEntity t) => t.honorPoints.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataItemMessages.pickerArenaPoints,
            width: 120,
            text: (BriefItemExtendedCostEntity t) => t.arenaPoints.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataItemMessages.itemExtendedCostArenaBracket,
            cell: (BriefItemExtendedCostEntity t) => Builder(
              builder: (context) => Text(
                context.t.resolveOr(
                  ItemExtendedCostConstants.arenaSlotOptions[t.arenaBracket],
                  t.arenaBracket.toString(),
                ),
              ),
            ),
          ),
        ],
        idOf: (BriefItemExtendedCostEntity t) => t.id,
        fetch: (page, v) => GetIt.instance
            .get<ItemExtendedCostRepository>()
            .getBriefItemExtendedCosts(
              filter: ItemExtendedCostFilter(id: v.integer(0)),
              page: page,
            ),
        count: (v) => GetIt.instance
            .get<ItemExtendedCostRepository>()
            .countItemExtendedCosts(
              filter: ItemExtendedCostFilter(id: v.integer(0)),
            ),
      );

  late final _itemLimitCategory =
      FoxyEntityPickerDelegate<BriefItemLimitCategoryEntity>(
        title: FoxyMetadataItemMessages.itemTemplateItemLimitCategory,
        errorLabel:
            FoxyMetadataItemMessages.pickerItemLimitCategoriesSearchFailed,
        filters: const [
          FoxyEntityPickerFilter.integer(FoxyMessage.literal('ID')),
          FoxyEntityPickerFilter(FoxyMetadataCreatureMessages.pickerName),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyMessage.literal('ID'),
            width: 120,
            text: (BriefItemLimitCategoryEntity row) => row.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataCreatureMessages.pickerName,
            text: (BriefItemLimitCategoryEntity row) => row.name,
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataItemMessages.pickerCount,
            width: 120,
            text: (BriefItemLimitCategoryEntity row) => row.quantity.toString(),
          ),
        ],
        idOf: (BriefItemLimitCategoryEntity row) => row.id,
        fetch: (page, values) => GetIt.instance
            .get<ItemLimitCategoryRepository>()
            .getBriefItemLimitCategories(
              page: page,
              filter: ItemLimitCategoryFilter(
                id: values.integer(0),
                name: values.text(1),
              ),
            ),
        count: (values) => GetIt.instance
            .get<ItemLimitCategoryRepository>()
            .countItemLimitCategories(
              filter: ItemLimitCategoryFilter(
                id: values.integer(0),
                name: values.text(1),
              ),
            ),
      );

  late final _itemPurchaseGroup =
      FoxyEntityPickerDelegate<BriefItemPurchaseGroupEntity>(
        title: FoxyMetadataItemMessages.itemExtendedCostItemPurchaseGroup,
        errorLabel:
            FoxyMetadataItemMessages.pickerItemPurchaseGroupsSearchFailed,
        filters: const [
          FoxyEntityPickerFilter.integer(FoxyMetadataCreatureMessages.pickerId),
          FoxyEntityPickerFilter(FoxyMetadataCreatureMessages.pickerName),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyMetadataCreatureMessages.pickerId,
            width: 120,
            text: (BriefItemPurchaseGroupEntity group) => group.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataCreatureMessages.pickerName,
            text: (BriefItemPurchaseGroupEntity group) => group.nameLangZhCN,
          ),
        ],
        idOf: (BriefItemPurchaseGroupEntity group) => group.id,
        fetch: (page, values) => GetIt.instance
            .get<ItemPurchaseGroupRepository>()
            .getBriefItemPurchaseGroups(
              page: page,
              filter: ItemPurchaseGroupFilter(
                id: values.integer(0),
                name: values.text(1),
              ),
            ),
        count: (values) => GetIt.instance
            .get<ItemPurchaseGroupRepository>()
            .countItemPurchaseGroups(
              filter: ItemPurchaseGroupFilter(
                id: values.integer(0),
                name: values.text(1),
              ),
            ),
      );

  late final _itemRandomProperties =
      FoxyEntityPickerDelegate<BriefItemRandomPropertiesEntity>(
        title: FoxyMetadataMenuMessages.itemRandomPropertiesTitle,
        errorLabel: FoxyMetadataItemMessages.pickerRandomPropertiesSearchFailed,
        filters: const [
          FoxyEntityPickerFilter.integer(
            FoxyMetadataItemMessages.pickerPropertiesId,
          ),
          FoxyEntityPickerFilter(FoxyMetadataItemMessages.pickerPropertiesName),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyMetadataCreatureMessages.pickerId,
            width: 120,
            text: (BriefItemRandomPropertiesEntity t) => t.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataCreatureMessages.pickerName,
            text: (BriefItemRandomPropertiesEntity t) =>
                t.nameLangZhCN.isNotEmpty ? t.nameLangZhCN : t.name,
          ),
        ],
        idOf: (BriefItemRandomPropertiesEntity t) => t.id,
        fetch: (page, v) => GetIt.instance
            .get<ItemRandomPropertiesRepository>()
            .getBriefItemRandomProperties(
              filter: ItemRandomPropertiesFilter(
                id: v.integer(0),
                name: v.text(1),
              ),
              page: page,
            ),
        count: (v) => GetIt.instance
            .get<ItemRandomPropertiesRepository>()
            .countItemRandomProperties(
              filter: ItemRandomPropertiesFilter(
                id: v.integer(0),
                name: v.text(1),
              ),
            ),
      );

  late final _itemRandomSuffix =
      FoxyEntityPickerDelegate<BriefItemRandomSuffixEntity>(
        title: FoxyMetadataMenuMessages.itemRandomSuffixTitle,
        errorLabel: FoxyMetadataItemMessages.pickerRandomSuffixesSearchFailed,
        filters: const [
          FoxyEntityPickerFilter.integer(
            FoxyMetadataItemMessages.pickerSuffixId,
          ),
          FoxyEntityPickerFilter(FoxyMetadataItemMessages.pickerSuffixName),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyMetadataCreatureMessages.pickerId,
            width: 120,
            text: (BriefItemRandomSuffixEntity t) => t.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataCreatureMessages.pickerName,
            text: (BriefItemRandomSuffixEntity t) =>
                t.nameLangZhCN.isNotEmpty ? t.nameLangZhCN : t.internalName,
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataItemMessages.pickerInternalName,
            text: (BriefItemRandomSuffixEntity t) => t.internalName,
          ),
        ],
        idOf: (BriefItemRandomSuffixEntity t) => t.id,
        fetch: (page, v) => GetIt.instance
            .get<ItemRandomSuffixRepository>()
            .getBriefItemRandomSuffixes(
              filter: ItemRandomSuffixFilter(id: v.integer(0), name: v.text(1)),
              page: page,
            ),
        count: (v) => GetIt.instance
            .get<ItemRandomSuffixRepository>()
            .countItemRandomSuffixes(
              filter: ItemRandomSuffixFilter(id: v.integer(0), name: v.text(1)),
            ),
      );

  late final _itemSet = FoxyEntityPickerDelegate<BriefItemSetEntity>(
    title: FoxyMetadataItemMessages.pickerItemSet,
    errorLabel: FoxyMetadataItemMessages.pickerItemSetsSearchFailed,
    filters: const [
      FoxyEntityPickerFilter.integer(FoxyMetadataItemMessages.pickerItemSetId),
      FoxyEntityPickerFilter(FoxyMetadataCreatureMessages.pickerName),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: FoxyMessage.literal('ID'),
        width: 120,
        text: (BriefItemSetEntity row) => row.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataCreatureMessages.pickerName,
        text: (BriefItemSetEntity row) => row.nameLangZhCN,
      ),
    ],
    idOf: (BriefItemSetEntity row) => row.id,
    fetch: (page, values) =>
        GetIt.instance.get<ItemSetRepository>().getBriefItemSets(
          page: page,
          filter: ItemSetFilter(id: values.integer(0), name: values.text(1)),
        ),
    count: (values) => GetIt.instance.get<ItemSetRepository>().countItemSets(
      filter: ItemSetFilter(id: values.integer(0), name: values.text(1)),
    ),
  );

  late final _itemTemplate = FoxyEntityPickerDelegate<BriefItemTemplateEntity>(
    title: FoxyMetadataCreatureMessages.creatureQuestItemItemId,
    errorLabel: FoxyMetadataItemMessages.pickerSearchFailed,
    filters: const [
      FoxyEntityPickerFilter.integer(FoxyMetadataCreatureMessages.pickerId),
      FoxyEntityPickerFilter(FoxyMetadataCreatureMessages.pickerName),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: FoxyMetadataCreatureMessages.pickerId,
        width: 120,
        text: (BriefItemTemplateEntity t) => t.entry.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataCreatureMessages.pickerName,
        cell: (BriefItemTemplateEntity t) => Builder(
          builder: (context) => FoxyIconText(
            iconPath: t.inventoryIcon,
            name: t.displayName,
            nameColor: FoxyTheme.itemQualityColorOf(context, t.quality),
          ),
        ),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataItemMessages.pickerItemLevel,
        width: 120,
        text: (BriefItemTemplateEntity t) => t.itemLevel.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataItemMessages.pickerReqLevel,
        width: 120,
        text: (BriefItemTemplateEntity t) => t.requiredLevel.toString(),
      ),
    ],
    idOf: (BriefItemTemplateEntity t) => t.entry,
    fetch: (page, v) =>
        GetIt.instance.get<ItemTemplateRepository>().getBriefItemTemplates(
          filter: ItemTemplateFilter(entry: v.integer(0), name: v.text(1)),
          page: page,
        ),
    count: (v) =>
        GetIt.instance.get<ItemTemplateRepository>().countItemTemplates(
          filter: ItemTemplateFilter(entry: v.integer(0), name: v.text(1)),
        ),
  );

  late final _itemVisuals = FoxyEntityPickerDelegate<BriefItemVisualsEntity>(
    title: FoxyMetadataItemMessages.pickerObjectVisualization,
    errorLabel: FoxyMetadataItemMessages.pickerItemVisualsSearchFailed,
    filters: const [FoxyEntityPickerFilter.integer(FoxyMessage.literal('ID'))],
    columns: [
      FoxyEntityPickerColumn(
        header: FoxyMessage.literal('ID'),
        width: 120,
        text: (BriefItemVisualsEntity row) => row.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataItemMessages.pickerSlot0,
        text: (BriefItemVisualsEntity row) => row.slot0.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataItemMessages.pickerSlot1,
        text: (BriefItemVisualsEntity row) => row.slot1.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataItemMessages.pickerSlot2,
        text: (BriefItemVisualsEntity row) => row.slot2.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataItemMessages.pickerSlot3,
        text: (BriefItemVisualsEntity row) => row.slot3.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataItemMessages.pickerSlot4,
        text: (BriefItemVisualsEntity row) => row.slot4.toString(),
      ),
    ],
    idOf: (BriefItemVisualsEntity row) => row.id,
    fetch: (page, values) =>
        GetIt.instance.get<ItemVisualsRepository>().getBriefItemVisuals(
          page: page,
          filter: ItemVisualsFilter(id: values.integer(0)),
        ),
    count: (values) => GetIt.instance
        .get<ItemVisualsRepository>()
        .countItemVisuals(filter: ItemVisualsFilter(id: values.integer(0))),
  );

  late final _randomPropertyGroup = _itemEnchantmentGroupDelegate(
    title: FoxyMetadataItemMessages.pickerRandomPropertiesGroup,
    kind: ItemEnchantmentKind.randomProperty,
  );

  late final _randomSuffixGroup = _itemEnchantmentGroupDelegate(
    title: FoxyMetadataItemMessages.pickerRandomSuffixGroup,
    kind: ItemEnchantmentKind.randomSuffix,
  );

  late final _scalingStatDistribution =
      FoxyEntityPickerDelegate<BriefScalingStatDistributionEntity>(
        title: FoxyMetadataMenuMessages.scalingStatDistributionTitle,
        errorLabel: FoxyMetadataItemMessages.pickerStatScalingSearchFailed,
        filters: const [
          FoxyEntityPickerFilter.integer(FoxyMetadataCreatureMessages.pickerId),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyMetadataCreatureMessages.pickerId,
            width: 120,
            text: (BriefScalingStatDistributionEntity t) => t.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataItemMessages.pickerPropertiesDistribution,
            cell: (BriefScalingStatDistributionEntity t) => Builder(
              builder: (context) => Text(
                t.displayStatsFor(context.t),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ],
        idOf: (BriefScalingStatDistributionEntity t) => t.id,
        fetch: (page, v) => GetIt.instance
            .get<ScalingStatDistributionRepository>()
            .getBriefScalingStatDistributions(
              filter: ScalingStatDistributionFilter(id: v.integer(0)),
              page: page,
            ),
        count: (v) => GetIt.instance
            .get<ScalingStatDistributionRepository>()
            .countScalingStatDistributions(
              filter: ScalingStatDistributionFilter(id: v.integer(0)),
            ),
      );

  late final _totemCategory =
      FoxyEntityPickerDelegate<BriefTotemCategoryEntity>(
        title: FoxyMetadataItemMessages.itemTemplateTotemCategory,
        errorLabel: FoxyMetadataItemMessages.pickerTotemCategoriesSearchFailed,
        filters: const [
          FoxyEntityPickerFilter.integer(FoxyMessage.literal('ID')),
          FoxyEntityPickerFilter(FoxyMetadataCreatureMessages.pickerName),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyMessage.literal('ID'),
            width: 120,
            text: (BriefTotemCategoryEntity row) => row.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataCreatureMessages.pickerName,
            text: (BriefTotemCategoryEntity row) => row.name,
          ),
        ],
        idOf: (BriefTotemCategoryEntity row) => row.id,
        fetch: (page, values) => GetIt.instance
            .get<TotemCategoryRepository>()
            .getBriefTotemCategories(
              page: page,
              filter: TotemCategoryFilter(
                id: values.integer(0),
                name: values.text(1),
              ),
            ),
        count: (values) =>
            GetIt.instance.get<TotemCategoryRepository>().countTotemCategories(
              filter: TotemCategoryFilter(
                id: values.integer(0),
                name: values.text(1),
              ),
            ),
      );

  ItemEntityPickerDelegates._();

  static FoxyEntityPickerDelegate<BriefItemEnchantmentTemplateEntity>
  _itemEnchantmentGroupDelegate({
    required FoxyMessage title,
    required ItemEnchantmentKind kind,
  }) => FoxyEntityPickerDelegate<BriefItemEnchantmentTemplateEntity>(
    title: title,
    errorLabel: switch (kind) {
      ItemEnchantmentKind.randomProperty =>
        FoxyMetadataItemMessages.pickerSearchPropertyGroupFailed,
      ItemEnchantmentKind.randomSuffix =>
        FoxyMetadataItemMessages.pickerSearchSuffixGroupFailed,
    },
    filters: const [
      FoxyEntityPickerFilter.integer(FoxyMetadataItemMessages.pickerGroupId),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: FoxyMetadataItemMessages.pickerGroupId,
        width: 160,
        text: (BriefItemEnchantmentTemplateEntity row) => row.entry.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataItemMessages.pickerActiveEnchantments,
        text: (BriefItemEnchantmentTemplateEntity row) =>
            row.itemCount.toString(),
      ),
    ],
    idOf: (BriefItemEnchantmentTemplateEntity row) => row.entry,
    fetch: (page, values) => GetIt.instance
        .get<ItemEnchantmentTemplateRepository>()
        .getBriefItemEnchantmentGroups(
          kind: kind,
          page: page,
          filter: ItemEnchantmentTemplateFilter(entry: values.integer(0)),
        ),
    count: (values) => GetIt.instance
        .get<ItemEnchantmentTemplateRepository>()
        .countItemEnchantmentGroups(
          kind: kind,
          filter: ItemEnchantmentTemplateFilter(entry: values.integer(0)),
        ),
  );
}
