// Creature Template enum constant definitions

import 'package:foxy_i18n/message.dart';

abstract final class CreatureEnums {
  /// creature_template_addon.visibilityDistanceType
  static const visibilityDistanceTypeOptions = {
    0: FoxyGameCreatureMessages.enumsVisibilityDistanceTypeOptionsValue0,
    1: FoxyGameCreatureMessages.enumsVisibilityDistanceTypeOptionsValue1,
    2: FoxyGameCreatureMessages.enumsVisibilityDistanceTypeOptionsValue2,
    3: FoxyGameCreatureMessages.enumsVisibilityDistanceTypeOptionsValue3,
    4: FoxyGameCreatureMessages.enumsVisibilityDistanceTypeOptionsValue4,
    5: FoxyGameCreatureMessages.enumsVisibilityDistanceTypeOptionsValue5,
  };

  /// unit_class options (AzerothCore CLASSMASK_ALL_CREATURES)
  static const unitClassOptions = {
    1: FoxyGameCreatureMessages.enumsConditionClassFlagsValue1, // Warrior
    2: FoxyGameCreatureMessages.enumsConditionClassFlagsValue2, // Paladin
    4: FoxyGameCreatureMessages.enumsConditionClassFlagsValue8, // Rogue
    8: FoxyGameCreatureMessages.enumsConditionClassFlagsValue128, // Mage
  };

  /// trainer_type options
  static const trainerTypeOptions = {
    0: FoxyGameCreatureMessages.enumsTrainerTypeOptionsValue0, // Class Trainer
    1: FoxyGameCreatureMessages.enumsTrainerTypeOptionsValue1, // Mount Trainer
    2: FoxyGameCreatureMessages
        .enumsTrainerTypeOptionsValue2, // Tradeskill Trainer
    3: FoxyGameCreatureMessages.enumsTrainerTypeOptionsValue3, // Pet Trainer
  };

  /// trainer_race options
  static const trainerRaceOptions = {
    0: FoxyGameCreatureMessages.enumsConditionErrorTypeOptionsValue0, // None
    1: FoxyGameCreatureMessages.enumsConditionRaceFlagsValue1, // Human
    2: FoxyGameCreatureMessages.enumsConditionRaceFlagsValue2, // Orc
    3: FoxyGameCreatureMessages.enumsConditionRaceFlagsValue4, // Dwarf
    4: FoxyGameCreatureMessages.enumsConditionRaceFlagsValue8, // Night Elf
    5: FoxyGameCreatureMessages.enumsConditionRaceFlagsValue16, // Undead
    6: FoxyGameCreatureMessages.enumsConditionRaceFlagsValue32, // Tauren
    7: FoxyGameCreatureMessages.enumsConditionRaceFlagsValue64, // Gnome
    8: FoxyGameCreatureMessages.enumsConditionRaceFlagsValue128, // Troll
    10: FoxyGameCreatureMessages.enumsConditionRaceFlagsValue512, // Blood Elf
    11: FoxyGameCreatureMessages.enumsConditionRaceFlagsValue1024, // Draenei
  };

  /// trainer_class options
  static const trainerClassOptions = {
    0: FoxyGameCreatureMessages.enumsConditionErrorTypeOptionsValue0, // None
    1: FoxyGameCreatureMessages.enumsConditionClassFlagsValue1, // Warrior
    2: FoxyGameCreatureMessages.enumsConditionClassFlagsValue2, // Paladin
    3: FoxyGameCreatureMessages.enumsConditionClassFlagsValue4, // Hunter
    4: FoxyGameCreatureMessages.enumsConditionClassFlagsValue8, // Rogue
    5: FoxyGameCreatureMessages.enumsConditionClassFlagsValue16, // Priest
    6: FoxyGameCreatureMessages.enumsConditionClassFlagsValue32, // Death Knight
    7: FoxyGameCreatureMessages.enumsConditionClassFlagsValue64, // Shaman
    8: FoxyGameCreatureMessages.enumsConditionClassFlagsValue128, // Mage
    9: FoxyGameCreatureMessages.enumsConditionClassFlagsValue256, // Warlock
    11: FoxyGameCreatureMessages.enumsConditionClassFlagsValue1024, // Druid
  };

