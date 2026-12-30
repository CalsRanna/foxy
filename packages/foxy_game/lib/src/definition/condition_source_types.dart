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
    0: FoxyGameConditionMessages.sourceTypesConditionTargetOptionsValue0,
    1: FoxyGameConditionMessages.sourceTypesConditionTargetOptionsValue1,
    2: FoxyGameConditionMessages.sourceTypesConditionTargetOptionsValue2,
  };

  /// SourceTypeOrReferenceId source-type labels
  /// Non-negative values map to source types; negative values reference
  /// another condition group
  static const conditionSourceTypeOptions = <int, FoxyMessage>{
    1: FoxyGameConditionMessages.sourceTypesConditionSourceTypeOptionsValue1, // CONDITION_SOURCE_TYPE_CREATURE_LOOT_TEMPLATE
    2: FoxyGameConditionMessages.sourceTypesConditionSourceTypeOptionsValue2, // CONDITION_SOURCE_TYPE_DISENCHANT_LOOT_TEMPLATE
    3: FoxyGameConditionMessages.sourceTypesConditionSourceTypeOptionsValue3, // CONDITION_SOURCE_TYPE_FISHING_LOOT_TEMPLATE
    4: FoxyGameConditionMessages.sourceTypesConditionSourceTypeOptionsValue4, // CONDITION_SOURCE_TYPE_GAMEOBJECT_LOOT_TEMPLATE
    5: FoxyGameConditionMessages.sourceTypesConditionSourceTypeOptionsValue5, // CONDITION_SOURCE_TYPE_ITEM_LOOT_TEMPLATE
    6: FoxyGameConditionMessages.sourceTypesConditionSourceTypeOptionsValue6, // CONDITION_SOURCE_TYPE_MAIL_LOOT_TEMPLATE
    7: FoxyGameConditionMessages.sourceTypesConditionSourceTypeOptionsValue7, // CONDITION_SOURCE_TYPE_MILLING_LOOT_TEMPLATE
    8: FoxyGameConditionMessages.sourceTypesConditionSourceTypeOptionsValue8, // CONDITION_SOURCE_TYPE_PICKPOCKETING_LOOT_TEMPLATE
    9: FoxyGameConditionMessages.sourceTypesConditionSourceTypeOptionsValue9, // CONDITION_SOURCE_TYPE_PROSPECTING_LOOT_TEMPLATE
    10: FoxyGameConditionMessages.sourceTypesConditionSourceTypeOptionsValue10, // CONDITION_SOURCE_TYPE_REFERENCE_LOOT_TEMPLATE
    11: FoxyGameConditionMessages.sourceTypesConditionSourceTypeOptionsValue11, // CONDITION_SOURCE_TYPE_SKINNING_LOOT_TEMPLATE
    12: FoxyGameConditionMessages.sourceTypesConditionSourceTypeOptionsValue12, // CONDITION_SOURCE_TYPE_SPELL_LOOT_TEMPLATE
    13: FoxyGameConditionMessages.sourceTypesConditionSourceTypeOptionsValue13, // CONDITION_SOURCE_TYPE_SPELL_IMPLICIT_TARGET
    14: FoxyGameConditionMessages.sourceTypesConditionSourceTypeOptionsValue14, // CONDITION_SOURCE_TYPE_GOSSIP_MENU
    15: FoxyGameConditionMessages.sourceTypesConditionSourceTypeOptionsValue15, // CONDITION_SOURCE_TYPE_GOSSIP_MENU_OPTION
    16: FoxyGameConditionMessages.sourceTypesConditionSourceTypeOptionsValue16, // CONDITION_SOURCE_TYPE_CREATURE_TEMPLATE_VEHICLE
    17: FoxyGameConditionMessages.sourceTypesConditionSourceTypeOptionsValue17, // CONDITION_SOURCE_TYPE_SPELL
    18: FoxyGameConditionMessages.sourceTypesConditionSourceTypeOptionsValue18, // CONDITION_SOURCE_TYPE_SPELL_CLICK_EVENT
    19: FoxyGameConditionMessages.sourceTypesConditionSourceTypeOptionsValue19, // CONDITION_SOURCE_TYPE_QUEST_AVAILABLE
    20: FoxyGameConditionMessages.sourceTypesConditionSourceTypeOptionsValue20, // CONDITION_SOURCE_TYPE_GOSSIP_HELLO
    21: FoxyGameConditionMessages.sourceTypesConditionSourceTypeOptionsValue21, // CONDITION_SOURCE_TYPE_VEHICLE_SPELL
    22: FoxyGameConditionMessages.sourceTypesConditionSourceTypeOptionsValue22, // CONDITION_SOURCE_TYPE_SMART_EVENT
    23: FoxyGameConditionMessages.sourceTypesConditionSourceTypeOptionsValue23, // CONDITION_SOURCE_TYPE_NPC_VENDOR
    24: FoxyGameConditionMessages.sourceTypesConditionSourceTypeOptionsValue24, // CONDITION_SOURCE_TYPE_SPELL_PROC
    28: FoxyGameConditionMessages.sourceTypesConditionSourceTypeOptionsValue28, // CONDITION_SOURCE_TYPE_PLAYER_LOOT_TEMPLATE
    29: FoxyGameConditionMessages.sourceTypesConditionSourceTypeOptionsValue29, // CONDITION_SOURCE_TYPE_CREATURE_RESPAWN
    30: FoxyGameConditionMessages.sourceTypesConditionSourceTypeOptionsValue30, // CONDITION_SOURCE_TYPE_OBJECT_VISIBILITY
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
