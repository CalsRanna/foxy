// Item Template enum constant definitions

import 'package:foxy_game/game_defaults.dart';

abstract final class ItemEnums {
  /// StatType options
  static const itemStatTypeOptions = {
    0: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue0, // Mana
    1: GameDefaults
        .definitionsConditionTypesConditionTypeOptionsValue37, // Health
    2: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue2,
    3: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue3, // Agility
    4: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue4, // Strength
    5: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue5, // Intellect
    6: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue6, // Spirit
    7: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue7, // Stamina
    8: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue2,
    9: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue2,
    10: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue2,
    11: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue2,
    12: GameDefaults
        .definitionsItemEnumsItemStatTypeOptionsValue12, // Defense Skill Rating
    13: GameDefaults
        .definitionsItemEnumsItemStatTypeOptionsValue13, // Dodge Rating
    14: GameDefaults
        .definitionsItemEnumsItemStatTypeOptionsValue14, // Parry Rating
    15: GameDefaults
        .definitionsItemEnumsItemStatTypeOptionsValue15, // Block Rating
    16: GameDefaults
        .definitionsItemEnumsItemStatTypeOptionsValue16, // Melee Hit Rating
    17: GameDefaults
        .definitionsItemEnumsItemStatTypeOptionsValue17, // Ranged Hit Rating
    18: GameDefaults
        .definitionsItemEnumsItemStatTypeOptionsValue18, // Spell Hit Rating
    19: GameDefaults
        .definitionsItemEnumsItemStatTypeOptionsValue19, // Melee Crit Rating
    20: GameDefaults
        .definitionsItemEnumsItemStatTypeOptionsValue20, // Ranged Crit Rating
    21: GameDefaults
        .definitionsItemEnumsItemStatTypeOptionsValue21, // Spell Crit Rating
    22: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue22, // Melee Hit Taken Rating
    23: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue23, // Ranged Hit Taken Rating
    24: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue24, // Spell Hit Taken Rating
    25: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue25, // Melee Crit Taken Rating
    26: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue26, // Ranged Crit Taken Rating
    27: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue27, // Spell Crit Taken Rating
    28: GameDefaults
        .definitionsItemEnumsItemStatTypeOptionsValue28, // Melee Haste Rating
    29: GameDefaults
        .definitionsItemEnumsItemStatTypeOptionsValue29, // Ranged Haste Rating
    30: GameDefaults
        .definitionsItemEnumsItemStatTypeOptionsValue30, // Spell Haste Rating
    31: GameDefaults
        .definitionsItemEnumsItemStatTypeOptionsValue31, // Hit Rating
    32: GameDefaults
        .definitionsItemEnumsItemStatTypeOptionsValue32, // Crit Rating
    33: GameDefaults
        .definitionsItemEnumsItemStatTypeOptionsValue33, // Hit Taken Rating
    34: GameDefaults
        .definitionsItemEnumsItemStatTypeOptionsValue34, // Crit Taken Rating
    35: GameDefaults
        .definitionsItemEnumsItemStatTypeOptionsValue35, // Resilience Rating
    36: GameDefaults
        .definitionsItemEnumsItemStatTypeOptionsValue36, // Haste Rating
    37: GameDefaults
        .definitionsItemEnumsItemStatTypeOptionsValue37, // Expertise
    38: GameDefaults
        .definitionsItemEnumsItemStatTypeOptionsValue38, // Attack Power
    39: GameDefaults
        .definitionsItemEnumsItemStatTypeOptionsValue39, // Ranged Attack Power
    40: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue40, // Feral Attack Power, not in 3.3.5a
    41: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue41, // Spell Healing Done, deprecated
    42: GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue42, // Spell Damage Done, deprecated
    43: GameDefaults
        .definitionsItemEnumsItemStatTypeOptionsValue43, // Mana Regeneration
    44: GameDefaults
        .definitionsItemEnumsItemStatTypeOptionsValue44, // Armor Penetration
    45: GameDefaults
        .definitionsItemEnumsItemStatTypeOptionsValue45, // Spell Power
    46: GameDefaults
        .definitionsItemEnumsItemStatTypeOptionsValue46, // Health Regeneration
    47: GameDefaults
        .definitionsItemEnumsItemStatTypeOptionsValue47, // Spell Penetration
    48: GameDefaults
        .definitionsItemEnumsItemStatTypeOptionsValue48, // Block Value
  };

