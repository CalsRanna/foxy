// Condition Type enum constant definitions

import 'package:foxy_i18n/message.dart';

abstract final class ConditionTypes {
  /// ConditionTypeOrReference condition-type labels
  /// Non-negative values map to condition types; negative values reference
  /// another condition group
  static const conditionTypeOptions = <int, FoxyMessage>{
    1: FoxyMsg.gameConditionTypesConditionTypeOptionsValue1, // CONDITION_AURA
    2: FoxyMsg.gameConditionTypesConditionTypeOptionsValue2, // CONDITION_ITEM
    3: FoxyMsg.gameConditionTypesConditionTypeOptionsValue3, // CONDITION_ITEM_EQUIPPED
    4: FoxyMsg.gameConditionTypesConditionTypeOptionsValue4, // CONDITION_ZONEID
    5: FoxyMsg.gameConditionTypesConditionTypeOptionsValue5, // CONDITION_REPUTATION_RANK
    6: FoxyMsg.gameConditionTypesConditionTypeOptionsValue6, // CONDITION_TEAM
    7: FoxyMsg.gameConditionTypesConditionTypeOptionsValue7, // CONDITION_SKILL
    8: FoxyMsg.gameConditionTypesConditionTypeOptionsValue8, // CONDITION_QUESTREWARDED
    9: FoxyMsg
        .gameConditionTypesConditionTypeOptionsValue9, // CONDITION_QUESTTAKEN
    10: FoxyMsg.gameConditionTypesConditionTypeOptionsValue10, // CONDITION_DRUNKENSTATE
    11: FoxyMsg
        .gameConditionTypesConditionTypeOptionsValue11, // CONDITION_WORLD_STATE
    12: FoxyMsg.gameConditionTypesConditionTypeOptionsValue12, // CONDITION_ACTIVE_EVENT
    13: FoxyMsg.gameConditionTypesConditionTypeOptionsValue13, // CONDITION_INSTANCE_INFO
    14: FoxyMsg
        .gameConditionTypesConditionTypeOptionsValue14, // CONDITION_QUEST_NONE
    15: FoxyMsg
        .gameConditionTypesConditionTypeOptionsValue15, // CONDITION_CLASS
    16: FoxyMsg.gameConditionTypesConditionTypeOptionsValue16, // CONDITION_RACE
    17: FoxyMsg
        .gameConditionTypesConditionTypeOptionsValue17, // CONDITION_ACHIEVEMENT
    18: FoxyMsg
        .gameConditionTypesConditionTypeOptionsValue18, // CONDITION_TITLE
    19: FoxyMsg
        .gameConditionTypesConditionTypeOptionsValue19, // CONDITION_SPAWNMASK
    20: FoxyMsg
        .gameConditionTypesConditionTypeOptionsValue20, // CONDITION_GENDER
    21: FoxyMsg
        .gameConditionTypesConditionTypeOptionsValue21, // CONDITION_UNIT_STATE
    22: FoxyMsg
        .gameConditionTypesConditionTypeOptionsValue22, // CONDITION_MAPID
    23: FoxyMsg
        .gameConditionTypesConditionTypeOptionsValue23, // CONDITION_AREAID
    24: FoxyMsg.gameConditionTypesConditionTypeOptionsValue24, // CONDITION_CREATURE_TYPE
    25: FoxyMsg
        .gameConditionTypesConditionSourceTypeOptionsValue17, // CONDITION_SPELL
    26: FoxyMsg
        .gameConditionTypesConditionTypeOptionsValue26, // CONDITION_PHASEMASK
    27: FoxyMsg
        .gameConditionTypesConditionTypeOptionsValue27, // CONDITION_LEVEL
    28: FoxyMsg.gameConditionTypesConditionTypeOptionsValue28, // CONDITION_QUEST_COMPLETE
    29: FoxyMsg.gameConditionTypesConditionTypeOptionsValue29, // CONDITION_NEAR_CREATURE
    30: FoxyMsg.gameConditionTypesConditionTypeOptionsValue30, // CONDITION_NEAR_GAMEOBJECT
    31: FoxyMsg.gameConditionTypesConditionTypeOptionsValue31, // CONDITION_OBJECT_ENTRY_GUID
    32: FoxyMsg
        .gameConditionTypesConditionTypeOptionsValue32, // CONDITION_TYPE_MASK
    33: FoxyMsg
        .gameConditionTypesConditionTypeOptionsValue33, // CONDITION_RELATION_TO
    34: FoxyMsg
        .gameConditionTypesConditionTypeOptionsValue34, // CONDITION_REACTION_TO
    35: FoxyMsg
        .gameConditionTypesConditionTypeOptionsValue35, // CONDITION_DISTANCE_TO
    36: FoxyMsg
        .gameConditionTypesConditionTypeOptionsValue36, // CONDITION_ALIVE
    37: FoxyMsg
        .gameConditionTypesConditionTypeOptionsValue37, // CONDITION_HP_VAL
    38: FoxyMsg
        .gameConditionTypesConditionTypeOptionsValue38, // CONDITION_HP_PCT
    39: FoxyMsg.gameConditionTypesConditionTypeOptionsValue39, // CONDITION_REALM_ACHIEVEMENT
    40: FoxyMsg
        .gameConditionTypesConditionTypeOptionsValue40, // CONDITION_IN_WATER
    42: FoxyMsg
        .gameConditionTypesConditionTypeOptionsValue42, // CONDITION_STAND_STATE
    43: FoxyMsg.gameConditionTypesConditionTypeOptionsValue43, // CONDITION_DAILY_QUEST_DONE
    44: FoxyMsg
        .gameConditionTypesConditionTypeOptionsValue44, // CONDITION_CHARMED
    45: FoxyMsg
        .gameConditionTypesConditionTypeOptionsValue45, // CONDITION_PET_TYPE
    46: FoxyMsg.gameConditionTypesConditionTypeOptionsValue46, // CONDITION_TAXI
    47: FoxyMsg
        .gameConditionTypesConditionTypeOptionsValue47, // CONDITION_QUESTSTATE
    48: FoxyMsg.gameConditionTypesConditionTypeOptionsValue48, // CONDITION_QUEST_OBJECTIVE_PROGRESS
    49: FoxyMsg.gameConditionTypesConditionTypeOptionsValue49, // CONDITION_DIFFICULTY_ID
    101: FoxyMsg.gameConditionTypesConditionTypeOptionsValue101, // CONDITION_QUEST_SATISFY_EXCLUSIVE
    102: FoxyMsg.gameConditionTypesConditionTypeOptionsValue102, // CONDITION_HAS_AURA_TYPE
    103: FoxyMsg.gameConditionTypesConditionTypeOptionsValue103, // CONDITION_WORLD_SCRIPT
    104: FoxyMsg
        .gameConditionTypesConditionTypeOptionsValue104, // CONDITION_AI_DATA
    105: FoxyMsg.gameConditionTypesConditionTypeOptionsValue105, // CONDITION_PLAYER_QUEUED_RANDOM_DUNGEON
    106: FoxyMsg.gameConditionTypesConditionTypeOptionsValue106, // CONDITION_UNIT_IN_COMBAT
  };
}

// Source: AzerothCore ConditionMgr.h - ConditionTypes
