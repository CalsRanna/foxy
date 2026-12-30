// Condition Type enum constant definitions

import 'package:foxy_i18n/message.dart';

abstract final class ConditionTypes {
  /// ConditionTypeOrReference condition-type labels
  /// Non-negative values map to condition types; negative values reference
  /// another condition group
  static const conditionTypeOptions = <int, FoxyMessage>{
    1: FoxyConstMessages
        .gameConditionTypesConditionTypeOptionsValue1, // CONDITION_AURA
    2: FoxyConstMessages
        .gameConditionTypesConditionTypeOptionsValue2, // CONDITION_ITEM
    3: FoxyConstMessages.gameConditionTypesConditionTypeOptionsValue3, // CONDITION_ITEM_EQUIPPED
    4: FoxyConstMessages
        .gameConditionTypesConditionTypeOptionsValue4, // CONDITION_ZONEID
    5: FoxyConstMessages.gameConditionTypesConditionTypeOptionsValue5, // CONDITION_REPUTATION_RANK
    6: FoxyConstMessages
        .gameConditionTypesConditionTypeOptionsValue6, // CONDITION_TEAM
    7: FoxyConstMessages
        .gameConditionTypesConditionTypeOptionsValue7, // CONDITION_SKILL
    8: FoxyConstMessages.gameConditionTypesConditionTypeOptionsValue8, // CONDITION_QUESTREWARDED
    9: FoxyConstMessages
        .gameConditionTypesConditionTypeOptionsValue9, // CONDITION_QUESTTAKEN
    10: FoxyConstMessages.gameConditionTypesConditionTypeOptionsValue10, // CONDITION_DRUNKENSTATE
    11: FoxyConstMessages
        .gameConditionTypesConditionTypeOptionsValue11, // CONDITION_WORLD_STATE
    12: FoxyConstMessages.gameConditionTypesConditionTypeOptionsValue12, // CONDITION_ACTIVE_EVENT
    13: FoxyConstMessages.gameConditionTypesConditionTypeOptionsValue13, // CONDITION_INSTANCE_INFO
    14: FoxyConstMessages
        .gameConditionTypesConditionTypeOptionsValue14, // CONDITION_QUEST_NONE
    15: FoxyConstMessages
        .gameConditionTypesConditionTypeOptionsValue15, // CONDITION_CLASS
    16: FoxyConstMessages
        .gameConditionTypesConditionTypeOptionsValue16, // CONDITION_RACE
    17: FoxyConstMessages
        .gameConditionTypesConditionTypeOptionsValue17, // CONDITION_ACHIEVEMENT
    18: FoxyConstMessages
        .gameConditionTypesConditionTypeOptionsValue18, // CONDITION_TITLE
    19: FoxyConstMessages
        .gameConditionTypesConditionTypeOptionsValue19, // CONDITION_SPAWNMASK
    20: FoxyConstMessages
        .gameConditionTypesConditionTypeOptionsValue20, // CONDITION_GENDER
    21: FoxyConstMessages
        .gameConditionTypesConditionTypeOptionsValue21, // CONDITION_UNIT_STATE
    22: FoxyConstMessages
        .gameConditionTypesConditionTypeOptionsValue22, // CONDITION_MAPID
    23: FoxyConstMessages
        .gameConditionTypesConditionTypeOptionsValue23, // CONDITION_AREAID
    24: FoxyConstMessages.gameConditionTypesConditionTypeOptionsValue24, // CONDITION_CREATURE_TYPE
    25: FoxyConstMessages
        .gameConditionTypesConditionSourceTypeOptionsValue17, // CONDITION_SPELL
    26: FoxyConstMessages
        .gameConditionTypesConditionTypeOptionsValue26, // CONDITION_PHASEMASK
    27: FoxyConstMessages
        .gameConditionTypesConditionTypeOptionsValue27, // CONDITION_LEVEL
    28: FoxyConstMessages.gameConditionTypesConditionTypeOptionsValue28, // CONDITION_QUEST_COMPLETE
    29: FoxyConstMessages.gameConditionTypesConditionTypeOptionsValue29, // CONDITION_NEAR_CREATURE
    30: FoxyConstMessages.gameConditionTypesConditionTypeOptionsValue30, // CONDITION_NEAR_GAMEOBJECT
    31: FoxyConstMessages.gameConditionTypesConditionTypeOptionsValue31, // CONDITION_OBJECT_ENTRY_GUID
    32: FoxyConstMessages
        .gameConditionTypesConditionTypeOptionsValue32, // CONDITION_TYPE_MASK
    33: FoxyConstMessages
        .gameConditionTypesConditionTypeOptionsValue33, // CONDITION_RELATION_TO
    34: FoxyConstMessages
        .gameConditionTypesConditionTypeOptionsValue34, // CONDITION_REACTION_TO
    35: FoxyConstMessages
        .gameConditionTypesConditionTypeOptionsValue35, // CONDITION_DISTANCE_TO
    36: FoxyConstMessages
        .gameConditionTypesConditionTypeOptionsValue36, // CONDITION_ALIVE
    37: FoxyConstMessages
        .gameConditionTypesConditionTypeOptionsValue37, // CONDITION_HP_VAL
    38: FoxyConstMessages
        .gameConditionTypesConditionTypeOptionsValue38, // CONDITION_HP_PCT
    39: FoxyConstMessages.gameConditionTypesConditionTypeOptionsValue39, // CONDITION_REALM_ACHIEVEMENT
    40: FoxyConstMessages
        .gameConditionTypesConditionTypeOptionsValue40, // CONDITION_IN_WATER
    42: FoxyConstMessages
        .gameConditionTypesConditionTypeOptionsValue42, // CONDITION_STAND_STATE
    43: FoxyConstMessages.gameConditionTypesConditionTypeOptionsValue43, // CONDITION_DAILY_QUEST_DONE
    44: FoxyConstMessages
        .gameConditionTypesConditionTypeOptionsValue44, // CONDITION_CHARMED
    45: FoxyConstMessages
        .gameConditionTypesConditionTypeOptionsValue45, // CONDITION_PET_TYPE
    46: FoxyConstMessages
        .gameConditionTypesConditionTypeOptionsValue46, // CONDITION_TAXI
    47: FoxyConstMessages
        .gameConditionTypesConditionTypeOptionsValue47, // CONDITION_QUESTSTATE
    48: FoxyConstMessages.gameConditionTypesConditionTypeOptionsValue48, // CONDITION_QUEST_OBJECTIVE_PROGRESS
    49: FoxyConstMessages.gameConditionTypesConditionTypeOptionsValue49, // CONDITION_DIFFICULTY_ID
    101: FoxyConstMessages.gameConditionTypesConditionTypeOptionsValue101, // CONDITION_QUEST_SATISFY_EXCLUSIVE
    102: FoxyConstMessages.gameConditionTypesConditionTypeOptionsValue102, // CONDITION_HAS_AURA_TYPE
    103: FoxyConstMessages.gameConditionTypesConditionTypeOptionsValue103, // CONDITION_WORLD_SCRIPT
    104: FoxyConstMessages
        .gameConditionTypesConditionTypeOptionsValue104, // CONDITION_AI_DATA
    105: FoxyConstMessages.gameConditionTypesConditionTypeOptionsValue105, // CONDITION_PLAYER_QUEUED_RANDOM_DUNGEON
    106: FoxyConstMessages.gameConditionTypesConditionTypeOptionsValue106, // CONDITION_UNIT_IN_COMBAT
  };
}

// Source: AzerothCore ConditionMgr.h - ConditionTypes
