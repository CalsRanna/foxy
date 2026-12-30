// Item Template enum constant definitions

import 'package:foxy_i18n/message.dart';

abstract final class ItemEnums {
  /// StatType options
  static const itemStatTypeOptions = {
    0: FoxyConstMessages.gameItemEnumsItemStatTypeOptionsValue0, // Mana
    1: FoxyConstMessages.gameItemEnumsConditionTypeOptionsValue37, // Health
    2: FoxyConstMessages.gameItemEnumsItemStatTypeOptionsValue2,
    3: FoxyConstMessages.gameItemEnumsItemStatTypeOptionsValue3, // Agility
    4: FoxyConstMessages.gameItemEnumsItemStatTypeOptionsValue4, // Strength
    5: FoxyConstMessages.gameItemEnumsItemStatTypeOptionsValue5, // Intellect
    6: FoxyConstMessages.gameItemEnumsItemStatTypeOptionsValue6, // Spirit
    7: FoxyConstMessages.gameItemEnumsItemStatTypeOptionsValue7, // Stamina
    8: FoxyConstMessages.gameItemEnumsItemStatTypeOptionsValue2,
    9: FoxyConstMessages.gameItemEnumsItemStatTypeOptionsValue2,
    10: FoxyConstMessages.gameItemEnumsItemStatTypeOptionsValue2,
    11: FoxyConstMessages.gameItemEnumsItemStatTypeOptionsValue2,
    12: FoxyConstMessages
        .gameItemEnumsItemStatTypeOptionsValue12, // Defense Skill Rating
    13: FoxyConstMessages
        .gameItemEnumsItemStatTypeOptionsValue13, // Dodge Rating
    14: FoxyConstMessages
        .gameItemEnumsItemStatTypeOptionsValue14, // Parry Rating
    15: FoxyConstMessages
        .gameItemEnumsItemStatTypeOptionsValue15, // Block Rating
    16: FoxyConstMessages
        .gameItemEnumsItemStatTypeOptionsValue16, // Melee Hit Rating
    17: FoxyConstMessages
        .gameItemEnumsItemStatTypeOptionsValue17, // Ranged Hit Rating
    18: FoxyConstMessages
        .gameItemEnumsItemStatTypeOptionsValue18, // Spell Hit Rating
    19: FoxyConstMessages
        .gameItemEnumsItemStatTypeOptionsValue19, // Melee Crit Rating
    20: FoxyConstMessages
        .gameItemEnumsItemStatTypeOptionsValue20, // Ranged Crit Rating
    21: FoxyConstMessages
        .gameItemEnumsItemStatTypeOptionsValue21, // Spell Crit Rating
    22: FoxyConstMessages
        .gameItemEnumsItemStatTypeOptionsValue22, // Melee Hit Taken Rating
    23: FoxyConstMessages
        .gameItemEnumsItemStatTypeOptionsValue23, // Ranged Hit Taken Rating
    24: FoxyConstMessages
        .gameItemEnumsItemStatTypeOptionsValue24, // Spell Hit Taken Rating
    25: FoxyConstMessages
        .gameItemEnumsItemStatTypeOptionsValue25, // Melee Crit Taken Rating
    26: FoxyConstMessages
        .gameItemEnumsItemStatTypeOptionsValue26, // Ranged Crit Taken Rating
    27: FoxyConstMessages
        .gameItemEnumsItemStatTypeOptionsValue27, // Spell Crit Taken Rating
    28: FoxyConstMessages
        .gameItemEnumsItemStatTypeOptionsValue28, // Melee Haste Rating
    29: FoxyConstMessages
        .gameItemEnumsItemStatTypeOptionsValue29, // Ranged Haste Rating
    30: FoxyConstMessages
        .gameItemEnumsItemStatTypeOptionsValue30, // Spell Haste Rating
    31: FoxyConstMessages.gameItemEnumsItemStatTypeOptionsValue31, // Hit Rating
    32: FoxyConstMessages
        .gameItemEnumsItemStatTypeOptionsValue32, // Crit Rating
    33: FoxyConstMessages
        .gameItemEnumsItemStatTypeOptionsValue33, // Hit Taken Rating
    34: FoxyConstMessages
        .gameItemEnumsItemStatTypeOptionsValue34, // Crit Taken Rating
    35: FoxyConstMessages
        .gameItemEnumsItemStatTypeOptionsValue35, // Resilience Rating
    36: FoxyConstMessages
        .gameItemEnumsItemStatTypeOptionsValue36, // Haste Rating
    37: FoxyConstMessages.gameItemEnumsItemStatTypeOptionsValue37, // Expertise
    38: FoxyConstMessages
        .gameItemEnumsItemStatTypeOptionsValue38, // Attack Power
    39: FoxyConstMessages
        .gameItemEnumsItemStatTypeOptionsValue39, // Ranged Attack Power
    40: FoxyConstMessages.gameItemEnumsItemStatTypeOptionsValue40, // Feral Attack Power, not in 3.3.5a
    41: FoxyConstMessages.gameItemEnumsItemStatTypeOptionsValue41, // Spell Healing Done, deprecated
    42: FoxyConstMessages.gameItemEnumsItemStatTypeOptionsValue42, // Spell Damage Done, deprecated
    43: FoxyConstMessages
        .gameItemEnumsItemStatTypeOptionsValue43, // Mana Regeneration
    44: FoxyConstMessages
        .gameItemEnumsItemStatTypeOptionsValue44, // Armor Penetration
    45: FoxyConstMessages
        .gameItemEnumsItemStatTypeOptionsValue45, // Spell Power
    46: FoxyConstMessages
        .gameItemEnumsItemStatTypeOptionsValue46, // Health Regeneration
    47: FoxyConstMessages
        .gameItemEnumsItemStatTypeOptionsValue47, // Spell Penetration
    48: FoxyConstMessages
        .gameItemEnumsItemStatTypeOptionsValue48, // Block Value
  };

