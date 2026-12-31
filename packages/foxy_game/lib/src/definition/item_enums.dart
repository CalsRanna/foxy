// Item Template enum constant definitions

import 'package:foxy_i18n/message.dart';

abstract final class ItemEnums {
  /// StatType options
  static const itemStatTypeOptions = {
    0: FoxyGameGlossaryMessages.statsMana, // Mana
    1: FoxyGameGlossaryMessages.statsHealth, // Health
    2: FoxyGameItemMessages.enumsItemStatTypeOptionsValue2,
    3: FoxyGameGlossaryMessages.statsAgility, // Agility
    4: FoxyGameGlossaryMessages.statsStrength, // Strength
    5: FoxyGameGlossaryMessages.statsIntellect, // Intellect
    6: FoxyGameGlossaryMessages.statsSpirit, // Spirit
    7: FoxyGameGlossaryMessages.statsStamina, // Stamina
    8: FoxyGameItemMessages.enumsItemStatTypeOptionsValue2,
    9: FoxyGameItemMessages.enumsItemStatTypeOptionsValue2,
    10: FoxyGameItemMessages.enumsItemStatTypeOptionsValue2,
    11: FoxyGameItemMessages.enumsItemStatTypeOptionsValue2,
    12: FoxyGameGlossaryMessages
        .statsDefenseSkillRating, // Defense Skill Rating
    13: FoxyGameGlossaryMessages.statsDodgeRating, // Dodge Rating
    14: FoxyGameGlossaryMessages.statsParryRating, // Parry Rating
    15: FoxyGameGlossaryMessages.statsBlockRating, // Block Rating
    16: FoxyGameGlossaryMessages.statsMeleeHitRating, // Melee Hit Rating
    17: FoxyGameGlossaryMessages.statsRangedHitRating, // Ranged Hit Rating
    18: FoxyGameGlossaryMessages.statsSpellHitRating, // Spell Hit Rating
    19: FoxyGameGlossaryMessages.statsMeleeCritRating, // Melee Crit Rating
    20: FoxyGameGlossaryMessages.statsRangedCritRating, // Ranged Crit Rating
    21: FoxyGameGlossaryMessages.statsSpellCritRating, // Spell Crit Rating
    22: FoxyGameGlossaryMessages
        .statsMeleeHitTakenRating, // Melee Hit Taken Rating
    23: FoxyGameGlossaryMessages
        .statsRangedHitTakenRating, // Ranged Hit Taken Rating
    24: FoxyGameGlossaryMessages
        .statsSpellHitTakenRating, // Spell Hit Taken Rating
    25: FoxyGameGlossaryMessages
        .statsMeleeCritTakenRating, // Melee Crit Taken Rating
    26: FoxyGameGlossaryMessages
        .statsRangedCritTakenRating, // Ranged Crit Taken Rating
    27: FoxyGameGlossaryMessages
        .statsSpellCritTakenRating, // Spell Crit Taken Rating
    28: FoxyGameGlossaryMessages.statsMeleeHasteRating, // Melee Haste Rating
    29: FoxyGameGlossaryMessages.statsRangedHasteRating, // Ranged Haste Rating
    30: FoxyGameGlossaryMessages.statsSpellHasteRating, // Spell Haste Rating
    31: FoxyGameGlossaryMessages.statsHitRating, // Hit Rating
    32: FoxyGameGlossaryMessages.statsCritRating, // Crit Rating
    33: FoxyGameGlossaryMessages.statsHitTakenRating, // Hit Taken Rating
    34: FoxyGameGlossaryMessages.statsCritTakenRating, // Crit Taken Rating
    35: FoxyGameGlossaryMessages.statsResilienceRating, // Resilience Rating
    36: FoxyGameGlossaryMessages.statsHasteRating, // Haste Rating
    37: FoxyGameGlossaryMessages.statsExpertise, // Expertise
    38: FoxyGameGlossaryMessages.statsAttackPower, // Attack Power
    39: FoxyGameGlossaryMessages.statsRangedAttackPower, // Ranged Attack Power
    40: FoxyGameItemMessages
        .enumsItemStatTypeOptionsValue40, // Feral Attack Power, not in 3.3.5a
    41: FoxyGameGlossaryMessages
        .statsBonusHealingDeprecated, // Spell Healing Done, deprecated
    42: FoxyGameGlossaryMessages
        .statsBonusSpellDamageDeprecated, // Spell Damage Done, deprecated
    43: FoxyGameGlossaryMessages.statsManaRegeneration, // Mana Regeneration
    44: FoxyGameGlossaryMessages.statsArmorPenetration, // Armor Penetration
    45: FoxyGameGlossaryMessages.statsSpellPower, // Spell Power
    46: FoxyGameGlossaryMessages.statsHealthRegeneration, // Health Regeneration
    47: FoxyGameGlossaryMessages.statsSpellPenetration, // Spell Penetration
    48: FoxyGameGlossaryMessages.statsBlockValue, // Block Value
  };