  /// Resistance school options for `creature_template_resistance.School`
  /// (ObjectMgr.cpp rejects `SPELL_SCHOOL_NORMAL = 0`; valid range is 1..6).
  static const resistanceSchoolOptions = {
    1: FoxyGameCreatureMessages.enumsResistanceSchoolOptionsValue1, // Holy
    2: FoxyGameCreatureMessages.enumsResistanceSchoolOptionsValue2, // Fire
    3: FoxyGameCreatureMessages.enumsResistanceSchoolOptionsValue3, // Nature
    4: FoxyGameCreatureMessages.enumsResistanceSchoolOptionsValue4, // Frost
    5: FoxyGameCreatureMessages.enumsResistanceSchoolOptionsValue5, // Shadow
    6: FoxyGameCreatureMessages.enumsResistanceSchoolOptionsValue6, // Arcane
  };

  /// rank options
  static const rankOptions = {
    0: FoxyGameCreatureMessages.enumsRankOptionsValue0, // Normal
    1: FoxyGameCreatureMessages.enumsRankOptionsValue1, // Elite
    2: FoxyGameCreatureMessages.enumsRankOptionsValue2, // Rare Elite
    3: FoxyGameCreatureMessages.enumsRankOptionsValue3, // World Boss
    4: FoxyGameCreatureMessages.enumsRankOptionsValue4, // Rare
    5: FoxyGameCreatureMessages.enumsRankOptionsValue5, // Unknown (present on two historical creatures)
  };

  /// movementType options
  static const movementTypeOptions = {
    0: FoxyGameCreatureMessages.enumsMovementTypeOptionsValue0, // Idle
    1: FoxyGameCreatureMessages.enumsMovementTypeOptionsValue1, // Random
    2: FoxyGameCreatureMessages.enumsMovementTypeOptionsValue2, // Waypoint
  };

  /// MaxStanding options
  static const maxStandingOptions = {
    0: FoxyGameCreatureMessages
        .enumsConditionReputationRankFlagsValue1, // Hated
    1: FoxyGameCreatureMessages
        .enumsConditionReputationRankFlagsValue2, // Hostile
    2: FoxyGameCreatureMessages
        .enumsConditionReputationRankFlagsValue4, // Unfriendly
    3: FoxyGameCreatureMessages
        .enumsConditionReputationRankFlagsValue8, // Neutral
    4: FoxyGameCreatureMessages
        .enumsConditionReputationRankFlagsValue16, // Friendly
    5: FoxyGameCreatureMessages
        .enumsConditionReputationRankFlagsValue32, // Honored
    6: FoxyGameCreatureMessages
        .enumsConditionReputationRankFlagsValue64, // Revered
    7: FoxyGameCreatureMessages
        .enumsConditionReputationRankFlagsValue128, // Exalted
  };

  /// exp attribute-expansion options (expansions)
  static const expansionOptions = {
    0: FoxyGameCreatureMessages.enumsExpansionOptionsValue0, // Classic
    1: FoxyGameCreatureMessages.enumsExpansionOptionsValue1, // TBC
    2: FoxyGameCreatureMessages.enumsExpansionOptionsValue2, // WotLK
  };

  /// dmgschool options
  static const damageSchoolOptions = {
    0: FoxyGameCreatureMessages.enumsDamageSchoolOptionsValue0, // Physical
    1: FoxyGameCreatureMessages.enumsResistanceSchoolOptionsValue1, // Holy
    2: FoxyGameCreatureMessages.enumsResistanceSchoolOptionsValue2, // Fire
    3: FoxyGameCreatureMessages.enumsResistanceSchoolOptionsValue3, // Nature
    4: FoxyGameCreatureMessages.enumsResistanceSchoolOptionsValue4, // Frost
    5: FoxyGameCreatureMessages.enumsResistanceSchoolOptionsValue5, // Shadow
    6: FoxyGameCreatureMessages.enumsResistanceSchoolOptionsValue6, // Arcane
  };