  /// ObjectMgr::LoadItemTemplates selects the special learning format by slot one.
  static const learningSpellIds = {483, 55884};

  static const _ordinarySpellTriggers = {
    0: FoxyConstMessages.gameItemEnumsOrdinarySpellTriggersValue0, // Use
    1: FoxyConstMessages.gameItemEnumsOrdinarySpellTriggersValue1, // Equip
    2: FoxyConstMessages
        .gameItemEnumsOrdinarySpellTriggersValue2, // Chance on Hit
    4: FoxyConstMessages.gameItemEnumsOrdinarySpellTriggersValue4, // Soul Stone
    5: FoxyConstMessages
        .gameItemEnumsOrdinarySpellTriggersValue5, // Use No Delay
  };

  static const _learnSpellTrigger = {
    6: FoxyConstMessages.gameItemEnumsLearnSpellTriggerValue6,
  };
  static const itemSpellTriggerOptions = {
    ..._ordinarySpellTriggers,
    ..._learnSpellTrigger,
  };

  /// Sheath options (SharedDefines.h `MAX_SHEATHETYPE = 8`, 0..7)
  static const itemSheathOptions = {
    0: FoxyConstMessages.gameItemEnumsConditionErrorTypeOptionsValue0, // None
    1: FoxyConstMessages.gameItemEnumsItemSheathOptionsValue1, // Two-Hand
    2: FoxyConstMessages.gameItemEnumsItemSheathOptionsValue2, // Staff
    3: FoxyConstMessages.gameItemEnumsItemSheathOptionsValue3, // One-Hand
    4: FoxyConstMessages.gameItemEnumsItemSheathOptionsValue4, // Shield
    5: FoxyConstMessages.gameItemEnumsItemSheathOptionsValue5, // Enchanting Rod
    6: FoxyConstMessages
        .gameItemEnumsItemSheathOptionsValue6, // Deprecated one-hand sheath
    7: FoxyConstMessages.gameItemEnumsItemSheathOptionsValue7, // Fist weapon / held in off-hand / tools
  };

  /// AzerothCore reputation rank, where `MAX_REPUTATION_RANK` is 8.
  static const itemReputationRankOptions = {
    0: FoxyConstMessages.gameItemEnumsConditionReputationRankFlagsValue1,
    1: FoxyConstMessages.gameItemEnumsConditionReputationRankFlagsValue2,
    2: FoxyConstMessages.gameItemEnumsConditionReputationRankFlagsValue4,
    3: FoxyConstMessages.gameItemEnumsConditionReputationRankFlagsValue8,
    4: FoxyConstMessages.gameItemEnumsConditionReputationRankFlagsValue16,
    5: FoxyConstMessages.gameItemEnumsConditionReputationRankFlagsValue32,
    6: FoxyConstMessages.gameItemEnumsConditionReputationRankFlagsValue64,
    7: FoxyConstMessages.gameItemEnumsConditionReputationRankFlagsValue128,
  };

