import 'package:foxy/feature/game_data/item/semantics/item_field_semantics.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'item_template_entity.g.dart';

@FoxyBriefEntity()
@FoxyBriefField.text('localeName')
@FoxyBriefField.integer('classId')
@FoxyBriefField.text('inventoryIcon')
@FoxyFullEntity()
class ItemTemplateEntity with _ItemTemplateEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('entry', key: true)
  final int entry;

  @FoxyBriefField()
  @FoxyFullField('name')
  final String name;

  @FoxyFullField('description')
  final String description;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.itemTemplateQuality,
    values: ItemEnums.itemQualityOptions,
  )
  @FoxyFullField('Quality')
  final int quality;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.dbcItemClassId,
    values: ItemEnums.itemClassOptions,
  )
  @FoxyFullField('class')
  final int className;

  @FoxyBriefField()
  @FoxyFieldMeaning.conditional(
    FoxyMetadataMessages.dbcItemSubclassId,
    dependsOn: ['className'],
    branches: ItemFieldSemantics.subclass,
  )
  @FoxyFullField('subclass')
  final int subclass;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.itemTemplateSoundOverrideSubclass,
    specialValues: {
      -1: FoxyMetadataMessages.itemTemplateSoundOverrideSubclassSpecialValues,
    },
    description:
        FoxyMetadataMessages.itemTemplateSoundOverrideSubclassDescription,
  )
  @FoxyFullField('SoundOverrideSubclass')
  final int soundOverrideSubclass;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.dbcItemMaterial,
    values: ItemEnums.itemMaterialOptions,
  )
  @FoxyFullField('Material')
  final int material;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.menuItemDisplayInfoTitle,
    table: 'foxy.dbc_item_display_info',
    column: 'ID',
  )
  @FoxyFullField('displayid')
  final int displayId;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.itemTemplateInventoryType,
    values: ItemEnums.itemInventoryTypeOptions,
  )
  @FoxyFullField('InventoryType')
  final int inventoryType;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.dbcItemSheatheType,
    values: ItemEnums.itemSheathOptions,
  )
  @FoxyFullField('sheath')
  final int sheath;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.itemTemplateBonding,
    values: ItemEnums.itemBondingOptions,
  )
  @FoxyFullField('bonding')
  final int bonding;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.menuItemSetTitle,
    table: 'foxy.dbc_item_set',
    column: 'ID',
  )
  @FoxyFullField('itemset')
  final int itemset;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.menuItemRandomPropertiesTitle,
    table: 'item_enchantment_template',
    column: 'entry',
  )
  @FoxyFullField('RandomProperty')
  final int randomProperty;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.menuItemRandomSuffixTitle,
    table: 'item_enchantment_template',
    column: 'entry',
  )
  @FoxyFullField('RandomSuffix')
  final int randomSuffix;

  @FoxyFullField('MaxDurability')
  final int maxDurability;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.itemTemplateBuyPrice,
    description: FoxyMetadataMessages.itemTemplateBuyPriceDescription,
  )
  @FoxyFullField('BuyPrice')
  final int buyPrice;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.itemTemplateSellPrice,
    specialValues: {0: FoxyMetadataMessages.itemTemplateSellPriceSpecialValues},
    description: FoxyMetadataMessages.itemTemplateSellPriceDescription,
  )
  @FoxyFullField('SellPrice')
  final int sellPrice;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.itemTemplateBuyCount,
    description: FoxyMetadataMessages.itemTemplateBuyCountDescription,
  )
  @FoxyFullField('BuyCount')
  final int buyCount;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.itemTemplateMaxcount,
    specialValues: {0: FoxyMetadataMessages.itemTemplateMaxcountSpecialValues},
    description: FoxyMetadataMessages.itemTemplateMaxcountDescription,
  )
  @FoxyFullField('maxcount')
  final int maxcount;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.itemTemplateStackable,
    description: FoxyMetadataMessages.itemTemplateStackableDescription,
  )
  @FoxyFullField('stackable')
  final int stackable;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.itemTemplateTotemCategory,
    table: 'foxy.dbc_totem_category',
    column: 'ID',
  )
  @FoxyFullField('TotemCategory')
  final int totemCategory;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.itemTemplateFoodType,
    values: ItemEnums.itemFoodTypeOptions,
  )
  @FoxyFullField('FoodType')
  final int foodType;

  @FoxyFieldMeaning.flags(
    FoxyMetadataMessages.itemTemplateBagFamily,
    flags: ItemFlags.itemBagFamilyOptions,
  )
  @FoxyFullField('BagFamily')
  final int bagFamily;

  @FoxyFullField('ContainerSlots')
  final int containerSlots;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.itemTemplateItemLimitCategory,
    table: 'foxy.dbc_item_limit_category',
    column: 'ID',
  )
  @FoxyFullField('ItemLimitCategory')
  final int itemLimitCategory;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.itemTemplateStartquest,
    table: 'quest_template',
    column: 'ID',
  )
  @FoxyFullField('startquest')
  final int startquest;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.itemTemplateDuration,
    specialValues: {0: FoxyMetadataMessages.itemTemplateDurationSpecialValues},
    description: FoxyMetadataMessages.itemTemplateDurationDescription,
  )
  @FoxyFullField('duration')
  final int duration;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.itemTemplateDisenchantId,
    table: 'disenchant_loot_template',
    column: 'Entry',
    description: FoxyMetadataMessages.itemTemplateDisenchantIdDescription,
  )
  @FoxyFullField('DisenchantID')
  final int disenchantId;

  @FoxyFullField('minMoneyLoot')
  final int minMoneyLoot;

  @FoxyFullField('maxMoneyLoot')
  final int maxMoneyLoot;

  @FoxyFieldMeaning.flags(
    FoxyMetadataMessages.itemTemplateFlags,
    flags: ItemFlags.itemFlagOptions,
  )
  @FoxyFullField('Flags')
  final int flags;

  @FoxyFieldMeaning.flags(
    FoxyMetadataMessages.creatureTemplateFlagsExtra,
    flags: ItemFlags.itemFlagsExtraOptions,
  )
  @FoxyFullField('FlagsExtra')
  final int flagsExtra;

  @FoxyFieldMeaning.flags(
    FoxyMetadataMessages.itemTemplateFlagsCustom,
    flags: ItemFlags.itemFlagsCustomOptions,
  )
  @FoxyFullField('flagsCustom')
  final int flagsCustom;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.itemTemplateDelay,
    description: FoxyMetadataMessages.itemTemplateDelayDescription,
  )
  @FoxyFullField('delay')
  final int delay;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.itemTemplateRangedModRange,
    description: FoxyMetadataMessages.itemTemplateRangedModRangeDescription,
  )
  @FoxyFullField('RangedModRange')
  final double rangedModRange;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.itemTemplateArmorDamageModifier,
    description:
        FoxyMetadataMessages.itemTemplateArmorDamageModifierDescription,
  )
  @FoxyFullField('ArmorDamageModifier')
  final double armorDamageModifier;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.itemTemplateDmgType1,
    values: CreatureEnums.damageSchoolOptions,
  )
  @FoxyFullField('dmg_type1')
  final int dmgType1;

  @FoxyFullField('dmg_min1')
  final double dmgMin1;

  @FoxyFullField('dmg_max1')
  final double dmgMax1;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.itemTemplateDmgType2,
    values: CreatureEnums.damageSchoolOptions,
  )
  @FoxyFullField('dmg_type2')
  final int dmgType2;

  @FoxyFullField('dmg_min2')
  final double dmgMin2;

  @FoxyFullField('dmg_max2')
  final double dmgMax2;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.itemTemplateAmmoType,
    values: ItemEnums.itemAmmoTypeOptions,
  )
  @FoxyFullField('ammo_type')
  final int ammoType;

  @FoxyFullField('armor')
  final int armor;

  @FoxyFullField('block')
  final int block;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.menuScalingStatDistributionTitle,
    table: 'foxy.dbc_scaling_stat_distribution',
    column: 'ID',
  )
  @FoxyFullField('ScalingStatDistribution')
  final int scalingStatDistribution;

  @FoxyFieldMeaning.flags(
    FoxyMetadataMessages.itemTemplateScalingStatValue,
    flags: ItemFlags.itemScalingStatValueOptions,
  )
  @FoxyFullField('ScalingStatValue')
  final int scalingStatValue;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.itemTemplateStatType1,
    values: ItemEnums.itemStatTypeOptions,
  )
  @FoxyFullField('stat_type1')
  final int statType1;

  @FoxyFullField('stat_value1')
  final int statValue1;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.itemTemplateStatType2,
    values: ItemEnums.itemStatTypeOptions,
  )
  @FoxyFullField('stat_type2')
  final int statType2;

  @FoxyFullField('stat_value2')
  final int statValue2;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.itemTemplateStatType3,
    values: ItemEnums.itemStatTypeOptions,
  )
  @FoxyFullField('stat_type3')
  final int statType3;

  @FoxyFullField('stat_value3')
  final int statValue3;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.itemTemplateStatType4,
    values: ItemEnums.itemStatTypeOptions,
  )
  @FoxyFullField('stat_type4')
  final int statType4;

  @FoxyFullField('stat_value4')
  final int statValue4;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.itemTemplateStatType5,
    values: ItemEnums.itemStatTypeOptions,
  )
  @FoxyFullField('stat_type5')
  final int statType5;

  @FoxyFullField('stat_value5')
  final int statValue5;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.itemTemplateStatType6,
    values: ItemEnums.itemStatTypeOptions,
  )
  @FoxyFullField('stat_type6')
  final int statType6;

  @FoxyFullField('stat_value6')
  final int statValue6;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.itemTemplateStatType7,
    values: ItemEnums.itemStatTypeOptions,
  )
  @FoxyFullField('stat_type7')
  final int statType7;

  @FoxyFullField('stat_value7')
  final int statValue7;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.itemTemplateStatType8,
    values: ItemEnums.itemStatTypeOptions,
  )
  @FoxyFullField('stat_type8')
  final int statType8;

  @FoxyFullField('stat_value8')
  final int statValue8;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.itemTemplateStatType9,
    values: ItemEnums.itemStatTypeOptions,
  )
  @FoxyFullField('stat_type9')
  final int statType9;

  @FoxyFullField('stat_value9')
  final int statValue9;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.itemTemplateStatType10,
    values: ItemEnums.itemStatTypeOptions,
  )
  @FoxyFullField('stat_type10')
  final int statType10;

  @FoxyFullField('stat_value10')
  final int statValue10;

  @FoxyFullField('holy_res')
  final int holyRes;

  @FoxyFullField('fire_res')
  final int fireRes;

  @FoxyFullField('nature_res')
  final int natureRes;

  @FoxyFullField('shadow_res')
  final int shadowRes;

  @FoxyFullField('frost_res')
  final int frostRes;

  @FoxyFullField('arcane_res')
  final int arcaneRes;

  @FoxyFieldMeaning.conditional(
    FoxyMetadataMessages.itemTemplateSpellId1,
    dependsOn: ['spellId1'],
    branches: ItemFieldSemantics.spell,
  )
  @FoxyFullField('spellid_1')
  final int spellId1;

  @FoxyFieldMeaning.conditional(
    FoxyMetadataMessages.itemTemplateSpellTrigger1,
    dependsOn: ['spellId1'],
    branches: ItemFieldSemantics.trigger,
  )
  @FoxyFullField('spelltrigger_1')
  final int spellTrigger1;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.itemTemplateSpellCharges1,
    specialValues: {
      0: FoxyMetadataMessages.itemTemplateSpellCharges1SpecialValues,
    },
    description: FoxyMetadataMessages.itemTemplateSpellCharges1Description,
  )
  @FoxyFullField('spellcharges_1')
  final int spellCharges1;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.itemTemplateSpellPpmRate1,
    description: FoxyMetadataMessages.itemTemplateSpellPpmRate1Description,
  )
  @FoxyFullField('spellppmRate_1')
  final double spellPpmRate1;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.itemTemplateSpellCooldown1,
    specialValues: {
      -1: FoxyMetadataMessages.itemTemplateSpellCooldown1SpecialValues,
    },
    description: FoxyMetadataMessages.itemTemplateSpellCooldown1Description,
  )
  @FoxyFullField('spellcooldown_1')
  final int spellCooldown1;

  @FoxyFullField('spellcategory_1')
  final int spellCategory1;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.itemTemplateSpellCategoryCooldown1,
    specialValues: {
      -1: FoxyMetadataMessages.itemTemplateSpellCategoryCooldown1SpecialValues,
    },
    description:
        FoxyMetadataMessages.itemTemplateSpellCategoryCooldown1Description,
  )
  @FoxyFullField('spellcategorycooldown_1')
  final int spellCategoryCooldown1;

  @FoxyFieldMeaning.conditional(
    FoxyMetadataMessages.itemTemplateSpellId2,
    dependsOn: ['spellId2'],
    branches: ItemFieldSemantics.spell,
  )
  @FoxyFullField('spellid_2')
  final int spellId2;

  @FoxyFieldMeaning.conditional(
    FoxyMetadataMessages.itemTemplateSpellTrigger2,
    dependsOn: ['spellId1'],
    branches: ItemFieldSemantics.secondTrigger,
  )
  @FoxyFullField('spelltrigger_2')
  final int spellTrigger2;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.itemTemplateSpellCharges2,
    specialValues: {
      0: FoxyMetadataMessages.itemTemplateSpellCharges1SpecialValues,
    },
    description: FoxyMetadataMessages.itemTemplateSpellCharges1Description,
  )
  @FoxyFullField('spellcharges_2')
  final int spellCharges2;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.itemTemplateSpellPpmRate2,
    description: FoxyMetadataMessages.itemTemplateSpellPpmRate1Description,
  )
  @FoxyFullField('spellppmRate_2')
  final double spellPpmRate2;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.itemTemplateSpellCooldown2,
    specialValues: {
      -1: FoxyMetadataMessages.itemTemplateSpellCooldown1SpecialValues,
    },
    description: FoxyMetadataMessages.itemTemplateSpellCooldown1Description,
  )
  @FoxyFullField('spellcooldown_2')
  final int spellCooldown2;

  @FoxyFullField('spellcategory_2')
  final int spellCategory2;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.itemTemplateSpellCategoryCooldown2,
    specialValues: {
      -1: FoxyMetadataMessages.itemTemplateSpellCategoryCooldown1SpecialValues,
    },
    description:
        FoxyMetadataMessages.itemTemplateSpellCategoryCooldown1Description,
  )
  @FoxyFullField('spellcategorycooldown_2')
  final int spellCategoryCooldown2;

  @FoxyFieldMeaning.conditional(
    FoxyMetadataMessages.itemTemplateSpellId3,
    dependsOn: ['spellId1', 'spellId3'],
    branches: ItemFieldSemantics.spell,
  )
  @FoxyFullField('spellid_3')
  final int spellId3;

  @FoxyFieldMeaning.conditional(
    FoxyMetadataMessages.itemTemplateSpellTrigger3,
    dependsOn: ['spellId1'],
    branches: ItemFieldSemantics.trigger,
  )
  @FoxyFullField('spelltrigger_3')
  final int spellTrigger3;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.itemTemplateSpellCharges3,
    specialValues: {
      0: FoxyMetadataMessages.itemTemplateSpellCharges1SpecialValues,
    },
    description: FoxyMetadataMessages.itemTemplateSpellCharges1Description,
  )
  @FoxyFullField('spellcharges_3')
  final int spellCharges3;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.itemTemplateSpellPpmRate3,
    description: FoxyMetadataMessages.itemTemplateSpellPpmRate1Description,
  )
  @FoxyFullField('spellppmRate_3')
  final double spellPpmRate3;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.itemTemplateSpellCooldown3,
    specialValues: {
      -1: FoxyMetadataMessages.itemTemplateSpellCooldown1SpecialValues,
    },
    description: FoxyMetadataMessages.itemTemplateSpellCooldown1Description,
  )
  @FoxyFullField('spellcooldown_3')
  final int spellCooldown3;

  @FoxyFullField('spellcategory_3')
  final int spellCategory3;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.itemTemplateSpellCategoryCooldown3,
    specialValues: {
      -1: FoxyMetadataMessages.itemTemplateSpellCategoryCooldown1SpecialValues,
    },
    description:
        FoxyMetadataMessages.itemTemplateSpellCategoryCooldown1Description,
  )
  @FoxyFullField('spellcategorycooldown_3')
  final int spellCategoryCooldown3;

  @FoxyFieldMeaning.conditional(
    FoxyMetadataMessages.itemTemplateSpellId4,
    dependsOn: ['spellId1', 'spellId4'],
    branches: ItemFieldSemantics.spell,
  )
  @FoxyFullField('spellid_4')
  final int spellId4;

  @FoxyFieldMeaning.conditional(
    FoxyMetadataMessages.itemTemplateSpellTrigger4,
    dependsOn: ['spellId1'],
    branches: ItemFieldSemantics.trigger,
  )
  @FoxyFullField('spelltrigger_4')
  final int spellTrigger4;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.itemTemplateSpellCharges4,
    specialValues: {
      0: FoxyMetadataMessages.itemTemplateSpellCharges1SpecialValues,
    },
    description: FoxyMetadataMessages.itemTemplateSpellCharges1Description,
  )
  @FoxyFullField('spellcharges_4')
  final int spellCharges4;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.itemTemplateSpellPpmRate4,
    description: FoxyMetadataMessages.itemTemplateSpellPpmRate1Description,
  )
  @FoxyFullField('spellppmRate_4')
  final double spellPpmRate4;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.itemTemplateSpellCooldown4,
    specialValues: {
      -1: FoxyMetadataMessages.itemTemplateSpellCooldown1SpecialValues,
    },
    description: FoxyMetadataMessages.itemTemplateSpellCooldown1Description,
  )
  @FoxyFullField('spellcooldown_4')
  final int spellCooldown4;

  @FoxyFullField('spellcategory_4')
  final int spellCategory4;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.itemTemplateSpellCategoryCooldown4,
    specialValues: {
      -1: FoxyMetadataMessages.itemTemplateSpellCategoryCooldown1SpecialValues,
    },
    description:
        FoxyMetadataMessages.itemTemplateSpellCategoryCooldown1Description,
  )
  @FoxyFullField('spellcategorycooldown_4')
  final int spellCategoryCooldown4;

  @FoxyFieldMeaning.conditional(
    FoxyMetadataMessages.itemTemplateSpellId5,
    dependsOn: ['spellId1', 'spellId5'],
    branches: ItemFieldSemantics.spell,
  )
  @FoxyFullField('spellid_5')
  final int spellId5;

  @FoxyFieldMeaning.conditional(
    FoxyMetadataMessages.itemTemplateSpellTrigger5,
    dependsOn: ['spellId1'],
    branches: ItemFieldSemantics.trigger,
  )
  @FoxyFullField('spelltrigger_5')
  final int spellTrigger5;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.itemTemplateSpellCharges5,
    specialValues: {
      0: FoxyMetadataMessages.itemTemplateSpellCharges1SpecialValues,
    },
    description: FoxyMetadataMessages.itemTemplateSpellCharges1Description,
  )
  @FoxyFullField('spellcharges_5')
  final int spellCharges5;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.itemTemplateSpellPpmRate5,
    description: FoxyMetadataMessages.itemTemplateSpellPpmRate1Description,
  )
  @FoxyFullField('spellppmRate_5')
  final double spellPpmRate5;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.itemTemplateSpellCooldown5,
    specialValues: {
      -1: FoxyMetadataMessages.itemTemplateSpellCooldown1SpecialValues,
    },
    description: FoxyMetadataMessages.itemTemplateSpellCooldown1Description,
  )
  @FoxyFullField('spellcooldown_5')
  final int spellCooldown5;

  @FoxyFullField('spellcategory_5')
  final int spellCategory5;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.itemTemplateSpellCategoryCooldown5,
    specialValues: {
      -1: FoxyMetadataMessages.itemTemplateSpellCategoryCooldown1SpecialValues,
    },
    description:
        FoxyMetadataMessages.itemTemplateSpellCategoryCooldown1Description,
  )
  @FoxyFullField('spellcategorycooldown_5')
  final int spellCategoryCooldown5;

  @FoxyFieldMeaning.flags(
    FoxyMetadataMessages.itemTemplateAllowableClass,
    flags: ItemFlags.allowableClassOptions,
  )
  @FoxyFullField('AllowableClass')
  final int allowableClass;

  @FoxyFieldMeaning.flags(
    FoxyMetadataMessages.itemTemplateAllowableRace,
    flags: ItemFlags.allowableRaceOptions,
  )
  @FoxyFullField('AllowableRace')
  final int allowableRace;

  @FoxyBriefField()
  @FoxyFullField('ItemLevel')
  final int itemLevel;

  @FoxyBriefField()
  @FoxyFullField('RequiredLevel')
  final int requiredLevel;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.itemTemplateRequiredSkill,
    table: 'foxy.dbc_skill_line',
    column: 'ID',
  )
  @FoxyFullField('RequiredSkill')
  final int requiredSkill;

  @FoxyFullField('RequiredSkillRank')
  final int requiredSkillRank;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.itemTemplateRequiredSpell,
    table: 'foxy.dbc_spell',
    column: 'ID',
  )
  @FoxyFullField('requiredspell')
  final int requiredSpell;

  @FoxyFullField('requiredhonorrank')
  final int requiredHonorRank;

  @FoxyFullField('RequiredCityRank')
  final int requiredCityRank;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.itemTemplateRequiredReputationFaction,
    table: 'foxy.dbc_faction',
    column: 'ID',
  )
  @FoxyFullField('RequiredReputationFaction')
  final int requiredReputationFaction;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.itemTemplateRequiredReputationRank,
    values: ItemEnums.itemReputationRankOptions,
  )
  @FoxyFullField('RequiredReputationRank')
  final int requiredReputationRank;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.itemTemplateRequiredDisenchantSkill,
    specialValues: {
      -1: FoxyMetadataMessages.itemTemplateRequiredDisenchantSkillSpecialValues,
    },
    description:
        FoxyMetadataMessages.itemTemplateRequiredDisenchantSkillDescription,
  )
  @FoxyFullField('RequiredDisenchantSkill')
  final int requiredDisenchantSkill;

  @FoxyFieldMeaning.conditional(
    FoxyMetadataMessages.itemTemplateMapId,
    dependsOn: ['mapId'],
    branches: ItemFieldSemantics.mapId,
  )
  @FoxyFullField('Map')
  final int mapId;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.itemTemplateArea,
    table: 'foxy.dbc_area_table',
    column: 'ID',
  )
  @FoxyFullField('area')
  final int area;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.itemTemplateHolidayId,
    table: 'foxy.dbc_holidays',
    column: 'ID',
  )
  @FoxyFullField('HolidayId')
  final int holidayId;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.itemTemplateLockid,
    table: 'foxy.dbc_lock',
    column: 'ID',
  )
  @FoxyFullField('lockid')
  final int lockid;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.menuGemPropertyTitle,
    table: 'foxy.dbc_gem_properties',
    column: 'ID',
  )
  @FoxyFullField('GemProperties')
  final int gemProperties;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.itemTemplateSocketBonus,
    table: 'foxy.dbc_spell_item_enchantment',
    column: 'ID',
  )
  @FoxyFullField('socketBonus')
  final int socketBonus;

  @FoxyFieldMeaning.flags(
    FoxyMetadataMessages.itemTemplateSocketColor1,
    flags: ItemFlags.itemSocketColorFlagOptions,
  )
  @FoxyFullField('socketColor_1')
  final int socketColor1;

  @FoxyFullField('socketContent_1')
  final int socketContent1;

  @FoxyFieldMeaning.flags(
    FoxyMetadataMessages.itemTemplateSocketColor2,
    flags: ItemFlags.itemSocketColorFlagOptions,
  )
  @FoxyFullField('socketColor_2')
  final int socketColor2;

  @FoxyFullField('socketContent_2')
  final int socketContent2;

  @FoxyFieldMeaning.flags(
    FoxyMetadataMessages.itemTemplateSocketColor3,
    flags: ItemFlags.itemSocketColorFlagOptions,
  )
  @FoxyFullField('socketColor_3')
  final int socketColor3;

  @FoxyFullField('socketContent_3')
  final int socketContent3;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.menuPageTextTitle,
    table: 'page_text',
    column: 'ID',
  )
  @FoxyFullField('PageText')
  final int pageText;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.itemTemplatePageMaterial,
    values: ItemEnums.itemPageMaterialOptions,
  )
  @FoxyFullField('PageMaterial')
  final int pageMaterial;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataMessages.creatureTextLanguage,
    values: GossipMenuOptionConstants.npcTextLanguages,
  )
  @FoxyFullField('LanguageID')
  final int languageId;

  @FoxyFieldMeaning.text(
    FoxyMetadataMessages.creatureTemplateScriptName,
    description: FoxyMetadataMessages.itemTemplateScriptNameDescription,
  )
  @FoxyFullField('ScriptName')
  final String scriptName;

  @FoxyFieldMeaning.number(
    FoxyMetadataMessages.creatureTemplateVerifiedBuild,
    description: FoxyMetadataMessages.creatureTemplateVerifiedBuildDescription,
  )
  @FoxyFullField('VerifiedBuild')
  final int verifiedBuild;

  const ItemTemplateEntity({
    this.entry = 0,
    this.name = '',
    this.description = '',
    this.quality = 0,
    this.className = 0,
    this.subclass = 0,
    this.soundOverrideSubclass = -1,
    this.material = 0,
    this.displayId = 0,
    this.inventoryType = 0,
    this.sheath = 0,
    this.bonding = 0,
    this.itemset = 0,
    this.randomProperty = 0,
    this.randomSuffix = 0,
    this.maxDurability = 0,
    this.buyPrice = 0,
    this.sellPrice = 0,
    this.buyCount = 1,
    this.maxcount = 0,
    this.stackable = 1,
    this.totemCategory = 0,
    this.foodType = 0,
    this.bagFamily = 0,
    this.containerSlots = 0,
    this.itemLimitCategory = 0,
    this.startquest = 0,
    this.duration = 0,
    this.disenchantId = 0,
    this.minMoneyLoot = 0,
    this.maxMoneyLoot = 0,
    this.flags = 0,
    this.flagsExtra = 0,
    this.flagsCustom = 0,
    this.delay = 1000,
    this.rangedModRange = 0.0,
    this.armorDamageModifier = 0.0,
    this.dmgType1 = 0,
    this.dmgMin1 = 0,
    this.dmgMax1 = 0,
    this.dmgType2 = 0,
    this.dmgMin2 = 0,
    this.dmgMax2 = 0,
    this.ammoType = 0,
    this.armor = 0,
    this.block = 0,
    this.scalingStatDistribution = 0,
    this.scalingStatValue = 0,
    this.statType1 = 0,
    this.statValue1 = 0,
    this.statType2 = 0,
    this.statValue2 = 0,
    this.statType3 = 0,
    this.statValue3 = 0,
    this.statType4 = 0,
    this.statValue4 = 0,
    this.statType5 = 0,
    this.statValue5 = 0,
    this.statType6 = 0,
    this.statValue6 = 0,
    this.statType7 = 0,
    this.statValue7 = 0,
    this.statType8 = 0,
    this.statValue8 = 0,
    this.statType9 = 0,
    this.statValue9 = 0,
    this.statType10 = 0,
    this.statValue10 = 0,
    this.holyRes = 0,
    this.fireRes = 0,
    this.natureRes = 0,
    this.shadowRes = 0,
    this.frostRes = 0,
    this.arcaneRes = 0,
    this.spellId1 = 0,
    this.spellTrigger1 = 0,
    this.spellCharges1 = 0,
    this.spellPpmRate1 = 0,
    this.spellCooldown1 = -1,
    this.spellCategory1 = 0,
    this.spellCategoryCooldown1 = -1,
    this.spellId2 = 0,
    this.spellTrigger2 = 0,
    this.spellCharges2 = 0,
    this.spellPpmRate2 = 0,
    this.spellCooldown2 = -1,
    this.spellCategory2 = 0,
    this.spellCategoryCooldown2 = -1,
    this.spellId3 = 0,
    this.spellTrigger3 = 0,
    this.spellCharges3 = 0,
    this.spellPpmRate3 = 0,
    this.spellCooldown3 = -1,
    this.spellCategory3 = 0,
    this.spellCategoryCooldown3 = -1,
    this.spellId4 = 0,
    this.spellTrigger4 = 0,
    this.spellCharges4 = 0,
    this.spellPpmRate4 = 0,
    this.spellCooldown4 = -1,
    this.spellCategory4 = 0,
    this.spellCategoryCooldown4 = -1,
    this.spellId5 = 0,
    this.spellTrigger5 = 0,
    this.spellCharges5 = 0,
    this.spellPpmRate5 = 0,
    this.spellCooldown5 = -1,
    this.spellCategory5 = 0,
    this.spellCategoryCooldown5 = -1,
    this.allowableClass = -1,
    this.allowableRace = -1,
    this.itemLevel = 0,
    this.requiredLevel = 0,
    this.requiredSkill = 0,
    this.requiredSkillRank = 0,
    this.requiredSpell = 0,
    this.requiredHonorRank = 0,
    this.requiredCityRank = 0,
    this.requiredReputationFaction = 0,
    this.requiredReputationRank = 0,
    this.requiredDisenchantSkill = -1,
    this.mapId = 0,
    this.area = 0,
    this.holidayId = 0,
    this.lockid = 0,
    this.gemProperties = 0,
    this.socketBonus = 0,
    this.socketColor1 = 0,
    this.socketContent1 = 0,
    this.socketColor2 = 0,
    this.socketContent2 = 0,
    this.socketColor3 = 0,
    this.socketContent3 = 0,
    this.pageText = 0,
    this.pageMaterial = 0,
    this.languageId = 0,
    this.scriptName = '',
    this.verifiedBuild = 0,
  });

  factory ItemTemplateEntity.fromJson(Map<String, dynamic> json) =>
      _ItemTemplateEntityMixin.fromJson(json);

  /// AzerothCore derives StatsCount from non-zero stat values at load time.
  int get statsCount =>
      (statValue1 != 0 ? 1 : 0) +
      (statValue2 != 0 ? 1 : 0) +
      (statValue3 != 0 ? 1 : 0) +
      (statValue4 != 0 ? 1 : 0) +
      (statValue5 != 0 ? 1 : 0) +
      (statValue6 != 0 ? 1 : 0) +
      (statValue7 != 0 ? 1 : 0) +
      (statValue8 != 0 ? 1 : 0) +
      (statValue9 != 0 ? 1 : 0) +
      (statValue10 != 0 ? 1 : 0);
}

extension BriefItemTemplateEntityDisplay on BriefItemTemplateEntity {
  String get displayName => localeName.isNotEmpty ? localeName : name;
}
