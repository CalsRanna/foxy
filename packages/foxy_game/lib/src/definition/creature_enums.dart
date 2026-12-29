// Creature Template enum constant definitions

import 'package:foxy_i18n/message.dart';

abstract final class CreatureEnums {
  /// creature_template_addon.visibilityDistanceType
  static const visibilityDistanceTypeOptions = {
    0: FoxyMsg.gameCreatureEnumsVisibilityDistanceTypeOptionsValue0,
    1: FoxyMsg.gameCreatureEnumsVisibilityDistanceTypeOptionsValue1,
    2: FoxyMsg.gameCreatureEnumsVisibilityDistanceTypeOptionsValue2,
    3: FoxyMsg.gameCreatureEnumsVisibilityDistanceTypeOptionsValue3,
    4: FoxyMsg.gameCreatureEnumsVisibilityDistanceTypeOptionsValue4,
    5: FoxyMsg.gameCreatureEnumsVisibilityDistanceTypeOptionsValue5,
  };

  /// unit_class options (AzerothCore CLASSMASK_ALL_CREATURES)
  static const unitClassOptions = {
    1: FoxyMsg.gameCreatureEnumsConditionClassFlagsValue1, // Warrior
    2: FoxyMsg.gameCreatureEnumsConditionClassFlagsValue2, // Paladin
    4: FoxyMsg.gameCreatureEnumsConditionClassFlagsValue8, // Rogue
    8: FoxyMsg.gameCreatureEnumsConditionClassFlagsValue128, // Mage
  };

  /// trainer_type options
  static const trainerTypeOptions = {
    0: FoxyMsg.gameCreatureEnumsTrainerTypeOptionsValue0, // Class Trainer
    1: FoxyMsg.gameCreatureEnumsTrainerTypeOptionsValue1, // Mount Trainer
    2: FoxyMsg.gameCreatureEnumsTrainerTypeOptionsValue2, // Tradeskill Trainer
    3: FoxyMsg.gameCreatureEnumsTrainerTypeOptionsValue3, // Pet Trainer
  };

  /// trainer_race options
  static const trainerRaceOptions = {
    0: FoxyMsg.gameCreatureEnumsConditionErrorTypeOptionsValue0, // None
    1: FoxyMsg.gameCreatureEnumsConditionRaceFlagsValue1, // Human
    2: FoxyMsg.gameCreatureEnumsConditionRaceFlagsValue2, // Orc
    3: FoxyMsg.gameCreatureEnumsConditionRaceFlagsValue4, // Dwarf
    4: FoxyMsg.gameCreatureEnumsConditionRaceFlagsValue8, // Night Elf
    5: FoxyMsg.gameCreatureEnumsConditionRaceFlagsValue16, // Undead
    6: FoxyMsg.gameCreatureEnumsConditionRaceFlagsValue32, // Tauren
    7: FoxyMsg.gameCreatureEnumsConditionRaceFlagsValue64, // Gnome
    8: FoxyMsg.gameCreatureEnumsConditionRaceFlagsValue128, // Troll
    10: FoxyMsg.gameCreatureEnumsConditionRaceFlagsValue512, // Blood Elf
    11: FoxyMsg.gameCreatureEnumsConditionRaceFlagsValue1024, // Draenei
  };

  /// trainer_class options
  static const trainerClassOptions = {
    0: FoxyMsg.gameCreatureEnumsConditionErrorTypeOptionsValue0, // None
    1: FoxyMsg.gameCreatureEnumsConditionClassFlagsValue1, // Warrior
    2: FoxyMsg.gameCreatureEnumsConditionClassFlagsValue2, // Paladin
    3: FoxyMsg.gameCreatureEnumsConditionClassFlagsValue4, // Hunter
    4: FoxyMsg.gameCreatureEnumsConditionClassFlagsValue8, // Rogue
    5: FoxyMsg.gameCreatureEnumsConditionClassFlagsValue16, // Priest
    6: FoxyMsg.gameCreatureEnumsConditionClassFlagsValue32, // Death Knight
    7: FoxyMsg.gameCreatureEnumsConditionClassFlagsValue64, // Shaman
    8: FoxyMsg.gameCreatureEnumsConditionClassFlagsValue128, // Mage
    9: FoxyMsg.gameCreatureEnumsConditionClassFlagsValue256, // Warlock
    11: FoxyMsg.gameCreatureEnumsConditionClassFlagsValue1024, // Druid
  };

