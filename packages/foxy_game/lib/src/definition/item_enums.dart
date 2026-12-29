// Item Template enum constant definitions

import 'package:foxy_i18n/message.dart';

abstract final class ItemEnums {
  /// StatType options
  static const itemStatTypeOptions = {
    0: FoxyMsg.gameItemEnumsItemStatTypeOptionsValue0, // Mana
    1: FoxyMsg.gameItemEnumsConditionTypeOptionsValue37, // Health
    2: FoxyMsg.gameItemEnumsItemStatTypeOptionsValue2,
    3: FoxyMsg.gameItemEnumsItemStatTypeOptionsValue3, // Agility
    4: FoxyMsg.gameItemEnumsItemStatTypeOptionsValue4, // Strength
    5: FoxyMsg.gameItemEnumsItemStatTypeOptionsValue5, // Intellect
    6: FoxyMsg.gameItemEnumsItemStatTypeOptionsValue6, // Spirit
    7: FoxyMsg.gameItemEnumsItemStatTypeOptionsValue7, // Stamina
    8: FoxyMsg.gameItemEnumsItemStatTypeOptionsValue2,
    9: FoxyMsg.gameItemEnumsItemStatTypeOptionsValue2,
    10: FoxyMsg.gameItemEnumsItemStatTypeOptionsValue2,
    11: FoxyMsg.gameItemEnumsItemStatTypeOptionsValue2,
    12: FoxyMsg.gameItemEnumsItemStatTypeOptionsValue12, // Defense Skill Rating
    13: FoxyMsg.gameItemEnumsItemStatTypeOptionsValue13, // Dodge Rating
    14: FoxyMsg.gameItemEnumsItemStatTypeOptionsValue14, // Parry Rating
    15: FoxyMsg.gameItemEnumsItemStatTypeOptionsValue15, // Block Rating
    16: FoxyMsg.gameItemEnumsItemStatTypeOptionsValue16, // Melee Hit Rating
    17: FoxyMsg.gameItemEnumsItemStatTypeOptionsValue17, // Ranged Hit Rating
    18: FoxyMsg.gameItemEnumsItemStatTypeOptionsValue18, // Spell Hit Rating
    19: FoxyMsg.gameItemEnumsItemStatTypeOptionsValue19, // Melee Crit Rating
    20: FoxyMsg.gameItemEnumsItemStatTypeOptionsValue20, // Ranged Crit Rating
    21: FoxyMsg.gameItemEnumsItemStatTypeOptionsValue21, // Spell Crit Rating
    22: FoxyMsg
        .gameItemEnumsItemStatTypeOptionsValue22, // Melee Hit Taken Rating
    23: FoxyMsg
        .gameItemEnumsItemStatTypeOptionsValue23, // Ranged Hit Taken Rating
    24: FoxyMsg
        .gameItemEnumsItemStatTypeOptionsValue24, // Spell Hit Taken Rating
    25: FoxyMsg
        .gameItemEnumsItemStatTypeOptionsValue25, // Melee Crit Taken Rating
    26: FoxyMsg
        .gameItemEnumsItemStatTypeOptionsValue26, // Ranged Crit Taken Rating
    27: FoxyMsg
        .gameItemEnumsItemStatTypeOptionsValue27, // Spell Crit Taken Rating
    28: FoxyMsg.gameItemEnumsItemStatTypeOptionsValue28, // Melee Haste Rating
    29: FoxyMsg.gameItemEnumsItemStatTypeOptionsValue29, // Ranged Haste Rating
    30: FoxyMsg.gameItemEnumsItemStatTypeOptionsValue30, // Spell Haste Rating
    31: FoxyMsg.gameItemEnumsItemStatTypeOptionsValue31, // Hit Rating
    32: FoxyMsg.gameItemEnumsItemStatTypeOptionsValue32, // Crit Rating
    33: FoxyMsg.gameItemEnumsItemStatTypeOptionsValue33, // Hit Taken Rating
    34: FoxyMsg.gameItemEnumsItemStatTypeOptionsValue34, // Crit Taken Rating
    35: FoxyMsg.gameItemEnumsItemStatTypeOptionsValue35, // Resilience Rating
    36: FoxyMsg.gameItemEnumsItemStatTypeOptionsValue36, // Haste Rating
    37: FoxyMsg.gameItemEnumsItemStatTypeOptionsValue37, // Expertise
    38: FoxyMsg.gameItemEnumsItemStatTypeOptionsValue38, // Attack Power
    39: FoxyMsg.gameItemEnumsItemStatTypeOptionsValue39, // Ranged Attack Power
    40: FoxyMsg.gameItemEnumsItemStatTypeOptionsValue40, // Feral Attack Power, not in 3.3.5a
    41: FoxyMsg.gameItemEnumsItemStatTypeOptionsValue41, // Spell Healing Done, deprecated
    42: FoxyMsg.gameItemEnumsItemStatTypeOptionsValue42, // Spell Damage Done, deprecated
    43: FoxyMsg.gameItemEnumsItemStatTypeOptionsValue43, // Mana Regeneration
    44: FoxyMsg.gameItemEnumsItemStatTypeOptionsValue44, // Armor Penetration
    45: FoxyMsg.gameItemEnumsItemStatTypeOptionsValue45, // Spell Power
    46: FoxyMsg.gameItemEnumsItemStatTypeOptionsValue46, // Health Regeneration
    47: FoxyMsg.gameItemEnumsItemStatTypeOptionsValue47, // Spell Penetration
    48: FoxyMsg.gameItemEnumsItemStatTypeOptionsValue48, // Block Value
  };