  /// type options
  static const creatureTypeOptions = {
    0: FoxyGameCreatureMessages.enumsConditionErrorTypeOptionsValue0, // None
    1: FoxyGameCreatureMessages.enumsCreatureTypeOptionsValue1, // Beast
    2: FoxyGameCreatureMessages.enumsCreatureTypeOptionsValue2, // Dragonkin
    3: FoxyGameCreatureMessages.enumsCreatureTypeOptionsValue3, // Demon
    4: FoxyGameCreatureMessages.enumsCreatureTypeOptionsValue4, // Elemental
    5: FoxyGameCreatureMessages.enumsCreatureTypeOptionsValue5, // Giant
    6: FoxyGameCreatureMessages.enumsConditionRaceFlagsValue16, // Undead
    7: FoxyGameCreatureMessages.enumsCreatureTypeOptionsValue7, // Humanoid
    8: FoxyGameCreatureMessages.enumsCreatureTypeOptionsValue8, // Critter
    9: FoxyGameCreatureMessages.enumsCreatureTypeOptionsValue9, // Mechanical
    10: FoxyGameCreatureMessages
        .enumsCreatureTypeOptionsValue10, // Not Specified
    11: FoxyGameCreatureMessages.enumsCreatureTypeOptionsValue11, // Totem
    12: FoxyGameCreatureMessages
        .enumsCreatureTypeOptionsValue12, // Non-combat Pet
    13: FoxyGameCreatureMessages.enumsCreatureTypeOptionsValue13, // Gas Cloud
  };

  /// family options (e.g. for hunter pets)
  static const creatureFamilyOptions = {
    0: FoxyGameCreatureMessages.enumsConditionErrorTypeOptionsValue0, // None
    1: FoxyGameCreatureMessages.enumsCreatureFamilyOptionsValue1, // Wolf
    2: FoxyGameCreatureMessages.enumsCreatureFamilyOptionsValue2, // Cat
    3: FoxyGameCreatureMessages.enumsCreatureFamilyOptionsValue3, // Spider
    4: FoxyGameCreatureMessages.enumsCreatureFamilyOptionsValue4, // Bear
    5: FoxyGameCreatureMessages.enumsCreatureFamilyOptionsValue5, // Boar
    6: FoxyGameCreatureMessages.enumsCreatureFamilyOptionsValue6, // Crocolisk
    7: FoxyGameCreatureMessages
        .enumsCreatureFamilyOptionsValue7, // Carrion Bird
    8: FoxyGameCreatureMessages.enumsCreatureFamilyOptionsValue8, // Crab
    9: FoxyGameCreatureMessages.enumsCreatureFamilyOptionsValue9, // Gorilla
    10: FoxyGameCreatureMessages.enumsCreatureTypeOptionsValue10, // Hidden miscellaneous family; not present in DBC
    11: FoxyGameCreatureMessages.enumsCreatureFamilyOptionsValue11, // Raptor
    12: FoxyGameCreatureMessages
        .enumsCreatureFamilyOptionsValue12, // Tallstrider
    15: FoxyGameCreatureMessages.enumsCreatureFamilyOptionsValue15, // Felhunter
    16: FoxyGameCreatureMessages
        .enumsCreatureFamilyOptionsValue16, // Voidwalker
    17: FoxyGameCreatureMessages.enumsCreatureFamilyOptionsValue17, // Succubus
    19: FoxyGameCreatureMessages.enumsCreatureFamilyOptionsValue19, // Doomguard
    20: FoxyGameCreatureMessages.enumsCreatureFamilyOptionsValue20, // Scorpid
    21: FoxyGameCreatureMessages.enumsCreatureFamilyOptionsValue21, // Turtle
    23: FoxyGameCreatureMessages.enumsCreatureFamilyOptionsValue23, // Imp
    24: FoxyGameCreatureMessages.enumsCreatureFamilyOptionsValue24, // Bat
    25: FoxyGameCreatureMessages.enumsCreatureFamilyOptionsValue25, // Hyena
    26: FoxyGameCreatureMessages
        .enumsCreatureFamilyOptionsValue26, // Bird of Prey
    27: FoxyGameCreatureMessages
        .enumsCreatureFamilyOptionsValue27, // Wind Serpent
    28: FoxyGameCreatureMessages
        .enumsCreatureFamilyOptionsValue28, // Remote Control
    29: FoxyGameCreatureMessages.enumsCreatureFamilyOptionsValue29, // Felguard
    30: FoxyGameCreatureMessages
        .enumsCreatureFamilyOptionsValue30, // Dragonhawk
    31: FoxyGameCreatureMessages.enumsCreatureFamilyOptionsValue31, // Ravager
    32: FoxyGameCreatureMessages
        .enumsCreatureFamilyOptionsValue32, // Warp Stalker
    33: FoxyGameCreatureMessages.enumsCreatureFamilyOptionsValue33, // Sporebat
    34: FoxyGameCreatureMessages
        .enumsCreatureFamilyOptionsValue34, // Nether Ray
    35: FoxyGameCreatureMessages.enumsCreatureFamilyOptionsValue35, // Serpent
    37: FoxyGameCreatureMessages.enumsCreatureFamilyOptionsValue37, // Moth
    38: FoxyGameCreatureMessages.enumsCreatureFamilyOptionsValue38, // Chimaera
    39: FoxyGameCreatureMessages.enumsCreatureFamilyOptionsValue39, // Devilsaur
    40: FoxyGameCreatureMessages.enumsCreatureFamilyOptionsValue40, // Ghoul
    41: FoxyGameCreatureMessages.enumsCreatureFamilyOptionsValue41, // Silithid
    42: FoxyGameCreatureMessages.enumsCreatureFamilyOptionsValue42, // Worm
    43: FoxyGameCreatureMessages.enumsCreatureFamilyOptionsValue43, // Rhino
    44: FoxyGameCreatureMessages.enumsCreatureFamilyOptionsValue44, // Wasp
    45: FoxyGameCreatureMessages
        .enumsCreatureFamilyOptionsValue45, // Core Hound
    46: FoxyGameCreatureMessages
        .enumsCreatureFamilyOptionsValue46, // Spirit Beast
  };