  /// Resistance school options for `creature_template_resistance.School`
  /// (ObjectMgr.cpp rejects `SPELL_SCHOOL_NORMAL = 0`; valid range is 1..6).
  static const resistanceSchoolOptions = {
    1: FoxyMsg.gameCreatureEnumsResistanceSchoolOptionsValue1, // Holy
    2: FoxyMsg.gameCreatureEnumsResistanceSchoolOptionsValue2, // Fire
    3: FoxyMsg.gameCreatureEnumsResistanceSchoolOptionsValue3, // Nature
    4: FoxyMsg.gameCreatureEnumsResistanceSchoolOptionsValue4, // Frost
    5: FoxyMsg.gameCreatureEnumsResistanceSchoolOptionsValue5, // Shadow
    6: FoxyMsg.gameCreatureEnumsResistanceSchoolOptionsValue6, // Arcane
  };

  /// rank options
  static const rankOptions = {
    0: FoxyMsg.gameCreatureEnumsRankOptionsValue0, // Normal
    1: FoxyMsg.gameCreatureEnumsRankOptionsValue1, // Elite
    2: FoxyMsg.gameCreatureEnumsRankOptionsValue2, // Rare Elite
    3: FoxyMsg.gameCreatureEnumsRankOptionsValue3, // World Boss
    4: FoxyMsg.gameCreatureEnumsRankOptionsValue4, // Rare
    5: FoxyMsg.gameCreatureEnumsRankOptionsValue5, // Unknown (present on two historical creatures)
  };

  /// movementType options
  static const movementTypeOptions = {
    0: FoxyMsg.gameCreatureEnumsMovementTypeOptionsValue0, // Idle
    1: FoxyMsg.gameCreatureEnumsMovementTypeOptionsValue1, // Random
    2: FoxyMsg.gameCreatureEnumsMovementTypeOptionsValue2, // Waypoint
  };

  /// MaxStanding options
  static const maxStandingOptions = {
    0: FoxyMsg.gameCreatureEnumsConditionReputationRankFlagsValue1, // Hated
    1: FoxyMsg.gameCreatureEnumsConditionReputationRankFlagsValue2, // Hostile
    2: FoxyMsg
        .gameCreatureEnumsConditionReputationRankFlagsValue4, // Unfriendly
    3: FoxyMsg.gameCreatureEnumsConditionReputationRankFlagsValue8, // Neutral
    4: FoxyMsg.gameCreatureEnumsConditionReputationRankFlagsValue16, // Friendly
    5: FoxyMsg.gameCreatureEnumsConditionReputationRankFlagsValue32, // Honored
    6: FoxyMsg.gameCreatureEnumsConditionReputationRankFlagsValue64, // Revered
    7: FoxyMsg.gameCreatureEnumsConditionReputationRankFlagsValue128, // Exalted
  };

  /// exp attribute-expansion options (expansions)
  static const expansionOptions = {
    0: FoxyMsg.gameCreatureEnumsExpansionOptionsValue0, // Classic
    1: FoxyMsg.gameCreatureEnumsExpansionOptionsValue1, // TBC
    2: FoxyMsg.gameCreatureEnumsExpansionOptionsValue2, // WotLK
  };

  /// dmgschool options
  static const damageSchoolOptions = {
    0: FoxyMsg.gameCreatureEnumsDamageSchoolOptionsValue0, // Physical
    1: FoxyMsg.gameCreatureEnumsResistanceSchoolOptionsValue1, // Holy
    2: FoxyMsg.gameCreatureEnumsResistanceSchoolOptionsValue2, // Fire
    3: FoxyMsg.gameCreatureEnumsResistanceSchoolOptionsValue3, // Nature
    4: FoxyMsg.gameCreatureEnumsResistanceSchoolOptionsValue4, // Frost
    5: FoxyMsg.gameCreatureEnumsResistanceSchoolOptionsValue5, // Shadow
    6: FoxyMsg.gameCreatureEnumsResistanceSchoolOptionsValue6, // Arcane
  };

