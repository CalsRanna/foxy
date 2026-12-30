// Creature Template enum constant definitions

import 'package:foxy_i18n/message.dart';

abstract final class CreatureEnums {
  /// creature_template_addon.visibilityDistanceType
  static const visibilityDistanceTypeOptions = {
    0: FoxyConstMessages.gameCreatureEnumsVisibilityDistanceTypeOptionsValue0,
    1: FoxyConstMessages.gameCreatureEnumsVisibilityDistanceTypeOptionsValue1,
    2: FoxyConstMessages.gameCreatureEnumsVisibilityDistanceTypeOptionsValue2,
    3: FoxyConstMessages.gameCreatureEnumsVisibilityDistanceTypeOptionsValue3,
    4: FoxyConstMessages.gameCreatureEnumsVisibilityDistanceTypeOptionsValue4,
    5: FoxyConstMessages.gameCreatureEnumsVisibilityDistanceTypeOptionsValue5,
  };

  /// unit_class options (AzerothCore CLASSMASK_ALL_CREATURES)
  static const unitClassOptions = {
    1: FoxyConstMessages.gameCreatureEnumsConditionClassFlagsValue1, // Warrior
    2: FoxyConstMessages.gameCreatureEnumsConditionClassFlagsValue2, // Paladin
    4: FoxyConstMessages.gameCreatureEnumsConditionClassFlagsValue8, // Rogue
    8: FoxyConstMessages.gameCreatureEnumsConditionClassFlagsValue128, // Mage
  };

  /// trainer_type options
  static const trainerTypeOptions = {
    0: FoxyConstMessages
        .gameCreatureEnumsTrainerTypeOptionsValue0, // Class Trainer
    1: FoxyConstMessages
        .gameCreatureEnumsTrainerTypeOptionsValue1, // Mount Trainer
    2: FoxyConstMessages
        .gameCreatureEnumsTrainerTypeOptionsValue2, // Tradeskill Trainer
    3: FoxyConstMessages
        .gameCreatureEnumsTrainerTypeOptionsValue3, // Pet Trainer
  };

  /// trainer_race options
  static const trainerRaceOptions = {
    0: FoxyConstMessages
        .gameCreatureEnumsConditionErrorTypeOptionsValue0, // None
    1: FoxyConstMessages.gameCreatureEnumsConditionRaceFlagsValue1, // Human
    2: FoxyConstMessages.gameCreatureEnumsConditionRaceFlagsValue2, // Orc
    3: FoxyConstMessages.gameCreatureEnumsConditionRaceFlagsValue4, // Dwarf
    4: FoxyConstMessages.gameCreatureEnumsConditionRaceFlagsValue8, // Night Elf
    5: FoxyConstMessages.gameCreatureEnumsConditionRaceFlagsValue16, // Undead
    6: FoxyConstMessages.gameCreatureEnumsConditionRaceFlagsValue32, // Tauren
    7: FoxyConstMessages.gameCreatureEnumsConditionRaceFlagsValue64, // Gnome
    8: FoxyConstMessages.gameCreatureEnumsConditionRaceFlagsValue128, // Troll
    10: FoxyConstMessages
        .gameCreatureEnumsConditionRaceFlagsValue512, // Blood Elf
    11: FoxyConstMessages
        .gameCreatureEnumsConditionRaceFlagsValue1024, // Draenei
  };

  /// trainer_class options
  static const trainerClassOptions = {
    0: FoxyConstMessages
        .gameCreatureEnumsConditionErrorTypeOptionsValue0, // None
    1: FoxyConstMessages.gameCreatureEnumsConditionClassFlagsValue1, // Warrior
    2: FoxyConstMessages.gameCreatureEnumsConditionClassFlagsValue2, // Paladin
    3: FoxyConstMessages.gameCreatureEnumsConditionClassFlagsValue4, // Hunter
    4: FoxyConstMessages.gameCreatureEnumsConditionClassFlagsValue8, // Rogue
    5: FoxyConstMessages.gameCreatureEnumsConditionClassFlagsValue16, // Priest
    6: FoxyConstMessages
        .gameCreatureEnumsConditionClassFlagsValue32, // Death Knight
    7: FoxyConstMessages.gameCreatureEnumsConditionClassFlagsValue64, // Shaman
    8: FoxyConstMessages.gameCreatureEnumsConditionClassFlagsValue128, // Mage
    9: FoxyConstMessages
        .gameCreatureEnumsConditionClassFlagsValue256, // Warlock
    11: FoxyConstMessages
        .gameCreatureEnumsConditionClassFlagsValue1024, // Druid
  };

