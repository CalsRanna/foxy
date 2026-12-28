// Condition Type enum constant definitions

import 'package:foxy_game/game_defaults.dart';

abstract final class ConditionTypes {
  /// ConditionTypeOrReference condition-type labels
  /// Non-negative values map to condition types; negative values reference
  /// another condition group
  static const conditionTypeOptions = <int, String>{
    1: GameDefaults
        .definitionsConditionTypesConditionTypeOptionsValue1, // CONDITION_AURA
    2: GameDefaults
        .definitionsConditionTypesConditionTypeOptionsValue2, // CONDITION_ITEM
    3: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue3, // CONDITION_ITEM_EQUIPPED
    4: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue4, // CONDITION_ZONEID
    5: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue5, // CONDITION_REPUTATION_RANK
    6: GameDefaults
        .definitionsConditionTypesConditionTypeOptionsValue6, // CONDITION_TEAM
    7: GameDefaults
        .definitionsConditionTypesConditionTypeOptionsValue7, // CONDITION_SKILL
    8: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue8, // CONDITION_QUESTREWARDED
    9: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue9, // CONDITION_QUESTTAKEN
    10: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue10, // CONDITION_DRUNKENSTATE
    11: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue11, // CONDITION_WORLD_STATE
    12: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue12, // CONDITION_ACTIVE_EVENT
    13: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue13, // CONDITION_INSTANCE_INFO
    14: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue14, // CONDITION_QUEST_NONE
    15: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue15, // CONDITION_CLASS
    16: GameDefaults
        .definitionsConditionTypesConditionTypeOptionsValue16, // CONDITION_RACE
    17: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue17, // CONDITION_ACHIEVEMENT
    18: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue18, // CONDITION_TITLE
    19: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue19, // CONDITION_SPAWNMASK
    20: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue20, // CONDITION_GENDER
    21: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue21, // CONDITION_UNIT_STATE
    22: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue22, // CONDITION_MAPID
    23: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue23, // CONDITION_AREAID
    24: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue24, // CONDITION_CREATURE_TYPE
    25: GameDefaults
        .definitionsConditionSourceTypesConditionSourceTypeOptionsValue17, // CONDITION_SPELL
    26: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue26, // CONDITION_PHASEMASK
    27: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue27, // CONDITION_LEVEL
    28: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue28, // CONDITION_QUEST_COMPLETE
    29: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue29, // CONDITION_NEAR_CREATURE
    30: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue30, // CONDITION_NEAR_GAMEOBJECT
    31: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue31, // CONDITION_OBJECT_ENTRY_GUID
    32: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue32, // CONDITION_TYPE_MASK
    33: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue33, // CONDITION_RELATION_TO
    34: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue34, // CONDITION_REACTION_TO
    35: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue35, // CONDITION_DISTANCE_TO
    36: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue36, // CONDITION_ALIVE
    37: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue37, // CONDITION_HP_VAL
    38: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue38, // CONDITION_HP_PCT
    39: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue39, // CONDITION_REALM_ACHIEVEMENT
    40: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue40, // CONDITION_IN_WATER
    42: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue42, // CONDITION_STAND_STATE
    43: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue43, // CONDITION_DAILY_QUEST_DONE
    44: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue44, // CONDITION_CHARMED
    45: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue45, // CONDITION_PET_TYPE
    46: GameDefaults
        .definitionsConditionTypesConditionTypeOptionsValue46, // CONDITION_TAXI
    47: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue47, // CONDITION_QUESTSTATE
    48: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue48, // CONDITION_QUEST_OBJECTIVE_PROGRESS
    49: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue49, // CONDITION_DIFFICULTY_ID
    101: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue101, // CONDITION_QUEST_SATISFY_EXCLUSIVE
    102: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue102, // CONDITION_HAS_AURA_TYPE
    103: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue103, // CONDITION_WORLD_SCRIPT
    104: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue104, // CONDITION_AI_DATA
    105: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue105, // CONDITION_PLAYER_QUEUED_RANDOM_DUNGEON
    106: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue106, // CONDITION_UNIT_IN_COMBAT
  };
}

// Source: AzerothCore ConditionMgr.h - ConditionTypes