  /// ObjectMgr::LoadItemTemplates selects the special learning format by slot one.
  static const learningSpellIds = {483, 55884};

  static const _ordinarySpellTriggers = {
    0: FoxyGameItemMessages.enumsOrdinarySpellTriggersValue0, // Use
    1: FoxyGameItemMessages.enumsOrdinarySpellTriggersValue1, // Equip
    2: FoxyGameItemMessages.enumsOrdinarySpellTriggersValue2, // Chance on Hit
    4: FoxyGameItemMessages.enumsOrdinarySpellTriggersValue4, // Soul Stone
    5: FoxyGameItemMessages.enumsOrdinarySpellTriggersValue5, // Use No Delay
  };

  static const _learnSpellTrigger = {
    6: FoxyGameItemMessages.enumsLearnSpellTriggerValue6,
  };
  static const itemSpellTriggerOptions = {
    ..._ordinarySpellTriggers,
    ..._learnSpellTrigger,
  };

  /// Sheath options (SharedDefines.h `MAX_SHEATHETYPE = 8`, 0..7)
  static const itemSheathOptions = {
    0: FoxyGameGlossaryMessages.commonNone, // None
    1: FoxyGameItemMessages.enumsItemSheathOptionsValue1, // Two-Hand
    2: FoxyGameItemMessages.enumsItemSheathOptionsValue2, // Staff
    3: FoxyGameItemMessages.enumsItemSheathOptionsValue3, // One-Hand
    4: FoxyGameItemMessages.enumsItemSheathOptionsValue4, // Shield
    5: FoxyGameItemMessages.enumsItemSheathOptionsValue5, // Enchanting Rod
    6: FoxyGameItemMessages
        .enumsItemSheathOptionsValue6, // Deprecated one-hand sheath
    7: FoxyGameItemMessages
        .enumsItemSheathOptionsValue7, // Fist weapon / held in off-hand / tools
  };

  /// AzerothCore reputation rank, where `MAX_REPUTATION_RANK` is 8.
  static const itemReputationRankOptions = {
    0: FoxyGameGlossaryMessages.reputationRanksHated,
    1: FoxyGameGlossaryMessages.reputationRanksHostile,
    2: FoxyGameGlossaryMessages.reputationRanksUnfriendly,
    3: FoxyGameGlossaryMessages.reputationRanksNeutral,
    4: FoxyGameGlossaryMessages.reputationRanksFriendly,
    5: FoxyGameGlossaryMessages.reputationRanksHonored,
    6: FoxyGameGlossaryMessages.reputationRanksRevered,
    7: FoxyGameGlossaryMessages.reputationRanksExalted,
  };

  /// Quality options
  static const itemQualityOptions = {
    0: FoxyGameItemMessages.quality0, // Poor
    1: FoxyGameItemMessages.quality1, // Common
    2: FoxyGameItemMessages.quality2, // Uncommon
    3: FoxyGameItemMessages.quality3, // Rare
    4: FoxyGameItemMessages.quality4, // Epic
    5: FoxyGameItemMessages.quality5, // Legendary
    6: FoxyGameItemMessages.quality6, // Artifact
    7: FoxyGameItemMessages.quality7, // Heirloom
  };