  /// Resistance school options for `creature_template_resistance.School`
  /// (ObjectMgr.cpp rejects `SPELL_SCHOOL_NORMAL = 0`; valid range is 1..6).
  static const resistanceSchoolOptions = {
    1: FoxyConstMessages.gameCreatureEnumsResistanceSchoolOptionsValue1, // Holy
    2: FoxyConstMessages.gameCreatureEnumsResistanceSchoolOptionsValue2, // Fire
    3: FoxyConstMessages
        .gameCreatureEnumsResistanceSchoolOptionsValue3, // Nature
    4: FoxyConstMessages
        .gameCreatureEnumsResistanceSchoolOptionsValue4, // Frost
    5: FoxyConstMessages
        .gameCreatureEnumsResistanceSchoolOptionsValue5, // Shadow
    6: FoxyConstMessages
        .gameCreatureEnumsResistanceSchoolOptionsValue6, // Arcane
  };

  /// rank options
  static const rankOptions = {
    0: FoxyConstMessages.gameCreatureEnumsRankOptionsValue0, // Normal
    1: FoxyConstMessages.gameCreatureEnumsRankOptionsValue1, // Elite
    2: FoxyConstMessages.gameCreatureEnumsRankOptionsValue2, // Rare Elite
    3: FoxyConstMessages.gameCreatureEnumsRankOptionsValue3, // World Boss
    4: FoxyConstMessages.gameCreatureEnumsRankOptionsValue4, // Rare
    5: FoxyConstMessages.gameCreatureEnumsRankOptionsValue5, // Unknown (present on two historical creatures)
  };

  /// movementType options
  static const movementTypeOptions = {
    0: FoxyConstMessages.gameCreatureEnumsMovementTypeOptionsValue0, // Idle
    1: FoxyConstMessages.gameCreatureEnumsMovementTypeOptionsValue1, // Random
    2: FoxyConstMessages.gameCreatureEnumsMovementTypeOptionsValue2, // Waypoint
  };

  /// MaxStanding options
  static const maxStandingOptions = {
    0: FoxyConstMessages
        .gameCreatureEnumsConditionReputationRankFlagsValue1, // Hated
    1: FoxyConstMessages
        .gameCreatureEnumsConditionReputationRankFlagsValue2, // Hostile
    2: FoxyConstMessages
        .gameCreatureEnumsConditionReputationRankFlagsValue4, // Unfriendly
    3: FoxyConstMessages
        .gameCreatureEnumsConditionReputationRankFlagsValue8, // Neutral
    4: FoxyConstMessages
        .gameCreatureEnumsConditionReputationRankFlagsValue16, // Friendly
    5: FoxyConstMessages
        .gameCreatureEnumsConditionReputationRankFlagsValue32, // Honored
    6: FoxyConstMessages
        .gameCreatureEnumsConditionReputationRankFlagsValue64, // Revered
    7: FoxyConstMessages
        .gameCreatureEnumsConditionReputationRankFlagsValue128, // Exalted
  };

  /// exp attribute-expansion options (expansions)
  static const expansionOptions = {
    0: FoxyConstMessages.gameCreatureEnumsExpansionOptionsValue0, // Classic
    1: FoxyConstMessages.gameCreatureEnumsExpansionOptionsValue1, // TBC
    2: FoxyConstMessages.gameCreatureEnumsExpansionOptionsValue2, // WotLK
  };

  /// dmgschool options
  static const damageSchoolOptions = {
    0: FoxyConstMessages.gameCreatureEnumsDamageSchoolOptionsValue0, // Physical
    1: FoxyConstMessages.gameCreatureEnumsResistanceSchoolOptionsValue1, // Holy
    2: FoxyConstMessages.gameCreatureEnumsResistanceSchoolOptionsValue2, // Fire
    3: FoxyConstMessages
        .gameCreatureEnumsResistanceSchoolOptionsValue3, // Nature
    4: FoxyConstMessages
        .gameCreatureEnumsResistanceSchoolOptionsValue4, // Frost
    5: FoxyConstMessages
        .gameCreatureEnumsResistanceSchoolOptionsValue5, // Shadow
    6: FoxyConstMessages
        .gameCreatureEnumsResistanceSchoolOptionsValue6, // Arcane
  };

