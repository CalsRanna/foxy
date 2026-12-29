// Condition Source Type enum constant definitions

import 'package:foxy_i18n/message.dart';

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
  static const conditionTargetOptions = <int, FoxyMessage>{
    0: FoxyMsg.gameConditionSourceTypesConditionTargetOptionsValue0,
    1: FoxyMsg.gameConditionSourceTypesConditionTargetOptionsValue1,
    2: FoxyMsg.gameConditionSourceTypesConditionTargetOptionsValue2,
  };

  /// SourceTypeOrReferenceId source-type labels
  /// Non-negative values map to source types; negative values reference
  /// another condition group
  static const conditionSourceTypeOptions = <int, FoxyMessage>{
    1: FoxyMsg.gameConditionSourceTypesConditionSourceTypeOptionsValue1, // CONDITION_SOURCE_TYPE_CREATURE_LOOT_TEMPLATE
    2: FoxyMsg.gameConditionSourceTypesConditionSourceTypeOptionsValue2, // CONDITION_SOURCE_TYPE_DISENCHANT_LOOT_TEMPLATE
    3: FoxyMsg.gameConditionSourceTypesConditionSourceTypeOptionsValue3, // CONDITION_SOURCE_TYPE_FISHING_LOOT_TEMPLATE
    4: FoxyMsg.gameConditionSourceTypesConditionSourceTypeOptionsValue4, // CONDITION_SOURCE_TYPE_GAMEOBJECT_LOOT_TEMPLATE
    5: FoxyMsg.gameConditionSourceTypesConditionSourceTypeOptionsValue5, // CONDITION_SOURCE_TYPE_ITEM_LOOT_TEMPLATE
    6: FoxyMsg.gameConditionSourceTypesConditionSourceTypeOptionsValue6, // CONDITION_SOURCE_TYPE_MAIL_LOOT_TEMPLATE
    7: FoxyMsg.gameConditionSourceTypesConditionSourceTypeOptionsValue7, // CONDITION_SOURCE_TYPE_MILLING_LOOT_TEMPLATE
    8: FoxyMsg.gameConditionSourceTypesConditionSourceTypeOptionsValue8, // CONDITION_SOURCE_TYPE_PICKPOCKETING_LOOT_TEMPLATE
    9: FoxyMsg.gameConditionSourceTypesConditionSourceTypeOptionsValue9, // CONDITION_SOURCE_TYPE_PROSPECTING_LOOT_TEMPLATE
    10: FoxyMsg.gameConditionSourceTypesConditionSourceTypeOptionsValue10, // CONDITION_SOURCE_TYPE_REFERENCE_LOOT_TEMPLATE
    11: FoxyMsg.gameConditionSourceTypesConditionSourceTypeOptionsValue11, // CONDITION_SOURCE_TYPE_SKINNING_LOOT_TEMPLATE
    12: FoxyMsg.gameConditionSourceTypesConditionSourceTypeOptionsValue12, // CONDITION_SOURCE_TYPE_SPELL_LOOT_TEMPLATE
    13: FoxyMsg.gameConditionSourceTypesConditionSourceTypeOptionsValue13, // CONDITION_SOURCE_TYPE_SPELL_IMPLICIT_TARGET
    14: FoxyMsg.gameConditionSourceTypesConditionSourceTypeOptionsValue14, // CONDITION_SOURCE_TYPE_GOSSIP_MENU
    15: FoxyMsg.gameConditionSourceTypesConditionSourceTypeOptionsValue15, // CONDITION_SOURCE_TYPE_GOSSIP_MENU_OPTION
    16: FoxyMsg.gameConditionSourceTypesConditionSourceTypeOptionsValue16, // CONDITION_SOURCE_TYPE_CREATURE_TEMPLATE_VEHICLE
    17: FoxyMsg.gameConditionSourceTypesConditionSourceTypeOptionsValue17, // CONDITION_SOURCE_TYPE_SPELL
    18: FoxyMsg.gameConditionSourceTypesConditionSourceTypeOptionsValue18, // CONDITION_SOURCE_TYPE_SPELL_CLICK_EVENT
    19: FoxyMsg.gameConditionSourceTypesConditionSourceTypeOptionsValue19, // CONDITION_SOURCE_TYPE_QUEST_AVAILABLE
    20: FoxyMsg.gameConditionSourceTypesConditionSourceTypeOptionsValue20, // CONDITION_SOURCE_TYPE_GOSSIP_HELLO
    21: FoxyMsg.gameConditionSourceTypesConditionSourceTypeOptionsValue21, // CONDITION_SOURCE_TYPE_VEHICLE_SPELL
    22: FoxyMsg.gameConditionSourceTypesConditionSourceTypeOptionsValue22, // CONDITION_SOURCE_TYPE_SMART_EVENT
    23: FoxyMsg.gameConditionSourceTypesConditionSourceTypeOptionsValue23, // CONDITION_SOURCE_TYPE_NPC_VENDOR
    24: FoxyMsg.gameConditionSourceTypesConditionSourceTypeOptionsValue24, // CONDITION_SOURCE_TYPE_SPELL_PROC
    28: FoxyMsg.gameConditionSourceTypesConditionSourceTypeOptionsValue28, // CONDITION_SOURCE_TYPE_PLAYER_LOOT_TEMPLATE
    29: FoxyMsg.gameConditionSourceTypesConditionSourceTypeOptionsValue29, // CONDITION_SOURCE_TYPE_CREATURE_RESPAWN
    30: FoxyMsg.gameConditionSourceTypesConditionSourceTypeOptionsValue30, // CONDITION_SOURCE_TYPE_OBJECT_VISIBILITY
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