  /// ObjectMgr::LoadItemTemplates selects the special learning format by slot one.
  static const learningSpellIds = {483, 55884};

  static const _ordinarySpellTriggers = {
    0: FoxyMsg.gameItemEnumsOrdinarySpellTriggersValue0, // Use
    1: FoxyMsg.gameItemEnumsOrdinarySpellTriggersValue1, // Equip
    2: FoxyMsg.gameItemEnumsOrdinarySpellTriggersValue2, // Chance on Hit
    4: FoxyMsg.gameItemEnumsOrdinarySpellTriggersValue4, // Soul Stone
    5: FoxyMsg.gameItemEnumsOrdinarySpellTriggersValue5, // Use No Delay
  };

  static const _learnSpellTrigger = {
    6: FoxyMsg.gameItemEnumsLearnSpellTriggerValue6,
  };
  static const itemSpellTriggerOptions = {
    ..._ordinarySpellTriggers,
    ..._learnSpellTrigger,
  };

  /// Sheath options (SharedDefines.h `MAX_SHEATHETYPE = 8`, 0..7)
  static const itemSheathOptions = {
    0: FoxyMsg.gameItemEnumsConditionErrorTypeOptionsValue0, // None
    1: FoxyMsg.gameItemEnumsItemSheathOptionsValue1, // Two-Hand
    2: FoxyMsg.gameItemEnumsItemSheathOptionsValue2, // Staff
    3: FoxyMsg.gameItemEnumsItemSheathOptionsValue3, // One-Hand
    4: FoxyMsg.gameItemEnumsItemSheathOptionsValue4, // Shield
    5: FoxyMsg.gameItemEnumsItemSheathOptionsValue5, // Enchanting Rod
    6: FoxyMsg
        .gameItemEnumsItemSheathOptionsValue6, // Deprecated one-hand sheath
    7: FoxyMsg.gameItemEnumsItemSheathOptionsValue7, // Fist weapon / held in off-hand / tools
  };

  /// AzerothCore reputation rank, where `MAX_REPUTATION_RANK` is 8.
  static const itemReputationRankOptions = {
    0: FoxyMsg.gameItemEnumsConditionReputationRankFlagsValue1,
    1: FoxyMsg.gameItemEnumsConditionReputationRankFlagsValue2,
    2: FoxyMsg.gameItemEnumsConditionReputationRankFlagsValue4,
    3: FoxyMsg.gameItemEnumsConditionReputationRankFlagsValue8,
    4: FoxyMsg.gameItemEnumsConditionReputationRankFlagsValue16,
    5: FoxyMsg.gameItemEnumsConditionReputationRankFlagsValue32,
    6: FoxyMsg.gameItemEnumsConditionReputationRankFlagsValue64,
    7: FoxyMsg.gameItemEnumsConditionReputationRankFlagsValue128,
  };

