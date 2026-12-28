// Creature Template enum constant definitions

import 'package:foxy_game/game_defaults.dart';

abstract final class CreatureEnums {
  /// creature_template_addon.visibilityDistanceType
  static const visibilityDistanceTypeOptions = {
    0: GameDefaults.definitionsCreatureEnumsVisibilityDistanceTypeOptionsValue0,
    1: GameDefaults.definitionsCreatureEnumsVisibilityDistanceTypeOptionsValue1,
    2: GameDefaults.definitionsCreatureEnumsVisibilityDistanceTypeOptionsValue2,
    3: GameDefaults.definitionsCreatureEnumsVisibilityDistanceTypeOptionsValue3,
    4: GameDefaults.definitionsCreatureEnumsVisibilityDistanceTypeOptionsValue4,
    5: GameDefaults.definitionsCreatureEnumsVisibilityDistanceTypeOptionsValue5,
  };

  /// unit_class options (AzerothCore CLASSMASK_ALL_CREATURES)
  static const unitClassOptions = {
    1: GameDefaults
        .definitionsConditionValueConfigConditionClassFlagsValue1, // Warrior
    2: GameDefaults
        .definitionsConditionValueConfigConditionClassFlagsValue2, // Paladin
    4: GameDefaults
        .definitionsConditionValueConfigConditionClassFlagsValue8, // Rogue
    8: GameDefaults
        .definitionsConditionValueConfigConditionClassFlagsValue128, // Mage
  };

  /// trainer_type options
  static const trainerTypeOptions = {
    0: GameDefaults
        .definitionsCreatureEnumsTrainerTypeOptionsValue0, // Class Trainer
    1: GameDefaults
        .definitionsCreatureEnumsTrainerTypeOptionsValue1, // Mount Trainer
    2: GameDefaults
        .definitionsCreatureEnumsTrainerTypeOptionsValue2, // Tradeskill Trainer
    3: GameDefaults
        .definitionsCreatureEnumsTrainerTypeOptionsValue3, // Pet Trainer
  };

  /// trainer_race options
  static const trainerRaceOptions = {
    0: GameDefaults
        .definitionsConditionErrorTypesConditionErrorTypeOptionsValue0, // None
    1: GameDefaults
        .definitionsConditionValueConfigConditionRaceFlagsValue1, // Human
    2: GameDefaults
        .definitionsConditionValueConfigConditionRaceFlagsValue2, // Orc
    3: GameDefaults
        .definitionsConditionValueConfigConditionRaceFlagsValue4, // Dwarf
    4: GameDefaults
        .definitionsConditionValueConfigConditionRaceFlagsValue8, // Night Elf
    5: GameDefaults
        .definitionsConditionValueConfigConditionRaceFlagsValue16, // Undead
    6: GameDefaults
        .definitionsConditionValueConfigConditionRaceFlagsValue32, // Tauren
    7: GameDefaults
        .definitionsConditionValueConfigConditionRaceFlagsValue64, // Gnome
    8: GameDefaults
        .definitionsConditionValueConfigConditionRaceFlagsValue128, // Troll
    10: GameDefaults
        .definitionsConditionValueConfigConditionRaceFlagsValue512, // Blood Elf
    11: GameDefaults
        .definitionsConditionValueConfigConditionRaceFlagsValue1024, // Draenei
  };

  /// trainer_class options
  static const trainerClassOptions = {
    0: GameDefaults
        .definitionsConditionErrorTypesConditionErrorTypeOptionsValue0, // None
    1: GameDefaults
        .definitionsConditionValueConfigConditionClassFlagsValue1, // Warrior
    2: GameDefaults
        .definitionsConditionValueConfigConditionClassFlagsValue2, // Paladin
    3: GameDefaults
        .definitionsConditionValueConfigConditionClassFlagsValue4, // Hunter
    4: GameDefaults
        .definitionsConditionValueConfigConditionClassFlagsValue8, // Rogue
    5: GameDefaults
        .definitionsConditionValueConfigConditionClassFlagsValue16, // Priest
    6: GameDefaults.definitionsConditionValueConfigConditionClassFlagsValue32, // Death Knight
    7: GameDefaults
        .definitionsConditionValueConfigConditionClassFlagsValue64, // Shaman
    8: GameDefaults
        .definitionsConditionValueConfigConditionClassFlagsValue128, // Mage
    9: GameDefaults
        .definitionsConditionValueConfigConditionClassFlagsValue256, // Warlock
    11: GameDefaults
        .definitionsConditionValueConfigConditionClassFlagsValue1024, // Druid
  };