  /// RacialLeader / RegenHealth boolean options
  static const booleanOptions = {
    0: FoxyGameCreatureMessages.enumsConditionBooleanOptionsValue0,
    1: FoxyGameCreatureMessages.enumsConditionBooleanOptionsValue1,
  };

  /// creature_template_movement.Ground options (CreatureGroundMovementType)
  static const creatureGroundMovementOptions = {
    0: FoxyGameCreatureMessages.enumsConditionErrorTypeOptionsValue0,
    1: FoxyGameCreatureMessages.enumsCreatureGroundMovementOptionsValue1,
    2: FoxyGameCreatureMessages.enumsCreatureGroundMovementOptionsValue2,
  };

  /// creature_template_movement.Flight options (CreatureFlightMovementType)
  static const creatureFlightMovementOptions = {
    0: FoxyGameCreatureMessages.enumsConditionErrorTypeOptionsValue0,
    1: FoxyGameCreatureMessages.enumsCreatureFlightMovementOptionsValue1,
    2: FoxyGameCreatureMessages.enumsCreatureFlightMovementOptionsValue2,
  };

  /// creature_template_movement.Chase options (CreatureChaseMovementType)
  static const creatureChaseMovementOptions = {
    0: FoxyGameCreatureMessages.enumsCreatureGroundMovementOptionsValue1,
    1: FoxyGameCreatureMessages.enumsCreatureChaseMovementOptionsValue1,
    2: FoxyGameCreatureMessages.enumsCreatureChaseMovementOptionsValue2,
  };

  /// creature_template_movement.Random options (CreatureRandomMovementType)
  static const creatureRandomMovementOptions = {
    0: FoxyGameCreatureMessages.enumsCreatureRandomMovementOptionsValue0,
    1: FoxyGameCreatureMessages.enumsCreatureRandomMovementOptionsValue1,
    2: FoxyGameCreatureMessages.enumsCreatureRandomMovementOptionsValue2,
  };
}

// Source: AzerothCore SharedDefines.h, UnitDefines.h

// No, Yes