  /// Item class options (`item_template.class`)
  static const itemClassOptions = <int, FoxyMessage>{
    0: FoxyGameItemMessages.enumsConsumable,
    1: FoxyGameItemMessages.enumsItemClassOptionsValue1,
    2: FoxyGameItemMessages.enumsItemClassOptionsValue2,
    3: FoxyGameItemMessages.enumsItemClassOptionsValue3,
    4: FoxyGameItemMessages.enumsItemClassOptionsValue4,
    5: FoxyGameItemMessages.enumsReagent,
    6: FoxyGameItemMessages.enumsItemClassOptionsValue6,
    7: FoxyGameItemMessages.enumsTradeGoods,
    8: FoxyGameItemMessages.enumsGeneric,
    9: FoxyGameItemMessages.enumsItemClassOptionsValue9,
    10: FoxyGameItemMessages.enumsCurrency,
    11: FoxyGameItemMessages.enumsQuiver,
    12: FoxyGameItemMessages.enumsItemClassOptionsValue12,
    13: FoxyGameItemMessages.enumsKey,
    14: FoxyGameItemMessages.enumsPermanent,
    15: FoxyGameItemMessages.enumsMisc,
    16: FoxyGameItemMessages.enumsItemClassOptionsValue16,
  };

  /// Inventory-slot options (`item_template.InventoryType`)
  static const itemInventoryTypeOptions = <int, FoxyMessage>{
    0: FoxyGameItemMessages.enumsOther,
    1: FoxyGameItemMessages.enumsItemInventoryTypeOptionsValue1,
    2: FoxyGameItemMessages.enumsItemInventoryTypeOptionsValue2,
    3: FoxyGameItemMessages.enumsItemInventoryTypeOptionsValue3,
    4: FoxyGameItemMessages.enumsItemInventoryTypeOptionsValue4,
    5: FoxyGameItemMessages.enumsItemInventoryTypeOptionsValue5,
    6: FoxyGameItemMessages.enumsItemInventoryTypeOptionsValue6,
    7: FoxyGameItemMessages.enumsItemInventoryTypeOptionsValue7,
    8: FoxyGameItemMessages.enumsItemInventoryTypeOptionsValue8,
    9: FoxyGameItemMessages.enumsItemInventoryTypeOptionsValue9,
    10: FoxyGameItemMessages.enumsItemInventoryTypeOptionsValue10,
    11: FoxyGameItemMessages.enumsItemInventoryTypeOptionsValue11,
    12: FoxyGameItemMessages.enumsItemInventoryTypeOptionsValue12,
    13: FoxyGameItemMessages.enumsItemInventoryTypeOptionsValue13,
    14: FoxyGameItemMessages.enumsItemInventoryTypeOptionsValue14,
    15: FoxyGameItemMessages.enumsItemInventoryTypeOptionsValue15,
    16: FoxyGameItemMessages.enumsItemInventoryTypeOptionsValue16,
    17: FoxyGameItemMessages.enumsItemInventoryTypeOptionsValue17,
    18: FoxyGameItemMessages.enumsBag,
    19: FoxyGameItemMessages.enumsGossipOptionIconsValue8,
    20: FoxyGameItemMessages.enumsItemInventoryTypeOptionsValue20,
    21: FoxyGameItemMessages.enumsItemInventoryTypeOptionsValue21,
    22: FoxyGameItemMessages.enumsItemInventoryTypeOptionsValue22,
    23: FoxyGameItemMessages.enumsItemInventoryTypeOptionsValue23,
    24: FoxyGameItemMessages.enumsItemClassOptionsValue6,
    25: FoxyGameItemMessages.enumsThrown,
    26: FoxyGameItemMessages.enumsItemInventoryTypeOptionsValue26,
    27: FoxyGameItemMessages.enumsQuiver,
    28: FoxyGameItemMessages.enumsItemInventoryTypeOptionsValue28,
  };