  /// type options
  static const creatureTypeOptions = {
    0: FoxyConstMessages
        .gameCreatureEnumsConditionErrorTypeOptionsValue0, // None
    1: FoxyConstMessages.gameCreatureEnumsCreatureTypeOptionsValue1, // Beast
    2: FoxyConstMessages
        .gameCreatureEnumsCreatureTypeOptionsValue2, // Dragonkin
    3: FoxyConstMessages.gameCreatureEnumsCreatureTypeOptionsValue3, // Demon
    4: FoxyConstMessages
        .gameCreatureEnumsCreatureTypeOptionsValue4, // Elemental
    5: FoxyConstMessages.gameCreatureEnumsCreatureTypeOptionsValue5, // Giant
    6: FoxyConstMessages.gameCreatureEnumsConditionRaceFlagsValue16, // Undead
    7: FoxyConstMessages.gameCreatureEnumsCreatureTypeOptionsValue7, // Humanoid
    8: FoxyConstMessages.gameCreatureEnumsCreatureTypeOptionsValue8, // Critter
    9: FoxyConstMessages
        .gameCreatureEnumsCreatureTypeOptionsValue9, // Mechanical
    10: FoxyConstMessages
        .gameCreatureEnumsCreatureTypeOptionsValue10, // Not Specified
    11: FoxyConstMessages.gameCreatureEnumsCreatureTypeOptionsValue11, // Totem
    12: FoxyConstMessages
        .gameCreatureEnumsCreatureTypeOptionsValue12, // Non-combat Pet
    13: FoxyConstMessages
        .gameCreatureEnumsCreatureTypeOptionsValue13, // Gas Cloud
  };

  /// family options (e.g. for hunter pets)
  static const creatureFamilyOptions = {
    0: FoxyConstMessages
        .gameCreatureEnumsConditionErrorTypeOptionsValue0, // None
    1: FoxyConstMessages.gameCreatureEnumsCreatureFamilyOptionsValue1, // Wolf
    2: FoxyConstMessages.gameCreatureEnumsCreatureFamilyOptionsValue2, // Cat
    3: FoxyConstMessages.gameCreatureEnumsCreatureFamilyOptionsValue3, // Spider
    4: FoxyConstMessages.gameCreatureEnumsCreatureFamilyOptionsValue4, // Bear
    5: FoxyConstMessages.gameCreatureEnumsCreatureFamilyOptionsValue5, // Boar
    6: FoxyConstMessages
        .gameCreatureEnumsCreatureFamilyOptionsValue6, // Crocolisk
    7: FoxyConstMessages
        .gameCreatureEnumsCreatureFamilyOptionsValue7, // Carrion Bird
    8: FoxyConstMessages.gameCreatureEnumsCreatureFamilyOptionsValue8, // Crab
    9: FoxyConstMessages
        .gameCreatureEnumsCreatureFamilyOptionsValue9, // Gorilla
    10: FoxyConstMessages.gameCreatureEnumsCreatureTypeOptionsValue10, // Hidden miscellaneous family; not present in DBC
    11: FoxyConstMessages
        .gameCreatureEnumsCreatureFamilyOptionsValue11, // Raptor
    12: FoxyConstMessages
        .gameCreatureEnumsCreatureFamilyOptionsValue12, // Tallstrider
    15: FoxyConstMessages
        .gameCreatureEnumsCreatureFamilyOptionsValue15, // Felhunter
    16: FoxyConstMessages
        .gameCreatureEnumsCreatureFamilyOptionsValue16, // Voidwalker
    17: FoxyConstMessages
        .gameCreatureEnumsCreatureFamilyOptionsValue17, // Succubus
    19: FoxyConstMessages
        .gameCreatureEnumsCreatureFamilyOptionsValue19, // Doomguard
    20: FoxyConstMessages
        .gameCreatureEnumsCreatureFamilyOptionsValue20, // Scorpid
    21: FoxyConstMessages
        .gameCreatureEnumsCreatureFamilyOptionsValue21, // Turtle
    23: FoxyConstMessages.gameCreatureEnumsCreatureFamilyOptionsValue23, // Imp
    24: FoxyConstMessages.gameCreatureEnumsCreatureFamilyOptionsValue24, // Bat
    25: FoxyConstMessages
        .gameCreatureEnumsCreatureFamilyOptionsValue25, // Hyena
    26: FoxyConstMessages
        .gameCreatureEnumsCreatureFamilyOptionsValue26, // Bird of Prey
    27: FoxyConstMessages
        .gameCreatureEnumsCreatureFamilyOptionsValue27, // Wind Serpent
    28: FoxyConstMessages
        .gameCreatureEnumsCreatureFamilyOptionsValue28, // Remote Control
    29: FoxyConstMessages
        .gameCreatureEnumsCreatureFamilyOptionsValue29, // Felguard
    30: FoxyConstMessages
        .gameCreatureEnumsCreatureFamilyOptionsValue30, // Dragonhawk
    31: FoxyConstMessages
        .gameCreatureEnumsCreatureFamilyOptionsValue31, // Ravager
    32: FoxyConstMessages
        .gameCreatureEnumsCreatureFamilyOptionsValue32, // Warp Stalker
    33: FoxyConstMessages
        .gameCreatureEnumsCreatureFamilyOptionsValue33, // Sporebat
    34: FoxyConstMessages
        .gameCreatureEnumsCreatureFamilyOptionsValue34, // Nether Ray
    35: FoxyConstMessages
        .gameCreatureEnumsCreatureFamilyOptionsValue35, // Serpent
    37: FoxyConstMessages.gameCreatureEnumsCreatureFamilyOptionsValue37, // Moth
    38: FoxyConstMessages
        .gameCreatureEnumsCreatureFamilyOptionsValue38, // Chimaera
    39: FoxyConstMessages
        .gameCreatureEnumsCreatureFamilyOptionsValue39, // Devilsaur
    40: FoxyConstMessages
        .gameCreatureEnumsCreatureFamilyOptionsValue40, // Ghoul
    41: FoxyConstMessages
        .gameCreatureEnumsCreatureFamilyOptionsValue41, // Silithid
    42: FoxyConstMessages.gameCreatureEnumsCreatureFamilyOptionsValue42, // Worm
    43: FoxyConstMessages
        .gameCreatureEnumsCreatureFamilyOptionsValue43, // Rhino
    44: FoxyConstMessages.gameCreatureEnumsCreatureFamilyOptionsValue44, // Wasp
    45: FoxyConstMessages
        .gameCreatureEnumsCreatureFamilyOptionsValue45, // Core Hound
    46: FoxyConstMessages
        .gameCreatureEnumsCreatureFamilyOptionsValue46, // Spirit Beast
  };

