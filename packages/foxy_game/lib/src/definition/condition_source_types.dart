// Condition Source Type enum constant definitions

import 'package:foxy_game/game_defaults.dart';

abstract final class ConditionSourceTypes {
  static const conditionSourceTypesWithSourceId = <int>{22, 30};
  static const conditionSourceTypesWithGroup = <int>{
    1,
    2,
    3,
    4,
    5,
    6,
    7,
    8,
    9,
    10,
    11,
    12,
    13,
    14,
    15,
    18,
    20,
    21,
    22,
    23,
    28,
    30,
  };

  /// ConditionTarget labels (`0..2`, available count varies by source type).
  static const conditionTargetOptions = <int, String>{
    0: GameDefaults.definitionsConditionSourceTypesConditionTargetOptionsValue0,
    1: GameDefaults.definitionsConditionSourceTypesConditionTargetOptionsValue1,
    2: GameDefaults.definitionsConditionSourceTypesConditionTargetOptionsValue2,
  };

  /// SourceTypeOrReferenceId source-type labels
  /// Non-negative values map to source types; negative values reference
  /// another condition group
  static const conditionSourceTypeOptions = <int, String>{
    1: GameDefaults
        .definitionsConditionSourceTypesConditionSourceTypeOptionsValue1, // CONDITION_SOURCE_TYPE_CREATURE_LOOT_TEMPLATE
    2: GameDefaults
        .definitionsConditionSourceTypesConditionSourceTypeOptionsValue2, // CONDITION_SOURCE_TYPE_DISENCHANT_LOOT_TEMPLATE
    3: GameDefaults
        .definitionsConditionSourceTypesConditionSourceTypeOptionsValue3, // CONDITION_SOURCE_TYPE_FISHING_LOOT_TEMPLATE
    4: GameDefaults
        .definitionsConditionSourceTypesConditionSourceTypeOptionsValue4, // CONDITION_SOURCE_TYPE_GAMEOBJECT_LOOT_TEMPLATE
    5: GameDefaults
        .definitionsConditionSourceTypesConditionSourceTypeOptionsValue5, // CONDITION_SOURCE_TYPE_ITEM_LOOT_TEMPLATE
    6: GameDefaults
        .definitionsConditionSourceTypesConditionSourceTypeOptionsValue6, // CONDITION_SOURCE_TYPE_MAIL_LOOT_TEMPLATE
    7: GameDefaults
        .definitionsConditionSourceTypesConditionSourceTypeOptionsValue7, // CONDITION_SOURCE_TYPE_MILLING_LOOT_TEMPLATE
    8: GameDefaults
        .definitionsConditionSourceTypesConditionSourceTypeOptionsValue8, // CONDITION_SOURCE_TYPE_PICKPOCKETING_LOOT_TEMPLATE
    9: GameDefaults
        .definitionsConditionSourceTypesConditionSourceTypeOptionsValue9, // CONDITION_SOURCE_TYPE_PROSPECTING_LOOT_TEMPLATE
    10: GameDefaults
        .definitionsConditionSourceTypesConditionSourceTypeOptionsValue10, // CONDITION_SOURCE_TYPE_REFERENCE_LOOT_TEMPLATE
    11: GameDefaults
        .definitionsConditionSourceTypesConditionSourceTypeOptionsValue11, // CONDITION_SOURCE_TYPE_SKINNING_LOOT_TEMPLATE
    12: GameDefaults
        .definitionsConditionSourceTypesConditionSourceTypeOptionsValue12, // CONDITION_SOURCE_TYPE_SPELL_LOOT_TEMPLATE
    13: GameDefaults
        .definitionsConditionSourceTypesConditionSourceTypeOptionsValue13, // CONDITION_SOURCE_TYPE_SPELL_IMPLICIT_TARGET
    14: GameDefaults
        .definitionsConditionSourceTypesConditionSourceTypeOptionsValue14, // CONDITION_SOURCE_TYPE_GOSSIP_MENU
    15: GameDefaults
        .definitionsConditionSourceTypesConditionSourceTypeOptionsValue15, // CONDITION_SOURCE_TYPE_GOSSIP_MENU_OPTION
    16: GameDefaults
        .definitionsConditionSourceTypesConditionSourceTypeOptionsValue16, // CONDITION_SOURCE_TYPE_CREATURE_TEMPLATE_VEHICLE
    17: GameDefaults
        .definitionsConditionSourceTypesConditionSourceTypeOptionsValue17, // CONDITION_SOURCE_TYPE_SPELL
    18: GameDefaults
        .definitionsConditionSourceTypesConditionSourceTypeOptionsValue18, // CONDITION_SOURCE_TYPE_SPELL_CLICK_EVENT
    19: GameDefaults
        .definitionsConditionSourceTypesConditionSourceTypeOptionsValue19, // CONDITION_SOURCE_TYPE_QUEST_AVAILABLE
    20: GameDefaults
        .definitionsConditionSourceTypesConditionSourceTypeOptionsValue20, // CONDITION_SOURCE_TYPE_GOSSIP_HELLO
    21: GameDefaults
        .definitionsConditionSourceTypesConditionSourceTypeOptionsValue21, // CONDITION_SOURCE_TYPE_VEHICLE_SPELL
    22: GameDefaults
        .definitionsConditionSourceTypesConditionSourceTypeOptionsValue22, // CONDITION_SOURCE_TYPE_SMART_EVENT
    23: GameDefaults
        .definitionsConditionSourceTypesConditionSourceTypeOptionsValue23, // CONDITION_SOURCE_TYPE_NPC_VENDOR
    24: GameDefaults
        .definitionsConditionSourceTypesConditionSourceTypeOptionsValue24, // CONDITION_SOURCE_TYPE_SPELL_PROC
    28: GameDefaults
        .definitionsConditionSourceTypesConditionSourceTypeOptionsValue28, // CONDITION_SOURCE_TYPE_PLAYER_LOOT_TEMPLATE
    29: GameDefaults
        .definitionsConditionSourceTypesConditionSourceTypeOptionsValue29, // CONDITION_SOURCE_TYPE_CREATURE_RESPAWN
    30: GameDefaults
        .definitionsConditionSourceTypesConditionSourceTypeOptionsValue30, // CONDITION_SOURCE_TYPE_OBJECT_VISIBILITY
  };

  static int targetCount(int sourceTypeOrReferenceId) {
    if (sourceTypeOrReferenceId == 22) return 3;
    if (const {
      13,
      14,
      15,
      16,
      17,
      18,
      20,
      21,
      23,
      24,
      30,
    }.contains(sourceTypeOrReferenceId)) {
      return 2;
    }
    return 1;
  }
}

// Source: AzerothCore ConditionMgr.h - ConditionSourceType