  /// Material options
  static const itemMaterialOptions = {
    -1: FoxyGameItemMessages.enumsConsumable, // Consumable
    0: FoxyGameItemMessages.enumsItemMaterialOptionsValue0, // None
    1: FoxyGameItemMessages.enumsItemMaterialOptionsValue1, // Metal
    2: FoxyGameItemMessages.enumsItemMaterialOptionsValue2, // Wood
    3: FoxyGameItemMessages.enumsItemMaterialOptionsValue3, // Liquid
    4: FoxyGameItemMessages.enumsItemMaterialOptionsValue4, // Jewelry
    5: FoxyGameItemMessages.enumsMail, // Mail
    6: FoxyGameItemMessages.enumsPlate, // Plate
    7: FoxyGameItemMessages.enumsCloth, // Cloth
    8: FoxyGameItemMessages.enumsLeather, // Leather
  };

  static const itemAmmoTypeOptions = {
    0: FoxyGameGlossaryMessages.commonNone,
    2: FoxyGameItemMessages.enumsArrow,
    3: FoxyGameItemMessages.enumsBullet,
  };

  /// PageTextMaterial.dbc IDs (`0` = none).
  static const itemPageMaterialOptions = {
    0: FoxyGameGlossaryMessages.commonNone,
    1: FoxyGameItemMessages.enumsItemPageMaterialOptionsValue1,
    2: FoxyGameItemMessages.enumsItemPageMaterialOptionsValue2,
    3: FoxyGameItemMessages.enumsItemPageMaterialOptionsValue3,
    4: FoxyGameItemMessages.enumsItemPageMaterialOptionsValue4,
    5: FoxyGameItemMessages.enumsItemPageMaterialOptionsValue5,
    6: FoxyGameItemMessages.enumsItemPageMaterialOptionsValue6,
    7: FoxyGameItemMessages.enumsItemPageMaterialOptionsValue7,
  };

  /// FoodType options
  static const itemFoodTypeOptions = {
    0: FoxyGameGlossaryMessages.commonNone, // None
    1: FoxyGameItemMessages.enumsItemFoodTypeOptionsValue1, // Meat
    2: FoxyGameItemMessages.enumsItemFoodTypeOptionsValue2, // Fish
    3: FoxyGameItemMessages.enumsItemFoodTypeOptionsValue3, // Cheese
    4: FoxyGameItemMessages.enumsItemFoodTypeOptionsValue4, // Bread
    5: FoxyGameItemMessages.enumsItemFoodTypeOptionsValue5, // Fungus
    6: FoxyGameItemMessages.enumsItemFoodTypeOptionsValue6, // Fruit
    7: FoxyGameItemMessages.enumsItemFoodTypeOptionsValue7, // Raw Meat
    8: FoxyGameItemMessages.enumsItemFoodTypeOptionsValue8, // Raw Fish
  };

  /// Bonding type options
  static const itemBondingOptions = {
    0: FoxyGameItemMessages.enumsItemBondingOptionsValue0, // No Bind
    1: FoxyGameItemMessages.enumsItemBondingOptionsValue1, // Bind on Pickup
    2: FoxyGameItemMessages.enumsItemBondingOptionsValue2, // Bind on Equip
    3: FoxyGameItemMessages.enumsItemBondingOptionsValue3, // Bind on Use
    4: FoxyGameItemMessages.enumsItemBondingOptionsValue4, // Quest Item
    5: FoxyGameItemMessages.enumsItemBondingOptionsValue5, // Quest Item 1
  };

  static Map<int, FoxyMessage> spellTriggers({
    required bool learning,
    required bool secondSlot,
  }) {
    if (!learning) return _ordinarySpellTriggers;
    return secondSlot ? _learnSpellTrigger : {0: _ordinarySpellTriggers[0]!};
  }
}

// Source: AzerothCore SharedDefines.h, ItemDefines.h