  /// type options
  static const creatureTypeOptions = {
    0: FoxyMsg.gameCreatureEnumsConditionErrorTypeOptionsValue0, // None
    1: FoxyMsg.gameCreatureEnumsCreatureTypeOptionsValue1, // Beast
    2: FoxyMsg.gameCreatureEnumsCreatureTypeOptionsValue2, // Dragonkin
    3: FoxyMsg.gameCreatureEnumsCreatureTypeOptionsValue3, // Demon
    4: FoxyMsg.gameCreatureEnumsCreatureTypeOptionsValue4, // Elemental
    5: FoxyMsg.gameCreatureEnumsCreatureTypeOptionsValue5, // Giant
    6: FoxyMsg.gameCreatureEnumsConditionRaceFlagsValue16, // Undead
    7: FoxyMsg.gameCreatureEnumsCreatureTypeOptionsValue7, // Humanoid
    8: FoxyMsg.gameCreatureEnumsCreatureTypeOptionsValue8, // Critter
    9: FoxyMsg.gameCreatureEnumsCreatureTypeOptionsValue9, // Mechanical
    10: FoxyMsg.gameCreatureEnumsCreatureTypeOptionsValue10, // Not Specified
    11: FoxyMsg.gameCreatureEnumsCreatureTypeOptionsValue11, // Totem
    12: FoxyMsg.gameCreatureEnumsCreatureTypeOptionsValue12, // Non-combat Pet
    13: FoxyMsg.gameCreatureEnumsCreatureTypeOptionsValue13, // Gas Cloud
  };

  /// family options (e.g. for hunter pets)
  static const creatureFamilyOptions = {
    0: FoxyMsg.gameCreatureEnumsConditionErrorTypeOptionsValue0, // None
    1: FoxyMsg.gameCreatureEnumsCreatureFamilyOptionsValue1, // Wolf
    2: FoxyMsg.gameCreatureEnumsCreatureFamilyOptionsValue2, // Cat
    3: FoxyMsg.gameCreatureEnumsCreatureFamilyOptionsValue3, // Spider
    4: FoxyMsg.gameCreatureEnumsCreatureFamilyOptionsValue4, // Bear
    5: FoxyMsg.gameCreatureEnumsCreatureFamilyOptionsValue5, // Boar
    6: FoxyMsg.gameCreatureEnumsCreatureFamilyOptionsValue6, // Crocolisk
    7: FoxyMsg.gameCreatureEnumsCreatureFamilyOptionsValue7, // Carrion Bird
    8: FoxyMsg.gameCreatureEnumsCreatureFamilyOptionsValue8, // Crab
    9: FoxyMsg.gameCreatureEnumsCreatureFamilyOptionsValue9, // Gorilla
    10: FoxyMsg.gameCreatureEnumsCreatureTypeOptionsValue10, // Hidden miscellaneous family; not present in DBC
    11: FoxyMsg.gameCreatureEnumsCreatureFamilyOptionsValue11, // Raptor
    12: FoxyMsg.gameCreatureEnumsCreatureFamilyOptionsValue12, // Tallstrider
    15: FoxyMsg.gameCreatureEnumsCreatureFamilyOptionsValue15, // Felhunter
    16: FoxyMsg.gameCreatureEnumsCreatureFamilyOptionsValue16, // Voidwalker
    17: FoxyMsg.gameCreatureEnumsCreatureFamilyOptionsValue17, // Succubus
    19: FoxyMsg.gameCreatureEnumsCreatureFamilyOptionsValue19, // Doomguard
    20: FoxyMsg.gameCreatureEnumsCreatureFamilyOptionsValue20, // Scorpid
    21: FoxyMsg.gameCreatureEnumsCreatureFamilyOptionsValue21, // Turtle
    23: FoxyMsg.gameCreatureEnumsCreatureFamilyOptionsValue23, // Imp
    24: FoxyMsg.gameCreatureEnumsCreatureFamilyOptionsValue24, // Bat
    25: FoxyMsg.gameCreatureEnumsCreatureFamilyOptionsValue25, // Hyena
    26: FoxyMsg.gameCreatureEnumsCreatureFamilyOptionsValue26, // Bird of Prey
    27: FoxyMsg.gameCreatureEnumsCreatureFamilyOptionsValue27, // Wind Serpent
    28: FoxyMsg.gameCreatureEnumsCreatureFamilyOptionsValue28, // Remote Control
    29: FoxyMsg.gameCreatureEnumsCreatureFamilyOptionsValue29, // Felguard
    30: FoxyMsg.gameCreatureEnumsCreatureFamilyOptionsValue30, // Dragonhawk
    31: FoxyMsg.gameCreatureEnumsCreatureFamilyOptionsValue31, // Ravager
    32: FoxyMsg.gameCreatureEnumsCreatureFamilyOptionsValue32, // Warp Stalker
    33: FoxyMsg.gameCreatureEnumsCreatureFamilyOptionsValue33, // Sporebat
    34: FoxyMsg.gameCreatureEnumsCreatureFamilyOptionsValue34, // Nether Ray
    35: FoxyMsg.gameCreatureEnumsCreatureFamilyOptionsValue35, // Serpent
    37: FoxyMsg.gameCreatureEnumsCreatureFamilyOptionsValue37, // Moth
    38: FoxyMsg.gameCreatureEnumsCreatureFamilyOptionsValue38, // Chimaera
    39: FoxyMsg.gameCreatureEnumsCreatureFamilyOptionsValue39, // Devilsaur
    40: FoxyMsg.gameCreatureEnumsCreatureFamilyOptionsValue40, // Ghoul
    41: FoxyMsg.gameCreatureEnumsCreatureFamilyOptionsValue41, // Silithid
    42: FoxyMsg.gameCreatureEnumsCreatureFamilyOptionsValue42, // Worm
    43: FoxyMsg.gameCreatureEnumsCreatureFamilyOptionsValue43, // Rhino
    44: FoxyMsg.gameCreatureEnumsCreatureFamilyOptionsValue44, // Wasp
    45: FoxyMsg.gameCreatureEnumsCreatureFamilyOptionsValue45, // Core Hound
    46: FoxyMsg.gameCreatureEnumsCreatureFamilyOptionsValue46, // Spirit Beast
  };