  /// RacialLeader / RegenHealth boolean options
  static const booleanOptions = {
    0: FoxyConstMessages.gameCreatureEnumsConditionBooleanOptionsValue0,
    1: FoxyConstMessages.gameCreatureEnumsConditionBooleanOptionsValue1,
  };

  /// creature_template_movement.Ground options (CreatureGroundMovementType)
  static const creatureGroundMovementOptions = {
    0: FoxyConstMessages.gameCreatureEnumsConditionErrorTypeOptionsValue0,
    1: FoxyConstMessages.gameCreatureEnumsCreatureGroundMovementOptionsValue1,
    2: FoxyConstMessages.gameCreatureEnumsCreatureGroundMovementOptionsValue2,
  };

  /// creature_template_movement.Flight options (CreatureFlightMovementType)
  static const creatureFlightMovementOptions = {
    0: FoxyConstMessages.gameCreatureEnumsConditionErrorTypeOptionsValue0,
    1: FoxyConstMessages.gameCreatureEnumsCreatureFlightMovementOptionsValue1,
    2: FoxyConstMessages.gameCreatureEnumsCreatureFlightMovementOptionsValue2,
  };

  /// creature_template_movement.Chase options (CreatureChaseMovementType)
  static const creatureChaseMovementOptions = {
    0: FoxyConstMessages.gameCreatureEnumsCreatureGroundMovementOptionsValue1,
    1: FoxyConstMessages.gameCreatureEnumsCreatureChaseMovementOptionsValue1,
    2: FoxyConstMessages.gameCreatureEnumsCreatureChaseMovementOptionsValue2,
  };

  /// creature_template_movement.Random options (CreatureRandomMovementType)
  static const creatureRandomMovementOptions = {
    0: FoxyConstMessages.gameCreatureEnumsCreatureRandomMovementOptionsValue0,
    1: FoxyConstMessages.gameCreatureEnumsCreatureRandomMovementOptionsValue1,
    2: FoxyConstMessages.gameCreatureEnumsCreatureRandomMovementOptionsValue2,
  };
}

// Source: AzerothCore SharedDefines.h, UnitDefines.h

// No, Yes