  /// ObjectMgr::LoadItemTemplates selects the special learning format by slot one.
  static const learningSpellIds = {483, 55884};

  static const _ordinarySpellTriggers = {
    0: GameDefaults.definitionsItemEnumsOrdinarySpellTriggersValue0, // Use
    1: GameDefaults.definitionsItemEnumsOrdinarySpellTriggersValue1, // Equip
    2: GameDefaults
        .definitionsItemEnumsOrdinarySpellTriggersValue2, // Chance on Hit
    4: GameDefaults
        .definitionsItemEnumsOrdinarySpellTriggersValue4, // Soul Stone
    5: GameDefaults
        .definitionsItemEnumsOrdinarySpellTriggersValue5, // Use No Delay
  };

  static const _learnSpellTrigger = {
    6: GameDefaults.definitionsItemEnumsLearnSpellTriggerValue6,
  };
  static const itemSpellTriggerOptions = {
    ..._ordinarySpellTriggers,
    ..._learnSpellTrigger,
  };

  /// Sheath options (SharedDefines.h `MAX_SHEATHETYPE = 8`, 0..7)
  static const itemSheathOptions = {
    0: GameDefaults
        .definitionsConditionErrorTypesConditionErrorTypeOptionsValue0, // None
    1: GameDefaults.definitionsItemEnumsItemSheathOptionsValue1, // Two-Hand
    2: GameDefaults.definitionsItemEnumsItemSheathOptionsValue2, // Staff
    3: GameDefaults.definitionsItemEnumsItemSheathOptionsValue3, // One-Hand
    4: GameDefaults.definitionsItemEnumsItemSheathOptionsValue4, // Shield
    5: GameDefaults
        .definitionsItemEnumsItemSheathOptionsValue5, // Enchanting Rod
    6: GameDefaults.definitionsItemEnumsItemSheathOptionsValue6, // Deprecated one-hand sheath
    7: GameDefaults.definitionsItemEnumsItemSheathOptionsValue7, // Fist weapon / held in off-hand / tools
  };

  /// AzerothCore reputation rank, where `MAX_REPUTATION_RANK` is 8.
  static const itemReputationRankOptions = {
    0: GameDefaults
        .definitionsConditionValueConfigConditionReputationRankFlagsValue1,
    1: GameDefaults
        .definitionsConditionValueConfigConditionReputationRankFlagsValue2,
    2: GameDefaults
        .definitionsConditionValueConfigConditionReputationRankFlagsValue4,
    3: GameDefaults
        .definitionsConditionValueConfigConditionReputationRankFlagsValue8,
    4: GameDefaults
        .definitionsConditionValueConfigConditionReputationRankFlagsValue16,
    5: GameDefaults
        .definitionsConditionValueConfigConditionReputationRankFlagsValue32,
    6: GameDefaults
        .definitionsConditionValueConfigConditionReputationRankFlagsValue64,
    7: GameDefaults
        .definitionsConditionValueConfigConditionReputationRankFlagsValue128,
  };

  /// Quality options
  static const itemQualityOptions = {
    0: GameDefaults.gameItemQuality0, // Poor
    1: GameDefaults.gameItemQuality1, // Common
    2: GameDefaults.gameItemQuality2, // Uncommon
    3: GameDefaults.gameItemQuality3, // Rare
    4: GameDefaults.gameItemQuality4, // Epic
    5: GameDefaults.gameItemQuality5, // Legendary
    6: GameDefaults.gameItemQuality6, // Artifact
    7: GameDefaults.gameItemQuality7, // Heirloom
  };