  /// RacialLeader / RegenHealth boolean options
  static const booleanOptions = {
    0: FoxyMsg.gameCreatureEnumsConditionBooleanOptionsValue0,
    1: FoxyMsg.gameCreatureEnumsConditionBooleanOptionsValue1,
  };

  /// creature_template_movement.Ground options (CreatureGroundMovementType)
  static const creatureGroundMovementOptions = {
    0: FoxyMsg.gameCreatureEnumsConditionErrorTypeOptionsValue0,
    1: FoxyMsg.gameCreatureEnumsCreatureGroundMovementOptionsValue1,
    2: FoxyMsg.gameCreatureEnumsCreatureGroundMovementOptionsValue2,
  };

  /// creature_template_movement.Flight options (CreatureFlightMovementType)
  static const creatureFlightMovementOptions = {
    0: FoxyMsg.gameCreatureEnumsConditionErrorTypeOptionsValue0,
    1: FoxyMsg.gameCreatureEnumsCreatureFlightMovementOptionsValue1,
    2: FoxyMsg.gameCreatureEnumsCreatureFlightMovementOptionsValue2,
  };

  /// creature_template_movement.Chase options (CreatureChaseMovementType)
  static const creatureChaseMovementOptions = {
    0: FoxyMsg.gameCreatureEnumsCreatureGroundMovementOptionsValue1,
    1: FoxyMsg.gameCreatureEnumsCreatureChaseMovementOptionsValue1,
    2: FoxyMsg.gameCreatureEnumsCreatureChaseMovementOptionsValue2,
  };

  /// creature_template_movement.Random options (CreatureRandomMovementType)
  static const creatureRandomMovementOptions = {
    0: FoxyMsg.gameCreatureEnumsCreatureRandomMovementOptionsValue0,
    1: FoxyMsg.gameCreatureEnumsCreatureRandomMovementOptionsValue1,
    2: FoxyMsg.gameCreatureEnumsCreatureRandomMovementOptionsValue2,
  };
}

// Source: AzerothCore SharedDefines.h, UnitDefines.h

// No, Yes