  /// Quality options
  static const itemQualityOptions = {
    0: FoxyConstMessages.gameItemQuality0, // Poor
    1: FoxyConstMessages.gameItemQuality1, // Common
    2: FoxyConstMessages.gameItemQuality2, // Uncommon
    3: FoxyConstMessages.gameItemQuality3, // Rare
    4: FoxyConstMessages.gameItemQuality4, // Epic
    5: FoxyConstMessages.gameItemQuality5, // Legendary
    6: FoxyConstMessages.gameItemQuality6, // Artifact
    7: FoxyConstMessages.gameItemQuality7, // Heirloom
  };

  /// Item class options (`item_template.class`)
  static const itemClassOptions = <int, FoxyMessage>{
    0: FoxyConstMessages.gameItemEnumsConsumable,
    1: FoxyConstMessages.gameItemEnumsItemClassOptionsValue1,
    2: FoxyConstMessages.gameItemEnumsItemClassOptionsValue2,
    3: FoxyConstMessages.gameItemEnumsItemClassOptionsValue3,
    4: FoxyConstMessages.gameItemEnumsItemClassOptionsValue4,
    5: FoxyConstMessages.gameItemEnumsReagent,
    6: FoxyConstMessages.gameItemEnumsItemClassOptionsValue6,
    7: FoxyConstMessages.gameItemEnumsTradeGoods,
    8: FoxyConstMessages.gameItemEnumsGeneric,
    9: FoxyConstMessages.gameItemEnumsItemClassOptionsValue9,
    10: FoxyConstMessages.gameItemEnumsCurrency,
    11: FoxyConstMessages.gameItemEnumsQuiver,
    12: FoxyConstMessages.gameItemEnumsNpcFlagOptionsValue2,
    13: FoxyConstMessages.gameItemEnumsKey,
    14: FoxyConstMessages.gameItemEnumsPermanent,
    15: FoxyConstMessages.gameItemEnumsMisc,
    16: FoxyConstMessages.gameItemEnumsItemClassOptionsValue16,
  };

  /// Inventory-slot options (`item_template.InventoryType`)
  static const itemInventoryTypeOptions = <int, FoxyMessage>{
    0: FoxyConstMessages.gameItemEnumsOther,
    1: FoxyConstMessages.gameItemEnumsItemInventoryTypeOptionsValue1,
    2: FoxyConstMessages.gameItemEnumsItemInventoryTypeOptionsValue2,
    3: FoxyConstMessages.gameItemEnumsItemInventoryTypeOptionsValue3,
    4: FoxyConstMessages.gameItemEnumsItemInventoryTypeOptionsValue4,
    5: FoxyConstMessages.gameItemEnumsItemInventoryTypeOptionsValue5,
    6: FoxyConstMessages.gameItemEnumsItemInventoryTypeOptionsValue6,
    7: FoxyConstMessages.gameItemEnumsItemInventoryTypeOptionsValue7,
    8: FoxyConstMessages.gameItemEnumsItemInventoryTypeOptionsValue8,
    9: FoxyConstMessages.gameItemEnumsItemInventoryTypeOptionsValue9,
    10: FoxyConstMessages.gameItemEnumsItemInventoryTypeOptionsValue10,
    11: FoxyConstMessages.gameItemEnumsItemInventoryTypeOptionsValue11,
    12: FoxyConstMessages.gameItemEnumsItemInventoryTypeOptionsValue12,
    13: FoxyConstMessages.gameItemEnumsItemInventoryTypeOptionsValue13,
    14: FoxyConstMessages.gameItemEnumsItemInventoryTypeOptionsValue14,
    15: FoxyConstMessages.gameItemEnumsItemInventoryTypeOptionsValue15,
    16: FoxyConstMessages.gameItemEnumsItemInventoryTypeOptionsValue16,
    17: FoxyConstMessages.gameItemEnumsItemInventoryTypeOptionsValue17,
    18: FoxyConstMessages.gameItemEnumsBag,
    19: FoxyConstMessages.gameItemEnumsGossipOptionIconsValue8,
    20: FoxyConstMessages.gameItemEnumsItemInventoryTypeOptionsValue20,
    21: FoxyConstMessages.gameItemEnumsItemInventoryTypeOptionsValue21,
    22: FoxyConstMessages.gameItemEnumsItemInventoryTypeOptionsValue22,
    23: FoxyConstMessages.gameItemEnumsItemInventoryTypeOptionsValue23,
    24: FoxyConstMessages.gameItemEnumsItemClassOptionsValue6,
    25: FoxyConstMessages.gameItemEnumsThrown,
    26: FoxyConstMessages.gameItemEnumsItemInventoryTypeOptionsValue26,
    27: FoxyConstMessages.gameItemEnumsQuiver,
    28: FoxyConstMessages.gameItemEnumsItemInventoryTypeOptionsValue28,
  };