  /// Item class options (`item_template.class`)
  static const itemClassOptions = <int, String>{
    0: GameDefaults.definitionsItemConstantsConsumable,
    1: GameDefaults.definitionsItemEnumsItemClassOptionsValue1,
    2: GameDefaults.definitionsItemEnumsItemClassOptionsValue2,
    3: GameDefaults.definitionsItemEnumsItemClassOptionsValue3,
    4: GameDefaults.definitionsItemEnumsItemClassOptionsValue4,
    5: GameDefaults.definitionsItemConstantsReagent,
    6: GameDefaults.definitionsItemEnumsItemClassOptionsValue6,
    7: GameDefaults.definitionsItemConstantsTradeGoods,
    8: GameDefaults.definitionsItemConstantsGeneric,
    9: GameDefaults.definitionsItemEnumsItemClassOptionsValue9,
    10: GameDefaults.definitionsItemConstantsCurrency,
    11: GameDefaults.definitionsItemConstantsQuiver,
    12: GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue2,
    13: GameDefaults.definitionsItemConstantsKey,
    14: GameDefaults.definitionsItemConstantsPermanent,
    15: GameDefaults.definitionsItemConstantsMisc,
    16: GameDefaults.definitionsItemEnumsItemClassOptionsValue16,
  };

  /// Inventory-slot options (`item_template.InventoryType`)
  static const itemInventoryTypeOptions = <int, String>{
    0: GameDefaults.definitionsItemConstantsOther,
    1: GameDefaults.definitionsItemEnumsItemInventoryTypeOptionsValue1,
    2: GameDefaults.definitionsItemEnumsItemInventoryTypeOptionsValue2,
    3: GameDefaults.definitionsItemEnumsItemInventoryTypeOptionsValue3,
    4: GameDefaults.definitionsItemEnumsItemInventoryTypeOptionsValue4,
    5: GameDefaults.definitionsItemEnumsItemInventoryTypeOptionsValue5,
    6: GameDefaults.definitionsItemEnumsItemInventoryTypeOptionsValue6,
    7: GameDefaults.definitionsItemEnumsItemInventoryTypeOptionsValue7,
    8: GameDefaults.definitionsItemEnumsItemInventoryTypeOptionsValue8,
    9: GameDefaults.definitionsItemEnumsItemInventoryTypeOptionsValue9,
    10: GameDefaults.definitionsItemEnumsItemInventoryTypeOptionsValue10,
    11: GameDefaults.definitionsItemEnumsItemInventoryTypeOptionsValue11,
    12: GameDefaults.definitionsItemEnumsItemInventoryTypeOptionsValue12,
    13: GameDefaults.definitionsItemEnumsItemInventoryTypeOptionsValue13,
    14: GameDefaults.definitionsItemEnumsItemInventoryTypeOptionsValue14,
    15: GameDefaults.definitionsItemEnumsItemInventoryTypeOptionsValue15,
    16: GameDefaults.definitionsItemEnumsItemInventoryTypeOptionsValue16,
    17: GameDefaults.definitionsItemEnumsItemInventoryTypeOptionsValue17,
    18: GameDefaults.definitionsItemConstantsBag,
    19: GameDefaults
        .definitionsGossipMenuOptionConstantsGossipOptionIconsValue8,
    20: GameDefaults.definitionsItemEnumsItemInventoryTypeOptionsValue20,
    21: GameDefaults.definitionsItemEnumsItemInventoryTypeOptionsValue21,
    22: GameDefaults.definitionsItemEnumsItemInventoryTypeOptionsValue22,
    23: GameDefaults.definitionsItemEnumsItemInventoryTypeOptionsValue23,
    24: GameDefaults.definitionsItemEnumsItemClassOptionsValue6,
    25: GameDefaults.definitionsItemConstantsThrown,
    26: GameDefaults.definitionsItemEnumsItemInventoryTypeOptionsValue26,
    27: GameDefaults.definitionsItemConstantsQuiver,
    28: GameDefaults.definitionsItemEnumsItemInventoryTypeOptionsValue28,
  };

