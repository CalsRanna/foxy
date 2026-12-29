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
    FoxyDefaults.metadataItemTemplateQuality,
    values: ItemEnums.itemQualityOptions,
  )
  @FoxyFullField('Quality')
  final int quality;

  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataDbcItemClassId,
    values: ItemEnums.itemClassOptions,
  )
  @FoxyFullField('class')
  final int className;

  @FoxyBriefField()
  @FoxyFieldMeaning.conditional(
    FoxyDefaults.metadataDbcItemSubclassId,
    dependsOn: ['className'],
    branches: ItemFieldSemantics.subclass,
  )
  @FoxyFullField('subclass')
  final int subclass;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataItemTemplateSoundOverrideSubclass,
    specialValues: {
      -1: FoxyDefaults.metadataItemTemplateSoundOverrideSubclassSpecialValues,
    },
    description:
        FoxyDefaults.metadataItemTemplateSoundOverrideSubclassDescription,
  )
  @FoxyFullField('SoundOverrideSubclass')
  final int soundOverrideSubclass;

  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataDbcItemMaterial,
    values: ItemEnums.itemMaterialOptions,
  )
  @FoxyFullField('Material')
  final int material;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataMenuItemDisplayInfoTitle,
    table: 'foxy.dbc_item_display_info',
    column: 'ID',
  )
  @FoxyFullField('displayid')
  final int displayId;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataItemTemplateInventoryType,
    values: ItemEnums.itemInventoryTypeOptions,
  )
  @FoxyFullField('InventoryType')
  final int inventoryType;

  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataDbcItemSheatheType,
    values: ItemEnums.itemSheathOptions,
  )
  @FoxyFullField('sheath')
  final int sheath;

  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataItemTemplateBonding,
    values: ItemEnums.itemBondingOptions,
  )
  @FoxyFullField('bonding')
  final int bonding;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataMenuItemSetTitle,
    table: 'foxy.dbc_item_set',
    column: 'ID',
  )
  @FoxyFullField('itemset')
  final int itemset;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataMenuItemRandomPropertiesTitle,
    table: 'item_enchantment_template',
    column: 'entry',
  )
  @FoxyFullField('RandomProperty')
  final int randomProperty;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataMenuItemRandomSuffixTitle,
    table: 'item_enchantment_template',
    column: 'entry',
  )
  @FoxyFullField('RandomSuffix')
  final int randomSuffix;

  @FoxyFullField('MaxDurability')
  final int maxDurability;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataItemTemplateBuyPrice,
    description: FoxyDefaults.metadataItemTemplateBuyPriceDescription,
  )
  @FoxyFullField('BuyPrice')
  final int buyPrice;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataItemTemplateSellPrice,
    specialValues: {0: FoxyDefaults.metadataItemTemplateSellPriceSpecialValues},
    description: FoxyDefaults.metadataItemTemplateSellPriceDescription,
  )
  @FoxyFullField('SellPrice')
  final int sellPrice;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataItemTemplateBuyCount,
    description: FoxyDefaults.metadataItemTemplateBuyCountDescription,
  )
  @FoxyFullField('BuyCount')
  final int buyCount;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataItemTemplateMaxcount,
    specialValues: {0: FoxyDefaults.metadataItemTemplateMaxcountSpecialValues},
    description: FoxyDefaults.metadataItemTemplateMaxcountDescription,
  )
  @FoxyFullField('maxcount')
  final int maxcount;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataItemTemplateStackable,
    description: FoxyDefaults.metadataItemTemplateStackableDescription,
  )
  @FoxyFullField('stackable')
  final int stackable;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataItemTemplateTotemCategory,
    table: 'foxy.dbc_totem_category',
    column: 'ID',
  )
  @FoxyFullField('TotemCategory')
  final int totemCategory;

  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataItemTemplateFoodType,
    values: ItemEnums.itemFoodTypeOptions,
  )
  @FoxyFullField('FoodType')
  final int foodType;

  @FoxyFieldMeaning.flags(
    FoxyDefaults.metadataItemTemplateBagFamily,
    flags: ItemFlags.itemBagFamilyOptions,
  )
  @FoxyFullField('BagFamily')
  final int bagFamily;

  @FoxyFullField('ContainerSlots')
  final int containerSlots;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataItemTemplateItemLimitCategory,
    table: 'foxy.dbc_item_limit_category',
    column: 'ID',
  )
  @FoxyFullField('ItemLimitCategory')
  final int itemLimitCategory;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataItemTemplateStartquest,
    table: 'quest_template',
    column: 'ID',
  )
  @FoxyFullField('startquest')
  final int startquest;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataItemTemplateDuration,
    specialValues: {0: FoxyDefaults.metadataItemTemplateDurationSpecialValues},
    description: FoxyDefaults.metadataItemTemplateDurationDescription,
  )
  @FoxyFullField('duration')
  final int duration;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataItemTemplateDisenchantId,
    table: 'disenchant_loot_template',
    column: 'Entry',
    description: FoxyDefaults.metadataItemTemplateDisenchantIdDescription,
  )
  @FoxyFullField('DisenchantID')
  final int disenchantId;

  @FoxyFullField('minMoneyLoot')
  final int minMoneyLoot;

  @FoxyFullField('maxMoneyLoot')
  final int maxMoneyLoot;

  @FoxyFieldMeaning.flags(
    FoxyDefaults.metadataItemTemplateFlags,
    flags: ItemFlags.itemFlagOptions,
  )
  @FoxyFullField('Flags')
  final int flags;

  @FoxyFieldMeaning.flags(
    FoxyDefaults.metadataCreatureTemplateFlagsExtra,
    flags: ItemFlags.itemFlagsExtraOptions,
  )
  @FoxyFullField('FlagsExtra')
  final int flagsExtra;

  @FoxyFieldMeaning.flags(
    FoxyDefaults.metadataItemTemplateFlagsCustom,
    flags: ItemFlags.itemFlagsCustomOptions,
  )
  @FoxyFullField('flagsCustom')
  final int flagsCustom;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataItemTemplateDelay,
    description: FoxyDefaults.metadataItemTemplateDelayDescription,
  )
  @FoxyFullField('delay')
  final int delay;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataItemTemplateRangedModRange,
    description: FoxyDefaults.metadataItemTemplateRangedModRangeDescription,
  )
  @FoxyFullField('RangedModRange')
  final double rangedModRange;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataItemTemplateArmorDamageModifier,
    description:
        FoxyDefaults.metadataItemTemplateArmorDamageModifierDescription,
  )
  @FoxyFullField('ArmorDamageModifier')
  final double armorDamageModifier;

  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataItemTemplateDmgType1,
    values: CreatureEnums.damageSchoolOptions,
  )
  @FoxyFullField('dmg_type1')
  final int dmgType1;

  @FoxyFullField('dmg_min1')
  final double dmgMin1;

  @FoxyFullField('dmg_max1')
  final double dmgMax1;

  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataItemTemplateDmgType2,
    values: CreatureEnums.damageSchoolOptions,
  )
  @FoxyFullField('dmg_type2')
  final int dmgType2;

  @FoxyFullField('dmg_min2')
  final double dmgMin2;

  @FoxyFullField('dmg_max2')
  final double dmgMax2;

  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataItemTemplateAmmoType,
    values: ItemEnums.itemAmmoTypeOptions,
  )
  @FoxyFullField('ammo_type')
  final int ammoType;

  @FoxyFullField('armor')
  final int armor;

  @FoxyFullField('block')
  final int block;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataMenuScalingStatDistributionTitle,
    table: 'foxy.dbc_scaling_stat_distribution',
    column: 'ID',
  )
  @FoxyFullField('ScalingStatDistribution')
  final int scalingStatDistribution;

  @FoxyFieldMeaning.flags(
    FoxyDefaults.metadataItemTemplateScalingStatValue,
    flags: ItemFlags.itemScalingStatValueOptions,
  )
  @FoxyFullField('ScalingStatValue')
  final int scalingStatValue;

  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataItemTemplateStatType1,
    values: ItemEnums.itemStatTypeOptions,
  )
  @FoxyFullField('stat_type1')
  final int statType1;

  @FoxyFullField('stat_value1')
  final int statValue1;

  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataItemTemplateStatType2,
    values: ItemEnums.itemStatTypeOptions,
  )
  @FoxyFullField('stat_type2')
  final int statType2;

  @FoxyFullField('stat_value2')
  final int statValue2;

  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataItemTemplateStatType3,
    values: ItemEnums.itemStatTypeOptions,
  )
  @FoxyFullField('stat_type3')
  final int statType3;

  @FoxyFullField('stat_value3')
  final int statValue3;

  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataItemTemplateStatType4,
    values: ItemEnums.itemStatTypeOptions,
  )
  @FoxyFullField('stat_type4')
  final int statType4;

  @FoxyFullField('stat_value4')
  final int statValue4;

  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataItemTemplateStatType5,
    values: ItemEnums.itemStatTypeOptions,
  )
  @FoxyFullField('stat_type5')
  final int statType5;

  @FoxyFullField('stat_value5')
  final int statValue5;

  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataItemTemplateStatType6,
    values: ItemEnums.itemStatTypeOptions,
  )
  @FoxyFullField('stat_type6')
  final int statType6;

  @FoxyFullField('stat_value6')
  final int statValue6;

  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataItemTemplateStatType7,
    values: ItemEnums.itemStatTypeOptions,
  )
  @FoxyFullField('stat_type7')
  final int statType7;

  @FoxyFullField('stat_value7')
  final int statValue7;

  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataItemTemplateStatType8,
    values: ItemEnums.itemStatTypeOptions,
  )
  @FoxyFullField('stat_type8')
  final int statType8;

  @FoxyFullField('stat_value8')
  final int statValue8;

  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataItemTemplateStatType9,
    values: ItemEnums.itemStatTypeOptions,
  )
  @FoxyFullField('stat_type9')
  final int statType9;

  @FoxyFullField('stat_value9')
  final int statValue9;

  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataItemTemplateStatType10,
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
    FoxyDefaults.metadataItemTemplateSpellId1,
    dependsOn: ['spellId1'],
    branches: ItemFieldSemantics.spell,
  )
  @FoxyFullField('spellid_1')
  final int spellId1;

  @FoxyFieldMeaning.conditional(
    FoxyDefaults.metadataItemTemplateSpellTrigger1,
    dependsOn: ['spellId1'],
    branches: ItemFieldSemantics.trigger,
  )
  @FoxyFullField('spelltrigger_1')
  final int spellTrigger1;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataItemTemplateSpellCharges1,
    specialValues: {
      0: FoxyDefaults.metadataItemTemplateSpellCharges1SpecialValues,
    },
    description: FoxyDefaults.metadataItemTemplateSpellCharges1Description,
  )
  @FoxyFullField('spellcharges_1')
  final int spellCharges1;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataItemTemplateSpellPpmRate1,
    description: FoxyDefaults.metadataItemTemplateSpellPpmRate1Description,
  )
  @FoxyFullField('spellppmRate_1')
  final double spellPpmRate1;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataItemTemplateSpellCooldown1,
    specialValues: {
      -1: FoxyDefaults.metadataItemTemplateSpellCooldown1SpecialValues,
    },
    description: FoxyDefaults.metadataItemTemplateSpellCooldown1Description,
  )
  @FoxyFullField('spellcooldown_1')
  final int spellCooldown1;

  @FoxyFullField('spellcategory_1')
  final int spellCategory1;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataItemTemplateSpellCategoryCooldown1,
    specialValues: {
      -1: FoxyDefaults.metadataItemTemplateSpellCategoryCooldown1SpecialValues,
    },
    description:
        FoxyDefaults.metadataItemTemplateSpellCategoryCooldown1Description,
  )
  @FoxyFullField('spellcategorycooldown_1')
  final int spellCategoryCooldown1;

  @FoxyFieldMeaning.conditional(
    FoxyDefaults.metadataItemTemplateSpellId2,
    dependsOn: ['spellId2'],
    branches: ItemFieldSemantics.spell,
  )
  @FoxyFullField('spellid_2')
  final int spellId2;

  @FoxyFieldMeaning.conditional(
    FoxyDefaults.metadataItemTemplateSpellTrigger2,
    dependsOn: ['spellId1'],
    branches: ItemFieldSemantics.secondTrigger,
  )
  @FoxyFullField('spelltrigger_2')
  final int spellTrigger2;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataItemTemplateSpellCharges2,
    specialValues: {
      0: FoxyDefaults.metadataItemTemplateSpellCharges1SpecialValues,
    },
    description: FoxyDefaults.metadataItemTemplateSpellCharges1Description,
  )
  @FoxyFullField('spellcharges_2')
  final int spellCharges2;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataItemTemplateSpellPpmRate2,
    description: FoxyDefaults.metadataItemTemplateSpellPpmRate1Description,
  )
  @FoxyFullField('spellppmRate_2')
  final double spellPpmRate2;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataItemTemplateSpellCooldown2,
    specialValues: {
      -1: FoxyDefaults.metadataItemTemplateSpellCooldown1SpecialValues,
    },
    description: FoxyDefaults.metadataItemTemplateSpellCooldown1Description,
  )
  @FoxyFullField('spellcooldown_2')
  final int spellCooldown2;

  @FoxyFullField('spellcategory_2')
  final int spellCategory2;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataItemTemplateSpellCategoryCooldown2,
    specialValues: {
      -1: FoxyDefaults.metadataItemTemplateSpellCategoryCooldown1SpecialValues,
    },
    description:
        FoxyDefaults.metadataItemTemplateSpellCategoryCooldown1Description,
  )
  @FoxyFullField('spellcategorycooldown_2')
  final int spellCategoryCooldown2;

  @FoxyFieldMeaning.conditional(
    FoxyDefaults.metadataItemTemplateSpellId3,
    dependsOn: ['spellId1', 'spellId3'],
    branches: ItemFieldSemantics.spell,
  )
  @FoxyFullField('spellid_3')
  final int spellId3;

  @FoxyFieldMeaning.conditional(
    FoxyDefaults.metadataItemTemplateSpellTrigger3,
    dependsOn: ['spellId1'],
    branches: ItemFieldSemantics.trigger,
  )
  @FoxyFullField('spelltrigger_3')
  final int spellTrigger3;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataItemTemplateSpellCharges3,
    specialValues: {
      0: FoxyDefaults.metadataItemTemplateSpellCharges1SpecialValues,
    },
    description: FoxyDefaults.metadataItemTemplateSpellCharges1Description,
  )
  @FoxyFullField('spellcharges_3')
  final int spellCharges3;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataItemTemplateSpellPpmRate3,
    description: FoxyDefaults.metadataItemTemplateSpellPpmRate1Description,
  )
  @FoxyFullField('spellppmRate_3')
  final double spellPpmRate3;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataItemTemplateSpellCooldown3,
    specialValues: {
      -1: FoxyDefaults.metadataItemTemplateSpellCooldown1SpecialValues,
    },
    description: FoxyDefaults.metadataItemTemplateSpellCooldown1Description,
  )
  @FoxyFullField('spellcooldown_3')
  final int spellCooldown3;

  @FoxyFullField('spellcategory_3')
  final int spellCategory3;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataItemTemplateSpellCategoryCooldown3,
    specialValues: {
      -1: FoxyDefaults.metadataItemTemplateSpellCategoryCooldown1SpecialValues,
    },
    description:
        FoxyDefaults.metadataItemTemplateSpellCategoryCooldown1Description,
  )
  @FoxyFullField('spellcategorycooldown_3')
  final int spellCategoryCooldown3;

  @FoxyFieldMeaning.conditional(
    FoxyDefaults.metadataItemTemplateSpellId4,
    dependsOn: ['spellId1', 'spellId4'],
    branches: ItemFieldSemantics.spell,
  )
  @FoxyFullField('spellid_4')
  final int spellId4;

  @FoxyFieldMeaning.conditional(
    FoxyDefaults.metadataItemTemplateSpellTrigger4,
    dependsOn: ['spellId1'],
    branches: ItemFieldSemantics.trigger,
  )
  @FoxyFullField('spelltrigger_4')
  final int spellTrigger4;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataItemTemplateSpellCharges4,
    specialValues: {
      0: FoxyDefaults.metadataItemTemplateSpellCharges1SpecialValues,
    },
    description: FoxyDefaults.metadataItemTemplateSpellCharges1Description,
  )
  @FoxyFullField('spellcharges_4')
  final int spellCharges4;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataItemTemplateSpellPpmRate4,
    description: FoxyDefaults.metadataItemTemplateSpellPpmRate1Description,
  )
  @FoxyFullField('spellppmRate_4')
  final double spellPpmRate4;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataItemTemplateSpellCooldown4,
    specialValues: {
      -1: FoxyDefaults.metadataItemTemplateSpellCooldown1SpecialValues,
    },
    description: FoxyDefaults.metadataItemTemplateSpellCooldown1Description,
  )
  @FoxyFullField('spellcooldown_4')
  final int spellCooldown4;

  @FoxyFullField('spellcategory_4')
  final int spellCategory4;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataItemTemplateSpellCategoryCooldown4,
    specialValues: {
      -1: FoxyDefaults.metadataItemTemplateSpellCategoryCooldown1SpecialValues,
    },
    description:
        FoxyDefaults.metadataItemTemplateSpellCategoryCooldown1Description,
  )
  @FoxyFullField('spellcategorycooldown_4')
  final int spellCategoryCooldown4;

  @FoxyFieldMeaning.conditional(
    FoxyDefaults.metadataItemTemplateSpellId5,
    dependsOn: ['spellId1', 'spellId5'],
    branches: ItemFieldSemantics.spell,
  )
  @FoxyFullField('spellid_5')
  final int spellId5;

  @FoxyFieldMeaning.conditional(
    FoxyDefaults.metadataItemTemplateSpellTrigger5,
    dependsOn: ['spellId1'],
    branches: ItemFieldSemantics.trigger,
  )
  @FoxyFullField('spelltrigger_5')
  final int spellTrigger5;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataItemTemplateSpellCharges5,
    specialValues: {
      0: FoxyDefaults.metadataItemTemplateSpellCharges1SpecialValues,
    },
    description: FoxyDefaults.metadataItemTemplateSpellCharges1Description,
  )
  @FoxyFullField('spellcharges_5')
  final int spellCharges5;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataItemTemplateSpellPpmRate5,
    description: FoxyDefaults.metadataItemTemplateSpellPpmRate1Description,
  )
  @FoxyFullField('spellppmRate_5')
  final double spellPpmRate5;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataItemTemplateSpellCooldown5,
    specialValues: {
      -1: FoxyDefaults.metadataItemTemplateSpellCooldown1SpecialValues,
    },
    description: FoxyDefaults.metadataItemTemplateSpellCooldown1Description,
  )
  @FoxyFullField('spellcooldown_5')
  final int spellCooldown5;

  @FoxyFullField('spellcategory_5')
  final int spellCategory5;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataItemTemplateSpellCategoryCooldown5,
    specialValues: {
      -1: FoxyDefaults.metadataItemTemplateSpellCategoryCooldown1SpecialValues,
    },
    description:
        FoxyDefaults.metadataItemTemplateSpellCategoryCooldown1Description,
  )
  @FoxyFullField('spellcategorycooldown_5')
  final int spellCategoryCooldown5;

  @FoxyFieldMeaning.flags(
    FoxyDefaults.metadataItemTemplateAllowableClass,
    flags: ItemFlags.allowableClassOptions,
  )
  @FoxyFullField('AllowableClass')
  final int allowableClass;

  @FoxyFieldMeaning.flags(
    FoxyDefaults.metadataItemTemplateAllowableRace,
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
    FoxyDefaults.metadataItemTemplateRequiredSkill,
    table: 'foxy.dbc_skill_line',
    column: 'ID',
  )
  @FoxyFullField('RequiredSkill')
  final int requiredSkill;

  @FoxyFullField('RequiredSkillRank')
  final int requiredSkillRank;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataItemTemplateRequiredSpell,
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
    FoxyDefaults.metadataItemTemplateRequiredReputationFaction,
    table: 'foxy.dbc_faction',
    column: 'ID',
  )
  @FoxyFullField('RequiredReputationFaction')
  final int requiredReputationFaction;

  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataItemTemplateRequiredReputationRank,
    values: ItemEnums.itemReputationRankOptions,
  )
  @FoxyFullField('RequiredReputationRank')
  final int requiredReputationRank;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataItemTemplateRequiredDisenchantSkill,
    specialValues: {
      -1: FoxyDefaults.metadataItemTemplateRequiredDisenchantSkillSpecialValues,
    },
    description:
        FoxyDefaults.metadataItemTemplateRequiredDisenchantSkillDescription,
  )
  @FoxyFullField('RequiredDisenchantSkill')
  final int requiredDisenchantSkill;

  @FoxyFieldMeaning.conditional(
    FoxyDefaults.metadataItemTemplateMapId,
    dependsOn: ['mapId'],
    branches: ItemFieldSemantics.mapId,
  )
  @FoxyFullField('Map')
  final int mapId;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataItemTemplateArea,
    table: 'foxy.dbc_area_table',
    column: 'ID',
  )
  @FoxyFullField('area')
  final int area;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataItemTemplateHolidayId,
    table: 'foxy.dbc_holidays',
    column: 'ID',
  )
  @FoxyFullField('HolidayId')
  final int holidayId;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataItemTemplateLockid,
    table: 'foxy.dbc_lock',
    column: 'ID',
  )
  @FoxyFullField('lockid')
  final int lockid;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataMenuGemPropertyTitle,
    table: 'foxy.dbc_gem_properties',
    column: 'ID',
  )
  @FoxyFullField('GemProperties')
  final int gemProperties;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataItemTemplateSocketBonus,
    table: 'foxy.dbc_spell_item_enchantment',
    column: 'ID',
  )
  @FoxyFullField('socketBonus')
  final int socketBonus;

  @FoxyFieldMeaning.flags(
    FoxyDefaults.metadataItemTemplateSocketColor1,
    flags: ItemFlags.itemSocketColorFlagOptions,
  )
  @FoxyFullField('socketColor_1')
  final int socketColor1;

  @FoxyFullField('socketContent_1')
  final int socketContent1;

  @FoxyFieldMeaning.flags(
    FoxyDefaults.metadataItemTemplateSocketColor2,
    flags: ItemFlags.itemSocketColorFlagOptions,
  )
  @FoxyFullField('socketColor_2')
  final int socketColor2;

  @FoxyFullField('socketContent_2')
  final int socketContent2;

  @FoxyFieldMeaning.flags(
    FoxyDefaults.metadataItemTemplateSocketColor3,
    flags: ItemFlags.itemSocketColorFlagOptions,
  )
  @FoxyFullField('socketColor_3')
  final int socketColor3;

  @FoxyFullField('socketContent_3')
  final int socketContent3;

  @FoxyFieldMeaning.reference(
    FoxyDefaults.metadataMenuPageTextTitle,
    table: 'page_text',
    column: 'ID',
  )
  @FoxyFullField('PageText')
  final int pageText;

  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataItemTemplatePageMaterial,
    values: ItemEnums.itemPageMaterialOptions,
  )
  @FoxyFullField('PageMaterial')
  final int pageMaterial;

  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataCreatureTextLanguage,
    values: GossipMenuOptionConstants.npcTextLanguages,
  )
  @FoxyFullField('LanguageID')
  final int languageId;

  @FoxyFieldMeaning.text(
    FoxyDefaults.metadataCreatureTemplateScriptName,
    description: FoxyDefaults.metadataItemTemplateScriptNameDescription,
  )
  @FoxyFullField('ScriptName')
  final String scriptName;

  @FoxyFieldMeaning.number(
    FoxyDefaults.metadataCreatureTemplateVerifiedBuild,
    description: FoxyDefaults.metadataCreatureTemplateVerifiedBuildDescription,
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