  /// Material options
  static const itemMaterialOptions = {
    -1: FoxyConstMessages.gameItemEnumsConsumable, // Consumable
    0: FoxyConstMessages.gameItemEnumsItemMaterialOptionsValue0, // None
    1: FoxyConstMessages.gameItemEnumsItemMaterialOptionsValue1, // Metal
    2: FoxyConstMessages.gameItemEnumsItemMaterialOptionsValue2, // Wood
    3: FoxyConstMessages.gameItemEnumsItemMaterialOptionsValue3, // Liquid
    4: FoxyConstMessages.gameItemEnumsItemMaterialOptionsValue4, // Jewelry
    5: FoxyConstMessages.gameItemEnumsMail, // Mail
    6: FoxyConstMessages.gameItemEnumsPlate, // Plate
    7: FoxyConstMessages.gameItemEnumsCloth, // Cloth
    8: FoxyConstMessages.gameItemEnumsLeather, // Leather
  };

  static const itemAmmoTypeOptions = {
    0: FoxyConstMessages.gameItemEnumsConditionErrorTypeOptionsValue0,
    2: FoxyConstMessages.gameItemEnumsArrow,
    3: FoxyConstMessages.gameItemEnumsBullet,
  };

  /// PageTextMaterial.dbc IDs (`0` = none).
  static const itemPageMaterialOptions = {
    0: FoxyConstMessages.gameItemEnumsConditionErrorTypeOptionsValue0,
    1: FoxyConstMessages.gameItemEnumsItemPageMaterialOptionsValue1,
    2: FoxyConstMessages.gameItemEnumsItemPageMaterialOptionsValue2,
    3: FoxyConstMessages.gameItemEnumsItemPageMaterialOptionsValue3,
    4: FoxyConstMessages.gameItemEnumsItemPageMaterialOptionsValue4,
    5: FoxyConstMessages.gameItemEnumsItemPageMaterialOptionsValue5,
    6: FoxyConstMessages.gameItemEnumsItemPageMaterialOptionsValue6,
    7: FoxyConstMessages.gameItemEnumsItemPageMaterialOptionsValue7,
  };

  /// FoodType options
  static const itemFoodTypeOptions = {
    0: FoxyConstMessages.gameItemEnumsConditionErrorTypeOptionsValue0, // None
    1: FoxyConstMessages.gameItemEnumsItemFoodTypeOptionsValue1, // Meat
    2: FoxyConstMessages.gameItemEnumsItemFoodTypeOptionsValue2, // Fish
    3: FoxyConstMessages.gameItemEnumsItemFoodTypeOptionsValue3, // Cheese
    4: FoxyConstMessages.gameItemEnumsItemFoodTypeOptionsValue4, // Bread
    5: FoxyConstMessages.gameItemEnumsItemFoodTypeOptionsValue5, // Fungus
    6: FoxyConstMessages.gameItemEnumsItemFoodTypeOptionsValue6, // Fruit
    7: FoxyConstMessages.gameItemEnumsItemFoodTypeOptionsValue7, // Raw Meat
    8: FoxyConstMessages.gameItemEnumsItemFoodTypeOptionsValue8, // Raw Fish
  };

  /// Bonding type options
  static const itemBondingOptions = {
    0: FoxyConstMessages.gameItemEnumsItemBondingOptionsValue0, // No Bind
    1: FoxyConstMessages
        .gameItemEnumsItemBondingOptionsValue1, // Bind on Pickup
    2: FoxyConstMessages.gameItemEnumsItemBondingOptionsValue2, // Bind on Equip
    3: FoxyConstMessages.gameItemEnumsItemBondingOptionsValue3, // Bind on Use
    4: FoxyConstMessages.gameItemEnumsItemBondingOptionsValue4, // Quest Item
    5: FoxyConstMessages.gameItemEnumsItemBondingOptionsValue5, // Quest Item 1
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