  /// Quality options
  static const itemQualityOptions = {
    0: FoxyMsg.gameItemQuality0, // Poor
    1: FoxyMsg.gameItemQuality1, // Common
    2: FoxyMsg.gameItemQuality2, // Uncommon
    3: FoxyMsg.gameItemQuality3, // Rare
    4: FoxyMsg.gameItemQuality4, // Epic
    5: FoxyMsg.gameItemQuality5, // Legendary
    6: FoxyMsg.gameItemQuality6, // Artifact
    7: FoxyMsg.gameItemQuality7, // Heirloom
  };

  /// Item class options (`item_template.class`)
  static const itemClassOptions = <int, FoxyMessage>{
    0: FoxyMsg.gameItemEnumsConsumable,
    1: FoxyMsg.gameItemEnumsItemClassOptionsValue1,
    2: FoxyMsg.gameItemEnumsItemClassOptionsValue2,
    3: FoxyMsg.gameItemEnumsItemClassOptionsValue3,
    4: FoxyMsg.gameItemEnumsItemClassOptionsValue4,
    5: FoxyMsg.gameItemEnumsReagent,
    6: FoxyMsg.gameItemEnumsItemClassOptionsValue6,
    7: FoxyMsg.gameItemEnumsTradeGoods,
    8: FoxyMsg.gameItemEnumsGeneric,
    9: FoxyMsg.gameItemEnumsItemClassOptionsValue9,
    10: FoxyMsg.gameItemEnumsCurrency,
    11: FoxyMsg.gameItemEnumsQuiver,
    12: FoxyMsg.gameItemEnumsNpcFlagOptionsValue2,
    13: FoxyMsg.gameItemEnumsKey,
    14: FoxyMsg.gameItemEnumsPermanent,
    15: FoxyMsg.gameItemEnumsMisc,
    16: FoxyMsg.gameItemEnumsItemClassOptionsValue16,
  };

  /// Inventory-slot options (`item_template.InventoryType`)
  static const itemInventoryTypeOptions = <int, FoxyMessage>{
    0: FoxyMsg.gameItemEnumsOther,
    1: FoxyMsg.gameItemEnumsItemInventoryTypeOptionsValue1,
    2: FoxyMsg.gameItemEnumsItemInventoryTypeOptionsValue2,
    3: FoxyMsg.gameItemEnumsItemInventoryTypeOptionsValue3,
    4: FoxyMsg.gameItemEnumsItemInventoryTypeOptionsValue4,
    5: FoxyMsg.gameItemEnumsItemInventoryTypeOptionsValue5,
    6: FoxyMsg.gameItemEnumsItemInventoryTypeOptionsValue6,
    7: FoxyMsg.gameItemEnumsItemInventoryTypeOptionsValue7,
    8: FoxyMsg.gameItemEnumsItemInventoryTypeOptionsValue8,
    9: FoxyMsg.gameItemEnumsItemInventoryTypeOptionsValue9,
    10: FoxyMsg.gameItemEnumsItemInventoryTypeOptionsValue10,
    11: FoxyMsg.gameItemEnumsItemInventoryTypeOptionsValue11,
    12: FoxyMsg.gameItemEnumsItemInventoryTypeOptionsValue12,
    13: FoxyMsg.gameItemEnumsItemInventoryTypeOptionsValue13,
    14: FoxyMsg.gameItemEnumsItemInventoryTypeOptionsValue14,
    15: FoxyMsg.gameItemEnumsItemInventoryTypeOptionsValue15,
    16: FoxyMsg.gameItemEnumsItemInventoryTypeOptionsValue16,
    17: FoxyMsg.gameItemEnumsItemInventoryTypeOptionsValue17,
    18: FoxyMsg.gameItemEnumsBag,
    19: FoxyMsg.gameItemEnumsGossipOptionIconsValue8,
    20: FoxyMsg.gameItemEnumsItemInventoryTypeOptionsValue20,
    21: FoxyMsg.gameItemEnumsItemInventoryTypeOptionsValue21,
    22: FoxyMsg.gameItemEnumsItemInventoryTypeOptionsValue22,
    23: FoxyMsg.gameItemEnumsItemInventoryTypeOptionsValue23,
    24: FoxyMsg.gameItemEnumsItemClassOptionsValue6,
    25: FoxyMsg.gameItemEnumsThrown,
    26: FoxyMsg.gameItemEnumsItemInventoryTypeOptionsValue26,
    27: FoxyMsg.gameItemEnumsQuiver,
    28: FoxyMsg.gameItemEnumsItemInventoryTypeOptionsValue28,
  };

