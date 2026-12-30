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
    FoxyConstMessages.metadataItemTemplateQuality,
    values: ItemEnums.itemQualityOptions,
  )
  @FoxyFullField('Quality')
  final int quality;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataDbcItemClassId,
    values: ItemEnums.itemClassOptions,
  )
  @FoxyFullField('class')
  final int className;

  @FoxyBriefField()
  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataDbcItemSubclassId,
    dependsOn: ['className'],
    branches: ItemFieldSemantics.subclass,
  )
  @FoxyFullField('subclass')
  final int subclass;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataItemTemplateSoundOverrideSubclass,
    specialValues: {
      -1: FoxyConstMessages
          .metadataItemTemplateSoundOverrideSubclassSpecialValues,
    },
    description:
        FoxyConstMessages.metadataItemTemplateSoundOverrideSubclassDescription,
  )
  @FoxyFullField('SoundOverrideSubclass')
  final int soundOverrideSubclass;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataDbcItemMaterial,
    values: ItemEnums.itemMaterialOptions,
  )
  @FoxyFullField('Material')
  final int material;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataMenuItemDisplayInfoTitle,
    table: 'foxy.dbc_item_display_info',
    column: 'ID',
  )
  @FoxyFullField('displayid')
  final int displayId;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataItemTemplateInventoryType,
    values: ItemEnums.itemInventoryTypeOptions,
  )
  @FoxyFullField('InventoryType')
  final int inventoryType;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataDbcItemSheatheType,
    values: ItemEnums.itemSheathOptions,
  )
  @FoxyFullField('sheath')
  final int sheath;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataItemTemplateBonding,
    values: ItemEnums.itemBondingOptions,
  )
  @FoxyFullField('bonding')
  final int bonding;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataMenuItemSetTitle,
    table: 'foxy.dbc_item_set',
    column: 'ID',
  )
  @FoxyFullField('itemset')
  final int itemset;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataMenuItemRandomPropertiesTitle,
    table: 'item_enchantment_template',
    column: 'entry',
  )
  @FoxyFullField('RandomProperty')
  final int randomProperty;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataMenuItemRandomSuffixTitle,
    table: 'item_enchantment_template',
    column: 'entry',
  )
  @FoxyFullField('RandomSuffix')
  final int randomSuffix;

  @FoxyFullField('MaxDurability')
  final int maxDurability;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataItemTemplateBuyPrice,
    description: FoxyConstMessages.metadataItemTemplateBuyPriceDescription,
  )
  @FoxyFullField('BuyPrice')
  final int buyPrice;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataItemTemplateSellPrice,
    specialValues: {
      0: FoxyConstMessages.metadataItemTemplateSellPriceSpecialValues,
    },
    description: FoxyConstMessages.metadataItemTemplateSellPriceDescription,
  )
  @FoxyFullField('SellPrice')
  final int sellPrice;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataItemTemplateBuyCount,
    description: FoxyConstMessages.metadataItemTemplateBuyCountDescription,
  )
  @FoxyFullField('BuyCount')
  final int buyCount;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataItemTemplateMaxcount,
    specialValues: {
      0: FoxyConstMessages.metadataItemTemplateMaxcountSpecialValues,
    },
    description: FoxyConstMessages.metadataItemTemplateMaxcountDescription,
  )
  @FoxyFullField('maxcount')
  final int maxcount;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataItemTemplateStackable,
    description: FoxyConstMessages.metadataItemTemplateStackableDescription,
  )
  @FoxyFullField('stackable')
  final int stackable;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataItemTemplateTotemCategory,
    table: 'foxy.dbc_totem_category',
    column: 'ID',
  )
  @FoxyFullField('TotemCategory')
  final int totemCategory;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataItemTemplateFoodType,
    values: ItemEnums.itemFoodTypeOptions,
  )
  @FoxyFullField('FoodType')
  final int foodType;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataItemTemplateBagFamily,
    flags: ItemFlags.itemBagFamilyOptions,
  )
  @FoxyFullField('BagFamily')
  final int bagFamily;

  @FoxyFullField('ContainerSlots')
  final int containerSlots;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataItemTemplateItemLimitCategory,
    table: 'foxy.dbc_item_limit_category',
    column: 'ID',
  )
  @FoxyFullField('ItemLimitCategory')
  final int itemLimitCategory;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataItemTemplateStartquest,
    table: 'quest_template',
    column: 'ID',
  )
  @FoxyFullField('startquest')
  final int startquest;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataItemTemplateDuration,
    specialValues: {
      0: FoxyConstMessages.metadataItemTemplateDurationSpecialValues,
    },
    description: FoxyConstMessages.metadataItemTemplateDurationDescription,
  )
  @FoxyFullField('duration')
  final int duration;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataItemTemplateDisenchantId,
    table: 'disenchant_loot_template',
    column: 'Entry',
    description: FoxyConstMessages.metadataItemTemplateDisenchantIdDescription,
  )
  @FoxyFullField('DisenchantID')
  final int disenchantId;

  @FoxyFullField('minMoneyLoot')
  final int minMoneyLoot;

  @FoxyFullField('maxMoneyLoot')
  final int maxMoneyLoot;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataItemTemplateFlags,
    flags: ItemFlags.itemFlagOptions,
  )
  @FoxyFullField('Flags')
  final int flags;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataCreatureTemplateFlagsExtra,
    flags: ItemFlags.itemFlagsExtraOptions,
  )
  @FoxyFullField('FlagsExtra')
  final int flagsExtra;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataItemTemplateFlagsCustom,
    flags: ItemFlags.itemFlagsCustomOptions,
  )
  @FoxyFullField('flagsCustom')
  final int flagsCustom;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataItemTemplateDelay,
    description: FoxyConstMessages.metadataItemTemplateDelayDescription,
  )
  @FoxyFullField('delay')
  final int delay;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataItemTemplateRangedModRange,
    description:
        FoxyConstMessages.metadataItemTemplateRangedModRangeDescription,
  )
  @FoxyFullField('RangedModRange')
  final double rangedModRange;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataItemTemplateArmorDamageModifier,
    description:
        FoxyConstMessages.metadataItemTemplateArmorDamageModifierDescription,
  )
  @FoxyFullField('ArmorDamageModifier')
  final double armorDamageModifier;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataItemTemplateDmgType1,
    values: CreatureEnums.damageSchoolOptions,
  )
  @FoxyFullField('dmg_type1')
  final int dmgType1;

  @FoxyFullField('dmg_min1')
  final double dmgMin1;

  @FoxyFullField('dmg_max1')
  final double dmgMax1;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataItemTemplateDmgType2,
    values: CreatureEnums.damageSchoolOptions,
  )
  @FoxyFullField('dmg_type2')
  final int dmgType2;

  @FoxyFullField('dmg_min2')
  final double dmgMin2;

  @FoxyFullField('dmg_max2')
  final double dmgMax2;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataItemTemplateAmmoType,
    values: ItemEnums.itemAmmoTypeOptions,
  )
  @FoxyFullField('ammo_type')
  final int ammoType;

  @FoxyFullField('armor')
  final int armor;

  @FoxyFullField('block')
  final int block;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataMenuScalingStatDistributionTitle,
    table: 'foxy.dbc_scaling_stat_distribution',
    column: 'ID',
  )
  @FoxyFullField('ScalingStatDistribution')
  final int scalingStatDistribution;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataItemTemplateScalingStatValue,
    flags: ItemFlags.itemScalingStatValueOptions,
  )
  @FoxyFullField('ScalingStatValue')
  final int scalingStatValue;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataItemTemplateStatType1,
    values: ItemEnums.itemStatTypeOptions,
  )
  @FoxyFullField('stat_type1')
  final int statType1;

  @FoxyFullField('stat_value1')
  final int statValue1;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataItemTemplateStatType2,
    values: ItemEnums.itemStatTypeOptions,
  )
  @FoxyFullField('stat_type2')
  final int statType2;

  @FoxyFullField('stat_value2')
  final int statValue2;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataItemTemplateStatType3,
    values: ItemEnums.itemStatTypeOptions,
  )
  @FoxyFullField('stat_type3')
  final int statType3;

  @FoxyFullField('stat_value3')
  final int statValue3;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataItemTemplateStatType4,
    values: ItemEnums.itemStatTypeOptions,
  )
  @FoxyFullField('stat_type4')
  final int statType4;

  @FoxyFullField('stat_value4')
  final int statValue4;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataItemTemplateStatType5,
    values: ItemEnums.itemStatTypeOptions,
  )
  @FoxyFullField('stat_type5')
  final int statType5;

  @FoxyFullField('stat_value5')
  final int statValue5;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataItemTemplateStatType6,
    values: ItemEnums.itemStatTypeOptions,
  )
  @FoxyFullField('stat_type6')
  final int statType6;

  @FoxyFullField('stat_value6')
  final int statValue6;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataItemTemplateStatType7,
    values: ItemEnums.itemStatTypeOptions,
  )
  @FoxyFullField('stat_type7')
  final int statType7;

  @FoxyFullField('stat_value7')
  final int statValue7;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataItemTemplateStatType8,
    values: ItemEnums.itemStatTypeOptions,
  )
  @FoxyFullField('stat_type8')
  final int statType8;

  @FoxyFullField('stat_value8')
  final int statValue8;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataItemTemplateStatType9,
    values: ItemEnums.itemStatTypeOptions,
  )
  @FoxyFullField('stat_type9')
  final int statType9;

  @FoxyFullField('stat_value9')
  final int statValue9;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataItemTemplateStatType10,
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
    FoxyConstMessages.metadataItemTemplateSpellId1,
    dependsOn: ['spellId1'],
    branches: ItemFieldSemantics.spell,
  )
  @FoxyFullField('spellid_1')
  final int spellId1;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataItemTemplateSpellTrigger1,
    dependsOn: ['spellId1'],
    branches: ItemFieldSemantics.trigger,
  )
  @FoxyFullField('spelltrigger_1')
  final int spellTrigger1;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataItemTemplateSpellCharges1,
    specialValues: {
      0: FoxyConstMessages.metadataItemTemplateSpellCharges1SpecialValues,
    },
    description: FoxyConstMessages.metadataItemTemplateSpellCharges1Description,
  )
  @FoxyFullField('spellcharges_1')
  final int spellCharges1;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataItemTemplateSpellPpmRate1,
    description: FoxyConstMessages.metadataItemTemplateSpellPpmRate1Description,
  )
  @FoxyFullField('spellppmRate_1')
  final double spellPpmRate1;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataItemTemplateSpellCooldown1,
    specialValues: {
      -1: FoxyConstMessages.metadataItemTemplateSpellCooldown1SpecialValues,
    },
    description:
        FoxyConstMessages.metadataItemTemplateSpellCooldown1Description,
  )
  @FoxyFullField('spellcooldown_1')
  final int spellCooldown1;

  @FoxyFullField('spellcategory_1')
  final int spellCategory1;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataItemTemplateSpellCategoryCooldown1,
    specialValues: {
      -1: FoxyConstMessages
          .metadataItemTemplateSpellCategoryCooldown1SpecialValues,
    },
    description:
        FoxyConstMessages.metadataItemTemplateSpellCategoryCooldown1Description,
  )
  @FoxyFullField('spellcategorycooldown_1')
  final int spellCategoryCooldown1;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataItemTemplateSpellId2,
    dependsOn: ['spellId2'],
    branches: ItemFieldSemantics.spell,
  )
  @FoxyFullField('spellid_2')
  final int spellId2;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataItemTemplateSpellTrigger2,
    dependsOn: ['spellId1'],
    branches: ItemFieldSemantics.secondTrigger,
  )
  @FoxyFullField('spelltrigger_2')
  final int spellTrigger2;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataItemTemplateSpellCharges2,
    specialValues: {
      0: FoxyConstMessages.metadataItemTemplateSpellCharges1SpecialValues,
    },
    description: FoxyConstMessages.metadataItemTemplateSpellCharges1Description,
  )
  @FoxyFullField('spellcharges_2')
  final int spellCharges2;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataItemTemplateSpellPpmRate2,
    description: FoxyConstMessages.metadataItemTemplateSpellPpmRate1Description,
  )
  @FoxyFullField('spellppmRate_2')
  final double spellPpmRate2;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataItemTemplateSpellCooldown2,
    specialValues: {
      -1: FoxyConstMessages.metadataItemTemplateSpellCooldown1SpecialValues,
    },
    description:
        FoxyConstMessages.metadataItemTemplateSpellCooldown1Description,
  )
  @FoxyFullField('spellcooldown_2')
  final int spellCooldown2;

  @FoxyFullField('spellcategory_2')
  final int spellCategory2;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataItemTemplateSpellCategoryCooldown2,
    specialValues: {
      -1: FoxyConstMessages
          .metadataItemTemplateSpellCategoryCooldown1SpecialValues,
    },
    description:
        FoxyConstMessages.metadataItemTemplateSpellCategoryCooldown1Description,
  )
  @FoxyFullField('spellcategorycooldown_2')
  final int spellCategoryCooldown2;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataItemTemplateSpellId3,
    dependsOn: ['spellId1', 'spellId3'],
    branches: ItemFieldSemantics.spell,
  )
  @FoxyFullField('spellid_3')
  final int spellId3;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataItemTemplateSpellTrigger3,
    dependsOn: ['spellId1'],
    branches: ItemFieldSemantics.trigger,
  )
  @FoxyFullField('spelltrigger_3')
  final int spellTrigger3;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataItemTemplateSpellCharges3,
    specialValues: {
      0: FoxyConstMessages.metadataItemTemplateSpellCharges1SpecialValues,
    },
    description: FoxyConstMessages.metadataItemTemplateSpellCharges1Description,
  )
  @FoxyFullField('spellcharges_3')
  final int spellCharges3;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataItemTemplateSpellPpmRate3,
    description: FoxyConstMessages.metadataItemTemplateSpellPpmRate1Description,
  )
  @FoxyFullField('spellppmRate_3')
  final double spellPpmRate3;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataItemTemplateSpellCooldown3,
    specialValues: {
      -1: FoxyConstMessages.metadataItemTemplateSpellCooldown1SpecialValues,
    },
    description:
        FoxyConstMessages.metadataItemTemplateSpellCooldown1Description,
  )
  @FoxyFullField('spellcooldown_3')
  final int spellCooldown3;

  @FoxyFullField('spellcategory_3')
  final int spellCategory3;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataItemTemplateSpellCategoryCooldown3,
    specialValues: {
      -1: FoxyConstMessages
          .metadataItemTemplateSpellCategoryCooldown1SpecialValues,
    },
    description:
        FoxyConstMessages.metadataItemTemplateSpellCategoryCooldown1Description,
  )
  @FoxyFullField('spellcategorycooldown_3')
  final int spellCategoryCooldown3;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataItemTemplateSpellId4,
    dependsOn: ['spellId1', 'spellId4'],
    branches: ItemFieldSemantics.spell,
  )
  @FoxyFullField('spellid_4')
  final int spellId4;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataItemTemplateSpellTrigger4,
    dependsOn: ['spellId1'],
    branches: ItemFieldSemantics.trigger,
  )
  @FoxyFullField('spelltrigger_4')
  final int spellTrigger4;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataItemTemplateSpellCharges4,
    specialValues: {
      0: FoxyConstMessages.metadataItemTemplateSpellCharges1SpecialValues,
    },
    description: FoxyConstMessages.metadataItemTemplateSpellCharges1Description,
  )
  @FoxyFullField('spellcharges_4')
  final int spellCharges4;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataItemTemplateSpellPpmRate4,
    description: FoxyConstMessages.metadataItemTemplateSpellPpmRate1Description,
  )
  @FoxyFullField('spellppmRate_4')
  final double spellPpmRate4;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataItemTemplateSpellCooldown4,
    specialValues: {
      -1: FoxyConstMessages.metadataItemTemplateSpellCooldown1SpecialValues,
    },
    description:
        FoxyConstMessages.metadataItemTemplateSpellCooldown1Description,
  )
  @FoxyFullField('spellcooldown_4')
  final int spellCooldown4;

  @FoxyFullField('spellcategory_4')
  final int spellCategory4;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataItemTemplateSpellCategoryCooldown4,
    specialValues: {
      -1: FoxyConstMessages
          .metadataItemTemplateSpellCategoryCooldown1SpecialValues,
    },
    description:
        FoxyConstMessages.metadataItemTemplateSpellCategoryCooldown1Description,
  )
  @FoxyFullField('spellcategorycooldown_4')
  final int spellCategoryCooldown4;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataItemTemplateSpellId5,
    dependsOn: ['spellId1', 'spellId5'],
    branches: ItemFieldSemantics.spell,
  )
  @FoxyFullField('spellid_5')
  final int spellId5;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataItemTemplateSpellTrigger5,
    dependsOn: ['spellId1'],
    branches: ItemFieldSemantics.trigger,
  )
  @FoxyFullField('spelltrigger_5')
  final int spellTrigger5;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataItemTemplateSpellCharges5,
    specialValues: {
      0: FoxyConstMessages.metadataItemTemplateSpellCharges1SpecialValues,
    },
    description: FoxyConstMessages.metadataItemTemplateSpellCharges1Description,
  )
  @FoxyFullField('spellcharges_5')
  final int spellCharges5;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataItemTemplateSpellPpmRate5,
    description: FoxyConstMessages.metadataItemTemplateSpellPpmRate1Description,
  )
  @FoxyFullField('spellppmRate_5')
  final double spellPpmRate5;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataItemTemplateSpellCooldown5,
    specialValues: {
      -1: FoxyConstMessages.metadataItemTemplateSpellCooldown1SpecialValues,
    },
    description:
        FoxyConstMessages.metadataItemTemplateSpellCooldown1Description,
  )
  @FoxyFullField('spellcooldown_5')
  final int spellCooldown5;

  @FoxyFullField('spellcategory_5')
  final int spellCategory5;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataItemTemplateSpellCategoryCooldown5,
    specialValues: {
      -1: FoxyConstMessages
          .metadataItemTemplateSpellCategoryCooldown1SpecialValues,
    },
    description:
        FoxyConstMessages.metadataItemTemplateSpellCategoryCooldown1Description,
  )
  @FoxyFullField('spellcategorycooldown_5')
  final int spellCategoryCooldown5;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataItemTemplateAllowableClass,
    flags: ItemFlags.allowableClassOptions,
  )
  @FoxyFullField('AllowableClass')
  final int allowableClass;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataItemTemplateAllowableRace,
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
    FoxyConstMessages.metadataItemTemplateRequiredSkill,
    table: 'foxy.dbc_skill_line',
    column: 'ID',
  )
  @FoxyFullField('RequiredSkill')
  final int requiredSkill;

  @FoxyFullField('RequiredSkillRank')
  final int requiredSkillRank;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataItemTemplateRequiredSpell,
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
    FoxyConstMessages.metadataItemTemplateRequiredReputationFaction,
    table: 'foxy.dbc_faction',
    column: 'ID',
  )
  @FoxyFullField('RequiredReputationFaction')
  final int requiredReputationFaction;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataItemTemplateRequiredReputationRank,
    values: ItemEnums.itemReputationRankOptions,
  )
  @FoxyFullField('RequiredReputationRank')
  final int requiredReputationRank;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataItemTemplateRequiredDisenchantSkill,
    specialValues: {
      -1: FoxyConstMessages
          .metadataItemTemplateRequiredDisenchantSkillSpecialValues,
    },
    description: FoxyConstMessages
        .metadataItemTemplateRequiredDisenchantSkillDescription,
  )
  @FoxyFullField('RequiredDisenchantSkill')
  final int requiredDisenchantSkill;

  @FoxyFieldMeaning.conditional(
    FoxyConstMessages.metadataItemTemplateMapId,
    dependsOn: ['mapId'],
    branches: ItemFieldSemantics.mapId,
  )
  @FoxyFullField('Map')
  final int mapId;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataItemTemplateArea,
    table: 'foxy.dbc_area_table',
    column: 'ID',
  )
  @FoxyFullField('area')
  final int area;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataItemTemplateHolidayId,
    table: 'foxy.dbc_holidays',
    column: 'ID',
  )
  @FoxyFullField('HolidayId')
  final int holidayId;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataItemTemplateLockid,
    table: 'foxy.dbc_lock',
    column: 'ID',
  )
  @FoxyFullField('lockid')
  final int lockid;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataMenuGemPropertyTitle,
    table: 'foxy.dbc_gem_properties',
    column: 'ID',
  )
  @FoxyFullField('GemProperties')
  final int gemProperties;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataItemTemplateSocketBonus,
    table: 'foxy.dbc_spell_item_enchantment',
    column: 'ID',
  )
  @FoxyFullField('socketBonus')
  final int socketBonus;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataItemTemplateSocketColor1,
    flags: ItemFlags.itemSocketColorFlagOptions,
  )
  @FoxyFullField('socketColor_1')
  final int socketColor1;

  @FoxyFullField('socketContent_1')
  final int socketContent1;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataItemTemplateSocketColor2,
    flags: ItemFlags.itemSocketColorFlagOptions,
  )
  @FoxyFullField('socketColor_2')
  final int socketColor2;

  @FoxyFullField('socketContent_2')
  final int socketContent2;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataItemTemplateSocketColor3,
    flags: ItemFlags.itemSocketColorFlagOptions,
  )
  @FoxyFullField('socketColor_3')
  final int socketColor3;

  @FoxyFullField('socketContent_3')
  final int socketContent3;

  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataMenuPageTextTitle,
    table: 'page_text',
    column: 'ID',
  )
  @FoxyFullField('PageText')
  final int pageText;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataItemTemplatePageMaterial,
    values: ItemEnums.itemPageMaterialOptions,
  )
  @FoxyFullField('PageMaterial')
  final int pageMaterial;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataCreatureTextLanguage,
    values: GossipMenuOptionConstants.npcTextLanguages,
  )
  @FoxyFullField('LanguageID')
  final int languageId;

  @FoxyFieldMeaning.text(
    FoxyConstMessages.metadataCreatureTemplateScriptName,
    description: FoxyConstMessages.metadataItemTemplateScriptNameDescription,
  )
  @FoxyFullField('ScriptName')
  final String scriptName;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataCreatureTemplateVerifiedBuild,
    description:
        FoxyConstMessages.metadataCreatureTemplateVerifiedBuildDescription,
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