  /// Material options
  static const itemMaterialOptions = {
    -1: GameDefaults.definitionsItemConstantsConsumable, // Consumable
    0: GameDefaults.definitionsItemEnumsItemMaterialOptionsValue0, // None
    1: GameDefaults.definitionsItemEnumsItemMaterialOptionsValue1, // Metal
    2: GameDefaults.definitionsItemEnumsItemMaterialOptionsValue2, // Wood
    3: GameDefaults.definitionsItemEnumsItemMaterialOptionsValue3, // Liquid
    4: GameDefaults.definitionsItemEnumsItemMaterialOptionsValue4, // Jewelry
    5: GameDefaults.definitionsItemConstantsMail, // Mail
    6: GameDefaults.definitionsItemConstantsPlate, // Plate
    7: GameDefaults.definitionsItemConstantsCloth, // Cloth
    8: GameDefaults.definitionsItemConstantsLeather, // Leather
  };

  static const itemAmmoTypeOptions = {
    0: GameDefaults
        .definitionsConditionErrorTypesConditionErrorTypeOptionsValue0,
    2: GameDefaults.definitionsItemConstantsArrow,
    3: GameDefaults.definitionsItemConstantsBullet,
  };

  /// PageTextMaterial.dbc IDs (`0` = none).
  static const itemPageMaterialOptions = {
    0: GameDefaults
        .definitionsConditionErrorTypesConditionErrorTypeOptionsValue0,
    1: GameDefaults.definitionsItemEnumsItemPageMaterialOptionsValue1,
    2: GameDefaults.definitionsItemEnumsItemPageMaterialOptionsValue2,
    3: GameDefaults.definitionsItemEnumsItemPageMaterialOptionsValue3,
    4: GameDefaults.definitionsItemEnumsItemPageMaterialOptionsValue4,
    5: GameDefaults.definitionsItemEnumsItemPageMaterialOptionsValue5,
    6: GameDefaults.definitionsItemEnumsItemPageMaterialOptionsValue6,
    7: GameDefaults.definitionsItemEnumsItemPageMaterialOptionsValue7,
  };

  /// FoodType options
  static const itemFoodTypeOptions = {
    0: GameDefaults
        .definitionsConditionErrorTypesConditionErrorTypeOptionsValue0, // None
    1: GameDefaults.definitionsItemEnumsItemFoodTypeOptionsValue1, // Meat
    2: GameDefaults.definitionsItemEnumsItemFoodTypeOptionsValue2, // Fish
    3: GameDefaults.definitionsItemEnumsItemFoodTypeOptionsValue3, // Cheese
    4: GameDefaults.definitionsItemEnumsItemFoodTypeOptionsValue4, // Bread
    5: GameDefaults.definitionsItemEnumsItemFoodTypeOptionsValue5, // Fungus
    6: GameDefaults.definitionsItemEnumsItemFoodTypeOptionsValue6, // Fruit
    7: GameDefaults.definitionsItemEnumsItemFoodTypeOptionsValue7, // Raw Meat
    8: GameDefaults.definitionsItemEnumsItemFoodTypeOptionsValue8, // Raw Fish
  };

  /// Bonding type options
  static const itemBondingOptions = {
    0: GameDefaults.definitionsItemEnumsItemBondingOptionsValue0, // No Bind
    1: GameDefaults
        .definitionsItemEnumsItemBondingOptionsValue1, // Bind on Pickup
    2: GameDefaults
        .definitionsItemEnumsItemBondingOptionsValue2, // Bind on Equip
    3: GameDefaults.definitionsItemEnumsItemBondingOptionsValue3, // Bind on Use
    4: GameDefaults.definitionsItemEnumsItemBondingOptionsValue4, // Quest Item
    5: GameDefaults
        .definitionsItemEnumsItemBondingOptionsValue5, // Quest Item 1
  };

  static Map<int, String> spellTriggers({
    required bool learning,
    required bool secondSlot,
  }) {
    if (!learning) return _ordinarySpellTriggers;
    return secondSlot ? _learnSpellTrigger : {0: _ordinarySpellTriggers[0]!};
  }
}

// Source: AzerothCore SharedDefines.h, ItemDefines.h