  /// Resistance school options for `creature_template_resistance.School`
  /// (ObjectMgr.cpp rejects `SPELL_SCHOOL_NORMAL = 0`; valid range is 1..6).
  static const resistanceSchoolOptions = {
    1: GameDefaults
        .definitionsCreatureEnumsResistanceSchoolOptionsValue1, // Holy
    2: GameDefaults
        .definitionsCreatureEnumsResistanceSchoolOptionsValue2, // Fire
    3: GameDefaults
        .definitionsCreatureEnumsResistanceSchoolOptionsValue3, // Nature
    4: GameDefaults
        .definitionsCreatureEnumsResistanceSchoolOptionsValue4, // Frost
    5: GameDefaults
        .definitionsCreatureEnumsResistanceSchoolOptionsValue5, // Shadow
    6: GameDefaults
        .definitionsCreatureEnumsResistanceSchoolOptionsValue6, // Arcane
  };

  /// rank options
  static const rankOptions = {
    0: GameDefaults.definitionsCreatureEnumsRankOptionsValue0, // Normal
    1: GameDefaults.definitionsCreatureEnumsRankOptionsValue1, // Elite
    2: GameDefaults.definitionsCreatureEnumsRankOptionsValue2, // Rare Elite
    3: GameDefaults.definitionsCreatureEnumsRankOptionsValue3, // World Boss
    4: GameDefaults.definitionsCreatureEnumsRankOptionsValue4, // Rare
    5: GameDefaults.definitionsCreatureEnumsRankOptionsValue5, // Unknown (present on two historical creatures)
  };

  /// movementType options
  static const movementTypeOptions = {
    0: GameDefaults.definitionsCreatureEnumsMovementTypeOptionsValue0, // Idle
    1: GameDefaults.definitionsCreatureEnumsMovementTypeOptionsValue1, // Random
    2: GameDefaults
        .definitionsCreatureEnumsMovementTypeOptionsValue2, // Waypoint
  };

  /// MaxStanding options
  static const maxStandingOptions = {
    0: GameDefaults
        .definitionsConditionValueConfigConditionReputationRankFlagsValue1, // Hated
    1: GameDefaults
        .definitionsConditionValueConfigConditionReputationRankFlagsValue2, // Hostile
    2: GameDefaults
        .definitionsConditionValueConfigConditionReputationRankFlagsValue4, // Unfriendly
    3: GameDefaults
        .definitionsConditionValueConfigConditionReputationRankFlagsValue8, // Neutral
    4: GameDefaults
        .definitionsConditionValueConfigConditionReputationRankFlagsValue16, // Friendly
    5: GameDefaults
        .definitionsConditionValueConfigConditionReputationRankFlagsValue32, // Honored
    6: GameDefaults
        .definitionsConditionValueConfigConditionReputationRankFlagsValue64, // Revered
    7: GameDefaults
        .definitionsConditionValueConfigConditionReputationRankFlagsValue128, // Exalted
  };

  /// exp attribute-expansion options (expansions)
  static const expansionOptions = {
    0: GameDefaults.definitionsCreatureEnumsExpansionOptionsValue0, // Classic
    1: GameDefaults.definitionsCreatureEnumsExpansionOptionsValue1, // TBC
    2: GameDefaults.definitionsCreatureEnumsExpansionOptionsValue2, // WotLK
  };

  /// dmgschool options
  static const damageSchoolOptions = {
    0: GameDefaults
        .definitionsCreatureEnumsDamageSchoolOptionsValue0, // Physical
    1: GameDefaults
        .definitionsCreatureEnumsResistanceSchoolOptionsValue1, // Holy
    2: GameDefaults
        .definitionsCreatureEnumsResistanceSchoolOptionsValue2, // Fire
    3: GameDefaults
        .definitionsCreatureEnumsResistanceSchoolOptionsValue3, // Nature
    4: GameDefaults
        .definitionsCreatureEnumsResistanceSchoolOptionsValue4, // Frost
    5: GameDefaults
        .definitionsCreatureEnumsResistanceSchoolOptionsValue5, // Shadow
    6: GameDefaults
        .definitionsCreatureEnumsResistanceSchoolOptionsValue6, // Arcane
  };

