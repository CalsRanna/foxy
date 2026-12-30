// Item Template enum constant definitions

import 'package:foxy_i18n/message.dart';

abstract final class ItemEnums {
  /// StatType options
  static const itemStatTypeOptions = {
    0: FoxyGameItemMessages.enumsItemStatTypeOptionsValue0, // Mana
    1: FoxyGameItemMessages.enumsConditionTypeOptionsValue37, // Health
    2: FoxyGameItemMessages.enumsItemStatTypeOptionsValue2,
    3: FoxyGameItemMessages.enumsItemStatTypeOptionsValue3, // Agility
    4: FoxyGameItemMessages.enumsItemStatTypeOptionsValue4, // Strength
    5: FoxyGameItemMessages.enumsItemStatTypeOptionsValue5, // Intellect
    6: FoxyGameItemMessages.enumsItemStatTypeOptionsValue6, // Spirit
    7: FoxyGameItemMessages.enumsItemStatTypeOptionsValue7, // Stamina
    8: FoxyGameItemMessages.enumsItemStatTypeOptionsValue2,
    9: FoxyGameItemMessages.enumsItemStatTypeOptionsValue2,
    10: FoxyGameItemMessages.enumsItemStatTypeOptionsValue2,
    11: FoxyGameItemMessages.enumsItemStatTypeOptionsValue2,
    12: FoxyGameItemMessages
        .enumsItemStatTypeOptionsValue12, // Defense Skill Rating
    13: FoxyGameItemMessages.enumsItemStatTypeOptionsValue13, // Dodge Rating
    14: FoxyGameItemMessages.enumsItemStatTypeOptionsValue14, // Parry Rating
    15: FoxyGameItemMessages.enumsItemStatTypeOptionsValue15, // Block Rating
    16: FoxyGameItemMessages
        .enumsItemStatTypeOptionsValue16, // Melee Hit Rating
    17: FoxyGameItemMessages
        .enumsItemStatTypeOptionsValue17, // Ranged Hit Rating
    18: FoxyGameItemMessages
        .enumsItemStatTypeOptionsValue18, // Spell Hit Rating
    19: FoxyGameItemMessages
        .enumsItemStatTypeOptionsValue19, // Melee Crit Rating
    20: FoxyGameItemMessages
        .enumsItemStatTypeOptionsValue20, // Ranged Crit Rating
    21: FoxyGameItemMessages
        .enumsItemStatTypeOptionsValue21, // Spell Crit Rating
    22: FoxyGameItemMessages
        .enumsItemStatTypeOptionsValue22, // Melee Hit Taken Rating
    23: FoxyGameItemMessages
        .enumsItemStatTypeOptionsValue23, // Ranged Hit Taken Rating
    24: FoxyGameItemMessages
        .enumsItemStatTypeOptionsValue24, // Spell Hit Taken Rating
    25: FoxyGameItemMessages
        .enumsItemStatTypeOptionsValue25, // Melee Crit Taken Rating
    26: FoxyGameItemMessages
        .enumsItemStatTypeOptionsValue26, // Ranged Crit Taken Rating
    27: FoxyGameItemMessages
        .enumsItemStatTypeOptionsValue27, // Spell Crit Taken Rating
    28: FoxyGameItemMessages
        .enumsItemStatTypeOptionsValue28, // Melee Haste Rating
    29: FoxyGameItemMessages
        .enumsItemStatTypeOptionsValue29, // Ranged Haste Rating
    30: FoxyGameItemMessages
        .enumsItemStatTypeOptionsValue30, // Spell Haste Rating
    31: FoxyGameItemMessages.enumsItemStatTypeOptionsValue31, // Hit Rating
    32: FoxyGameItemMessages.enumsItemStatTypeOptionsValue32, // Crit Rating
    33: FoxyGameItemMessages
        .enumsItemStatTypeOptionsValue33, // Hit Taken Rating
    34: FoxyGameItemMessages
        .enumsItemStatTypeOptionsValue34, // Crit Taken Rating
    35: FoxyGameItemMessages
        .enumsItemStatTypeOptionsValue35, // Resilience Rating
    36: FoxyGameItemMessages.enumsItemStatTypeOptionsValue36, // Haste Rating
    37: FoxyGameItemMessages.enumsItemStatTypeOptionsValue37, // Expertise
    38: FoxyGameItemMessages.enumsItemStatTypeOptionsValue38, // Attack Power
    39: FoxyGameItemMessages
        .enumsItemStatTypeOptionsValue39, // Ranged Attack Power
    40: FoxyGameItemMessages
        .enumsItemStatTypeOptionsValue40, // Feral Attack Power, not in 3.3.5a
    41: FoxyGameItemMessages
        .enumsItemStatTypeOptionsValue41, // Spell Healing Done, deprecated
    42: FoxyGameItemMessages
        .enumsItemStatTypeOptionsValue42, // Spell Damage Done, deprecated
    43: FoxyGameItemMessages
        .enumsItemStatTypeOptionsValue43, // Mana Regeneration
    44: FoxyGameItemMessages
        .enumsItemStatTypeOptionsValue44, // Armor Penetration
    45: FoxyGameItemMessages.enumsItemStatTypeOptionsValue45, // Spell Power
    46: FoxyGameItemMessages
        .enumsItemStatTypeOptionsValue46, // Health Regeneration
    47: FoxyGameItemMessages
        .enumsItemStatTypeOptionsValue47, // Spell Penetration
    48: FoxyGameItemMessages.enumsItemStatTypeOptionsValue48, // Block Value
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
    0: FoxyGameItemMessages.enumsConditionErrorTypeOptionsValue0, // None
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
    0: FoxyGameItemMessages.enumsConditionReputationRankFlagsValue1,
    1: FoxyGameItemMessages.enumsConditionReputationRankFlagsValue2,
    2: FoxyGameItemMessages.enumsConditionReputationRankFlagsValue4,
    3: FoxyGameItemMessages.enumsConditionReputationRankFlagsValue8,
    4: FoxyGameItemMessages.enumsConditionReputationRankFlagsValue16,
    5: FoxyGameItemMessages.enumsConditionReputationRankFlagsValue32,
    6: FoxyGameItemMessages.enumsConditionReputationRankFlagsValue64,
    7: FoxyGameItemMessages.enumsConditionReputationRankFlagsValue128,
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
    0: FoxyGameItemMessages.enumsConditionErrorTypeOptionsValue0,
    2: FoxyGameItemMessages.enumsArrow,
    3: FoxyGameItemMessages.enumsBullet,
  };

  /// PageTextMaterial.dbc IDs (`0` = none).
  static const itemPageMaterialOptions = {
    0: FoxyGameItemMessages.enumsConditionErrorTypeOptionsValue0,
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
    0: FoxyGameItemMessages.enumsConditionErrorTypeOptionsValue0, // None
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