  /// Material options
  static const itemMaterialOptions = {
    -1: FoxyMsg.gameItemEnumsConsumable, // Consumable
    0: FoxyMsg.gameItemEnumsItemMaterialOptionsValue0, // None
    1: FoxyMsg.gameItemEnumsItemMaterialOptionsValue1, // Metal
    2: FoxyMsg.gameItemEnumsItemMaterialOptionsValue2, // Wood
    3: FoxyMsg.gameItemEnumsItemMaterialOptionsValue3, // Liquid
    4: FoxyMsg.gameItemEnumsItemMaterialOptionsValue4, // Jewelry
    5: FoxyMsg.gameItemEnumsMail, // Mail
    6: FoxyMsg.gameItemEnumsPlate, // Plate
    7: FoxyMsg.gameItemEnumsCloth, // Cloth
    8: FoxyMsg.gameItemEnumsLeather, // Leather
  };

  static const itemAmmoTypeOptions = {
    0: FoxyMsg.gameItemEnumsConditionErrorTypeOptionsValue0,
    2: FoxyMsg.gameItemEnumsArrow,
    3: FoxyMsg.gameItemEnumsBullet,
  };

  /// PageTextMaterial.dbc IDs (`0` = none).
  static const itemPageMaterialOptions = {
    0: FoxyMsg.gameItemEnumsConditionErrorTypeOptionsValue0,
    1: FoxyMsg.gameItemEnumsItemPageMaterialOptionsValue1,
    2: FoxyMsg.gameItemEnumsItemPageMaterialOptionsValue2,
    3: FoxyMsg.gameItemEnumsItemPageMaterialOptionsValue3,
    4: FoxyMsg.gameItemEnumsItemPageMaterialOptionsValue4,
    5: FoxyMsg.gameItemEnumsItemPageMaterialOptionsValue5,
    6: FoxyMsg.gameItemEnumsItemPageMaterialOptionsValue6,
    7: FoxyMsg.gameItemEnumsItemPageMaterialOptionsValue7,
  };

  /// FoodType options
  static const itemFoodTypeOptions = {
    0: FoxyMsg.gameItemEnumsConditionErrorTypeOptionsValue0, // None
    1: FoxyMsg.gameItemEnumsItemFoodTypeOptionsValue1, // Meat
    2: FoxyMsg.gameItemEnumsItemFoodTypeOptionsValue2, // Fish
    3: FoxyMsg.gameItemEnumsItemFoodTypeOptionsValue3, // Cheese
    4: FoxyMsg.gameItemEnumsItemFoodTypeOptionsValue4, // Bread
    5: FoxyMsg.gameItemEnumsItemFoodTypeOptionsValue5, // Fungus
    6: FoxyMsg.gameItemEnumsItemFoodTypeOptionsValue6, // Fruit
    7: FoxyMsg.gameItemEnumsItemFoodTypeOptionsValue7, // Raw Meat
    8: FoxyMsg.gameItemEnumsItemFoodTypeOptionsValue8, // Raw Fish
  };

  /// Bonding type options
  static const itemBondingOptions = {
    0: FoxyMsg.gameItemEnumsItemBondingOptionsValue0, // No Bind
    1: FoxyMsg.gameItemEnumsItemBondingOptionsValue1, // Bind on Pickup
    2: FoxyMsg.gameItemEnumsItemBondingOptionsValue2, // Bind on Equip
    3: FoxyMsg.gameItemEnumsItemBondingOptionsValue3, // Bind on Use
    4: FoxyMsg.gameItemEnumsItemBondingOptionsValue4, // Quest Item
    5: FoxyMsg.gameItemEnumsItemBondingOptionsValue5, // Quest Item 1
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
