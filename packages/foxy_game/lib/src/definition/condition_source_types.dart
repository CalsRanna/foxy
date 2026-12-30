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
    0: FoxyConstMessages.gameConditionSourceTypesConditionTargetOptionsValue0,
    1: FoxyConstMessages.gameConditionSourceTypesConditionTargetOptionsValue1,
    2: FoxyConstMessages.gameConditionSourceTypesConditionTargetOptionsValue2,
  };

  /// SourceTypeOrReferenceId source-type labels
  /// Non-negative values map to source types; negative values reference
  /// another condition group
  static const conditionSourceTypeOptions = <int, FoxyMessage>{
    1: FoxyConstMessages
        .gameConditionSourceTypesConditionSourceTypeOptionsValue1, // CONDITION_SOURCE_TYPE_CREATURE_LOOT_TEMPLATE
    2: FoxyConstMessages
        .gameConditionSourceTypesConditionSourceTypeOptionsValue2, // CONDITION_SOURCE_TYPE_DISENCHANT_LOOT_TEMPLATE
    3: FoxyConstMessages
        .gameConditionSourceTypesConditionSourceTypeOptionsValue3, // CONDITION_SOURCE_TYPE_FISHING_LOOT_TEMPLATE
    4: FoxyConstMessages
        .gameConditionSourceTypesConditionSourceTypeOptionsValue4, // CONDITION_SOURCE_TYPE_GAMEOBJECT_LOOT_TEMPLATE
    5: FoxyConstMessages
        .gameConditionSourceTypesConditionSourceTypeOptionsValue5, // CONDITION_SOURCE_TYPE_ITEM_LOOT_TEMPLATE
    6: FoxyConstMessages
        .gameConditionSourceTypesConditionSourceTypeOptionsValue6, // CONDITION_SOURCE_TYPE_MAIL_LOOT_TEMPLATE
    7: FoxyConstMessages
        .gameConditionSourceTypesConditionSourceTypeOptionsValue7, // CONDITION_SOURCE_TYPE_MILLING_LOOT_TEMPLATE
    8: FoxyConstMessages
        .gameConditionSourceTypesConditionSourceTypeOptionsValue8, // CONDITION_SOURCE_TYPE_PICKPOCKETING_LOOT_TEMPLATE
    9: FoxyConstMessages
        .gameConditionSourceTypesConditionSourceTypeOptionsValue9, // CONDITION_SOURCE_TYPE_PROSPECTING_LOOT_TEMPLATE
    10: FoxyConstMessages
        .gameConditionSourceTypesConditionSourceTypeOptionsValue10, // CONDITION_SOURCE_TYPE_REFERENCE_LOOT_TEMPLATE
    11: FoxyConstMessages
        .gameConditionSourceTypesConditionSourceTypeOptionsValue11, // CONDITION_SOURCE_TYPE_SKINNING_LOOT_TEMPLATE
    12: FoxyConstMessages
        .gameConditionSourceTypesConditionSourceTypeOptionsValue12, // CONDITION_SOURCE_TYPE_SPELL_LOOT_TEMPLATE
    13: FoxyConstMessages
        .gameConditionSourceTypesConditionSourceTypeOptionsValue13, // CONDITION_SOURCE_TYPE_SPELL_IMPLICIT_TARGET
    14: FoxyConstMessages
        .gameConditionSourceTypesConditionSourceTypeOptionsValue14, // CONDITION_SOURCE_TYPE_GOSSIP_MENU
    15: FoxyConstMessages
        .gameConditionSourceTypesConditionSourceTypeOptionsValue15, // CONDITION_SOURCE_TYPE_GOSSIP_MENU_OPTION
    16: FoxyConstMessages
        .gameConditionSourceTypesConditionSourceTypeOptionsValue16, // CONDITION_SOURCE_TYPE_CREATURE_TEMPLATE_VEHICLE
    17: FoxyConstMessages
        .gameConditionSourceTypesConditionSourceTypeOptionsValue17, // CONDITION_SOURCE_TYPE_SPELL
    18: FoxyConstMessages
        .gameConditionSourceTypesConditionSourceTypeOptionsValue18, // CONDITION_SOURCE_TYPE_SPELL_CLICK_EVENT
    19: FoxyConstMessages
        .gameConditionSourceTypesConditionSourceTypeOptionsValue19, // CONDITION_SOURCE_TYPE_QUEST_AVAILABLE
    20: FoxyConstMessages
        .gameConditionSourceTypesConditionSourceTypeOptionsValue20, // CONDITION_SOURCE_TYPE_GOSSIP_HELLO
    21: FoxyConstMessages
        .gameConditionSourceTypesConditionSourceTypeOptionsValue21, // CONDITION_SOURCE_TYPE_VEHICLE_SPELL
    22: FoxyConstMessages
        .gameConditionSourceTypesConditionSourceTypeOptionsValue22, // CONDITION_SOURCE_TYPE_SMART_EVENT
    23: FoxyConstMessages
        .gameConditionSourceTypesConditionSourceTypeOptionsValue23, // CONDITION_SOURCE_TYPE_NPC_VENDOR
    24: FoxyConstMessages
        .gameConditionSourceTypesConditionSourceTypeOptionsValue24, // CONDITION_SOURCE_TYPE_SPELL_PROC
    28: FoxyConstMessages
        .gameConditionSourceTypesConditionSourceTypeOptionsValue28, // CONDITION_SOURCE_TYPE_PLAYER_LOOT_TEMPLATE
    29: FoxyConstMessages
        .gameConditionSourceTypesConditionSourceTypeOptionsValue29, // CONDITION_SOURCE_TYPE_CREATURE_RESPAWN
    30: FoxyConstMessages
        .gameConditionSourceTypesConditionSourceTypeOptionsValue30, // CONDITION_SOURCE_TYPE_OBJECT_VISIBILITY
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
