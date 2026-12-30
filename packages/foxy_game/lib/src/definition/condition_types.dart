// Condition Type enum constant definitions

import 'package:foxy_i18n/message.dart';

abstract final class ConditionTypes {
  /// ConditionTypeOrReference condition-type labels
  /// Non-negative values map to condition types; negative values reference
  /// another condition group
  static const conditionTypeOptions = <int, FoxyMessage>{
    1: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue1, // CONDITION_AURA
    2: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue2, // CONDITION_ITEM
    3: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue3, // CONDITION_ITEM_EQUIPPED
    4: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue4, // CONDITION_ZONEID
    5: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue5, // CONDITION_REPUTATION_RANK
    6: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue6, // CONDITION_TEAM
    7: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue7, // CONDITION_SKILL
    8: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue8, // CONDITION_QUESTREWARDED
    9: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue9, // CONDITION_QUESTTAKEN
    10: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue10, // CONDITION_DRUNKENSTATE
    11: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue11, // CONDITION_WORLD_STATE
    12: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue12, // CONDITION_ACTIVE_EVENT
    13: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue13, // CONDITION_INSTANCE_INFO
    14: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue14, // CONDITION_QUEST_NONE
    15: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue15, // CONDITION_CLASS
    16: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue16, // CONDITION_RACE
    17: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue17, // CONDITION_ACHIEVEMENT
    18: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue18, // CONDITION_TITLE
    19: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue19, // CONDITION_SPAWNMASK
    20: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue20, // CONDITION_GENDER
    21: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue21, // CONDITION_UNIT_STATE
    22: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue22, // CONDITION_MAPID
    23: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue23, // CONDITION_AREAID
    24: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue24, // CONDITION_CREATURE_TYPE
    25: FoxyGameConditionMessages
        .typesConditionSourceTypeOptionsValue17, // CONDITION_SPELL
    26: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue26, // CONDITION_PHASEMASK
    27: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue27, // CONDITION_LEVEL
    28: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue28, // CONDITION_QUEST_COMPLETE
    29: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue29, // CONDITION_NEAR_CREATURE
    30: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue30, // CONDITION_NEAR_GAMEOBJECT
    31: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue31, // CONDITION_OBJECT_ENTRY_GUID
    32: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue32, // CONDITION_TYPE_MASK
    33: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue33, // CONDITION_RELATION_TO
    34: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue34, // CONDITION_REACTION_TO
    35: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue35, // CONDITION_DISTANCE_TO
    36: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue36, // CONDITION_ALIVE
    37: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue37, // CONDITION_HP_VAL
    38: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue38, // CONDITION_HP_PCT
    39: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue39, // CONDITION_REALM_ACHIEVEMENT
    40: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue40, // CONDITION_IN_WATER
    42: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue42, // CONDITION_STAND_STATE
    43: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue43, // CONDITION_DAILY_QUEST_DONE
    44: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue44, // CONDITION_CHARMED
    45: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue45, // CONDITION_PET_TYPE
    46: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue46, // CONDITION_TAXI
    47: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue47, // CONDITION_QUESTSTATE
    48: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue48, // CONDITION_QUEST_OBJECTIVE_PROGRESS
    49: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue49, // CONDITION_DIFFICULTY_ID
    101: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue101, // CONDITION_QUEST_SATISFY_EXCLUSIVE
    102: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue102, // CONDITION_HAS_AURA_TYPE
    103: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue103, // CONDITION_WORLD_SCRIPT
    104: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue104, // CONDITION_AI_DATA
    105: FoxyGameConditionMessages.typesConditionTypeOptionsValue105, // CONDITION_PLAYER_QUEUED_RANDOM_DUNGEON
    106: FoxyGameConditionMessages
        .typesConditionTypeOptionsValue106, // CONDITION_UNIT_IN_COMBAT
  };
}

// Source: AzerothCore ConditionMgr.h - ConditionTypes