  /// type options
  static const creatureTypeOptions = {
    0: GameDefaults
        .definitionsConditionErrorTypesConditionErrorTypeOptionsValue0, // None
    1: GameDefaults.definitionsCreatureEnumsCreatureTypeOptionsValue1, // Beast
    2: GameDefaults
        .definitionsCreatureEnumsCreatureTypeOptionsValue2, // Dragonkin
    3: GameDefaults.definitionsCreatureEnumsCreatureTypeOptionsValue3, // Demon
    4: GameDefaults
        .definitionsCreatureEnumsCreatureTypeOptionsValue4, // Elemental
    5: GameDefaults.definitionsCreatureEnumsCreatureTypeOptionsValue5, // Giant
    6: GameDefaults
        .definitionsConditionValueConfigConditionRaceFlagsValue16, // Undead
    7: GameDefaults
        .definitionsCreatureEnumsCreatureTypeOptionsValue7, // Humanoid
    8: GameDefaults
        .definitionsCreatureEnumsCreatureTypeOptionsValue8, // Critter
    9: GameDefaults
        .definitionsCreatureEnumsCreatureTypeOptionsValue9, // Mechanical
    10: GameDefaults
        .definitionsCreatureEnumsCreatureTypeOptionsValue10, // Not Specified
    11: GameDefaults
        .definitionsCreatureEnumsCreatureTypeOptionsValue11, // Totem
    12: GameDefaults
        .definitionsCreatureEnumsCreatureTypeOptionsValue12, // Non-combat Pet
    13: GameDefaults
        .definitionsCreatureEnumsCreatureTypeOptionsValue13, // Gas Cloud
  };

  /// family options (e.g. for hunter pets)
  static const creatureFamilyOptions = {
    0: GameDefaults
        .definitionsConditionErrorTypesConditionErrorTypeOptionsValue0, // None
    1: GameDefaults.definitionsCreatureEnumsCreatureFamilyOptionsValue1, // Wolf
    2: GameDefaults.definitionsCreatureEnumsCreatureFamilyOptionsValue2, // Cat
    3: GameDefaults
        .definitionsCreatureEnumsCreatureFamilyOptionsValue3, // Spider
    4: GameDefaults.definitionsCreatureEnumsCreatureFamilyOptionsValue4, // Bear
    5: GameDefaults.definitionsCreatureEnumsCreatureFamilyOptionsValue5, // Boar
    6: GameDefaults
        .definitionsCreatureEnumsCreatureFamilyOptionsValue6, // Crocolisk
    7: GameDefaults
        .definitionsCreatureEnumsCreatureFamilyOptionsValue7, // Carrion Bird
    8: GameDefaults.definitionsCreatureEnumsCreatureFamilyOptionsValue8, // Crab
    9: GameDefaults
        .definitionsCreatureEnumsCreatureFamilyOptionsValue9, // Gorilla
    10: GameDefaults.definitionsCreatureEnumsCreatureTypeOptionsValue10, // Hidden miscellaneous family; not present in DBC
    11: GameDefaults
        .definitionsCreatureEnumsCreatureFamilyOptionsValue11, // Raptor
    12: GameDefaults
        .definitionsCreatureEnumsCreatureFamilyOptionsValue12, // Tallstrider
    15: GameDefaults
        .definitionsCreatureEnumsCreatureFamilyOptionsValue15, // Felhunter
    16: GameDefaults
        .definitionsCreatureEnumsCreatureFamilyOptionsValue16, // Voidwalker
    17: GameDefaults
        .definitionsCreatureEnumsCreatureFamilyOptionsValue17, // Succubus
    19: GameDefaults
        .definitionsCreatureEnumsCreatureFamilyOptionsValue19, // Doomguard
    20: GameDefaults
        .definitionsCreatureEnumsCreatureFamilyOptionsValue20, // Scorpid
    21: GameDefaults
        .definitionsCreatureEnumsCreatureFamilyOptionsValue21, // Turtle
    23: GameDefaults
        .definitionsCreatureEnumsCreatureFamilyOptionsValue23, // Imp
    24: GameDefaults
        .definitionsCreatureEnumsCreatureFamilyOptionsValue24, // Bat
    25: GameDefaults
        .definitionsCreatureEnumsCreatureFamilyOptionsValue25, // Hyena
    26: GameDefaults
        .definitionsCreatureEnumsCreatureFamilyOptionsValue26, // Bird of Prey
    27: GameDefaults
        .definitionsCreatureEnumsCreatureFamilyOptionsValue27, // Wind Serpent
    28: GameDefaults
        .definitionsCreatureEnumsCreatureFamilyOptionsValue28, // Remote Control
    29: GameDefaults
        .definitionsCreatureEnumsCreatureFamilyOptionsValue29, // Felguard
    30: GameDefaults
        .definitionsCreatureEnumsCreatureFamilyOptionsValue30, // Dragonhawk
    31: GameDefaults
        .definitionsCreatureEnumsCreatureFamilyOptionsValue31, // Ravager
    32: GameDefaults
        .definitionsCreatureEnumsCreatureFamilyOptionsValue32, // Warp Stalker
    33: GameDefaults
        .definitionsCreatureEnumsCreatureFamilyOptionsValue33, // Sporebat
    34: GameDefaults
        .definitionsCreatureEnumsCreatureFamilyOptionsValue34, // Nether Ray
    35: GameDefaults
        .definitionsCreatureEnumsCreatureFamilyOptionsValue35, // Serpent
    37: GameDefaults
        .definitionsCreatureEnumsCreatureFamilyOptionsValue37, // Moth
    38: GameDefaults
        .definitionsCreatureEnumsCreatureFamilyOptionsValue38, // Chimaera
    39: GameDefaults
        .definitionsCreatureEnumsCreatureFamilyOptionsValue39, // Devilsaur
    40: GameDefaults
        .definitionsCreatureEnumsCreatureFamilyOptionsValue40, // Ghoul
    41: GameDefaults
        .definitionsCreatureEnumsCreatureFamilyOptionsValue41, // Silithid
    42: GameDefaults
        .definitionsCreatureEnumsCreatureFamilyOptionsValue42, // Worm
    43: GameDefaults
        .definitionsCreatureEnumsCreatureFamilyOptionsValue43, // Rhino
    44: GameDefaults
        .definitionsCreatureEnumsCreatureFamilyOptionsValue44, // Wasp
    45: GameDefaults
        .definitionsCreatureEnumsCreatureFamilyOptionsValue45, // Core Hound
    46: GameDefaults
        .definitionsCreatureEnumsCreatureFamilyOptionsValue46, // Spirit Beast
  };

