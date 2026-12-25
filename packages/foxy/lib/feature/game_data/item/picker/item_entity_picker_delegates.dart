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
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_game/definition.dart';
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
        title: '货币分类',
        errorLabel: '搜索货币分类失败',
        filters: const [
          FoxyEntityPickerFilter.integer('分类 ID'),
          FoxyEntityPickerFilter('分类名称'),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: '编号',
            width: 120,
            text: (BriefCurrencyCategoryEntity row) => row.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: '名称',
            text: (BriefCurrencyCategoryEntity row) => row.nameLangZhCN,
          ),
          FoxyEntityPickerColumn(
            header: '标志',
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
    title: '宝石属性',
    errorLabel: '搜索宝石属性失败',
    filters: const [
      FoxyEntityPickerFilter.integer('ID'),
      FoxyEntityPickerFilter('附魔名称'),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: 'ID',
        width: 120,
        text: (BriefGemPropertyEntity row) => row.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '附魔',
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
        title: '雕文属性',
        errorLabel: '搜索雕文属性失败',
        filters: const [
          FoxyEntityPickerFilter.integer('雕文 ID'),
          FoxyEntityPickerFilter('法术名称'),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: '编号',
            width: 120,
            text: (BriefGlyphPropertyEntity t) => t.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: '法术',
            cell: (BriefGlyphPropertyEntity t) => FoxyIconText(
              iconPath: t.textureFilename,
              name: t.displaySpellName,
            ),
          ),
          FoxyEntityPickerColumn(
            header: '类型',
            width: 120,
            text: (BriefGlyphPropertyEntity t) {
              final label = GlyphPropertyConstants
                  .glyphPropertySlotTypeOptions[t.glyphSlotFlags];
              return label ?? t.glyphSlotFlags.toString();
            },
          ),
          FoxyEntityPickerColumn(
            header: '图标 ID',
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
        title: '可持握物品',
        errorLabel: '搜索可持握物品失败',
        filters: const [
          FoxyEntityPickerFilter.integer('物品 ID'),
          FoxyEntityPickerFilter('物品名称'),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: '物品 ID',
            width: 120,
            text: (BriefDbcItemEntity t) => t.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: '物品名称',
            text: (BriefDbcItemEntity t) =>
                t.displayItemName.isEmpty ? '-' : t.displayItemName,
          ),
          FoxyEntityPickerColumn(
            header: '类 / 子类',
            width: 120,
            text: (BriefDbcItemEntity t) => '${t.classId} / ${t.subclassId}',
          ),
          FoxyEntityPickerColumn(
            header: '装备位置',
            width: 120,
            text: (BriefDbcItemEntity t) => t.inventoryType.toString(),
          ),
          FoxyEntityPickerColumn(
            header: '显示 ID',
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
        title: '物品显示信息',
        errorLabel: '搜索显示信息失败',
        filters: const [
          FoxyEntityPickerFilter.integer('显示信息ID'),
          FoxyEntityPickerFilter('模型名称'),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: '编号',
            width: 120,
            text: (BriefItemDisplayInfoEntity t) => t.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: '模型名称',
            text: (BriefItemDisplayInfoEntity t) => t.modelName0,
          ),
          FoxyEntityPickerColumn(
            header: '图标',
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
        title: '扩展购买条件',
        errorLabel: '搜索扩展购买条件失败',
        filters: const [FoxyEntityPickerFilter.integer('编号')],
        columns: [
          FoxyEntityPickerColumn(
            header: '编号',
            width: 120,
            text: (BriefItemExtendedCostEntity t) => t.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: '荣誉点数',
            width: 120,
            text: (BriefItemExtendedCostEntity t) => t.honorPoints.toString(),
          ),
          FoxyEntityPickerColumn(
            header: '竞技场点数',
            width: 120,
            text: (BriefItemExtendedCostEntity t) => t.arenaPoints.toString(),
          ),
          FoxyEntityPickerColumn(
            header: '竞技场赛制',
            text: (BriefItemExtendedCostEntity t) =>
                ItemExtendedCostConstants.arenaSlotOptions[t.arenaBracket] ??
                t.arenaBracket.toString(),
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
        title: '物品限制类别',
        errorLabel: '搜索物品限制类别失败',
        filters: const [
          FoxyEntityPickerFilter.integer('ID'),
          FoxyEntityPickerFilter('名称'),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: 'ID',
            width: 120,
            text: (BriefItemLimitCategoryEntity row) => row.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: '名称',
            text: (BriefItemLimitCategoryEntity row) => row.name,
          ),
          FoxyEntityPickerColumn(
            header: '数量',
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
        title: '物品购买组',
        errorLabel: '搜索物品购买组失败',
        filters: const [
          FoxyEntityPickerFilter.integer('编号'),
          FoxyEntityPickerFilter('名称'),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: '编号',
            width: 120,
            text: (BriefItemPurchaseGroupEntity group) => group.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: '名称',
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
        title: '随机属性',
        errorLabel: '搜索随机属性失败',
        filters: const [
          FoxyEntityPickerFilter.integer('属性ID'),
          FoxyEntityPickerFilter('属性名称'),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: '编号',
            width: 120,
            text: (BriefItemRandomPropertiesEntity t) => t.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: '名称',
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
        title: '随机后缀',
        errorLabel: '搜索随机后缀失败',
        filters: const [
          FoxyEntityPickerFilter.integer('后缀ID'),
          FoxyEntityPickerFilter('后缀名称'),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: '编号',
            width: 120,
            text: (BriefItemRandomSuffixEntity t) => t.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: '名称',
            text: (BriefItemRandomSuffixEntity t) =>
                t.nameLangZhCN.isNotEmpty ? t.nameLangZhCN : t.internalName,
          ),
          FoxyEntityPickerColumn(
            header: '内部名称',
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
    title: '物品套装',
    errorLabel: '搜索物品套装失败',
    filters: const [
      FoxyEntityPickerFilter.integer('套装 ID'),
      FoxyEntityPickerFilter('名称'),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: 'ID',
        width: 120,
        text: (BriefItemSetEntity row) => row.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '名称',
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
    title: '物品',
    errorLabel: '搜索失败',
    filters: const [
      FoxyEntityPickerFilter.integer('编号'),
      FoxyEntityPickerFilter('名称'),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: '编号',
        width: 120,
        text: (BriefItemTemplateEntity t) => t.entry.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '名称',
        cell: (BriefItemTemplateEntity t) => Builder(
          builder: (context) => FoxyIconText(
            iconPath: t.inventoryIcon,
            name: t.displayName,
            nameColor: FoxyTheme.itemQualityColorOf(context, t.quality),
          ),
        ),
      ),
      FoxyEntityPickerColumn(
        header: '物品等级',
        width: 120,
        text: (BriefItemTemplateEntity t) => t.itemLevel.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '需求等级',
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
    title: '物品视觉',
    errorLabel: '搜索物品视觉失败',
    filters: const [FoxyEntityPickerFilter.integer('ID')],
    columns: [
      FoxyEntityPickerColumn(
        header: 'ID',
        width: 120,
        text: (BriefItemVisualsEntity row) => row.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '槽位 0',
        text: (BriefItemVisualsEntity row) => row.slot0.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '槽位 1',
        text: (BriefItemVisualsEntity row) => row.slot1.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '槽位 2',
        text: (BriefItemVisualsEntity row) => row.slot2.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '槽位 3',
        text: (BriefItemVisualsEntity row) => row.slot3.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '槽位 4',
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
    title: '随机属性组',
    kind: ItemEnchantmentKind.randomProperty,
  );

  late final _randomSuffixGroup = _itemEnchantmentGroupDelegate(
    title: '随机后缀组',
    kind: ItemEnchantmentKind.randomSuffix,
  );

  late final _scalingStatDistribution =
      FoxyEntityPickerDelegate<BriefScalingStatDistributionEntity>(
        title: '装备属性分配',
        errorLabel: '搜索缩放分布失败',
        filters: const [FoxyEntityPickerFilter.integer('编号')],
        columns: [
          FoxyEntityPickerColumn(
            header: '编号',
            width: 120,
            text: (BriefScalingStatDistributionEntity t) => t.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: '属性分布',
            text: (BriefScalingStatDistributionEntity t) => t.displayStats,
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
        title: '图腾类别',
        errorLabel: '搜索图腾类别失败',
        filters: const [
          FoxyEntityPickerFilter.integer('ID'),
          FoxyEntityPickerFilter('名称'),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: 'ID',
            width: 120,
            text: (BriefTotemCategoryEntity row) => row.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: '名称',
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
    required String title,
    required ItemEnchantmentKind kind,
  }) => FoxyEntityPickerDelegate<BriefItemEnchantmentTemplateEntity>(
    title: title,
    errorLabel: '搜索$title失败',
    filters: const [FoxyEntityPickerFilter.integer('组 ID')],
    columns: [
      FoxyEntityPickerColumn(
        header: '组 ID',
        width: 160,
        text: (BriefItemEnchantmentTemplateEntity row) => row.entry.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '有效附魔数',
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