  /// RacialLeader / RegenHealth boolean options
  static const booleanOptions = {
    0: GameDefaults
        .definitionsConditionValueConfigConditionBooleanOptionsValue0,
    1: GameDefaults
        .definitionsConditionValueConfigConditionBooleanOptionsValue1,
  };

  /// creature_template_movement.Ground options (CreatureGroundMovementType)
  static const creatureGroundMovementOptions = {
    0: GameDefaults
        .definitionsConditionErrorTypesConditionErrorTypeOptionsValue0,
    1: GameDefaults.definitionsCreatureEnumsCreatureGroundMovementOptionsValue1,
    2: GameDefaults.definitionsCreatureEnumsCreatureGroundMovementOptionsValue2,
  };

  /// creature_template_movement.Flight options (CreatureFlightMovementType)
  static const creatureFlightMovementOptions = {
    0: GameDefaults
        .definitionsConditionErrorTypesConditionErrorTypeOptionsValue0,
    1: GameDefaults.definitionsCreatureEnumsCreatureFlightMovementOptionsValue1,
    2: GameDefaults.definitionsCreatureEnumsCreatureFlightMovementOptionsValue2,
  };

  /// creature_template_movement.Chase options (CreatureChaseMovementType)
  static const creatureChaseMovementOptions = {
    0: GameDefaults.definitionsCreatureEnumsCreatureGroundMovementOptionsValue1,
    1: GameDefaults.definitionsCreatureEnumsCreatureChaseMovementOptionsValue1,
    2: GameDefaults.definitionsCreatureEnumsCreatureChaseMovementOptionsValue2,
  };

  /// creature_template_movement.Random options (CreatureRandomMovementType)
  static const creatureRandomMovementOptions = {
    0: GameDefaults.definitionsCreatureEnumsCreatureRandomMovementOptionsValue0,
    1: GameDefaults.definitionsCreatureEnumsCreatureRandomMovementOptionsValue1,
    2: GameDefaults.definitionsCreatureEnumsCreatureRandomMovementOptionsValue2,
  };
}

// Source: AzerothCore SharedDefines.h, UnitDefines.h

// No, Yes
