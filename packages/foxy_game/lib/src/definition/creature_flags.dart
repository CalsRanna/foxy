// Creature Template flag constant definitions
// Source: AzerothCore SharedDefines.h, UnitDefines.h

import 'package:foxy_game/game_defaults.dart';
import 'package:foxy_game/src/definition/flag_item.dart';

abstract final class CreatureFlags {
  /// Creature::LoadTemplateImmunities uses bit i for DispelType i.
  static const dispelTypeMaskOptions = [
    FlagItem(
      1 << 0,
      GameDefaults
          .definitionsConditionErrorTypesConditionErrorTypeOptionsValue0,
    ),
    FlagItem(1 << 1, GameDefaults.definitionsCreatureFlagsMagic),
    FlagItem(1 << 2, GameDefaults.definitionsCreatureFlagsCurse),
    FlagItem(1 << 3, GameDefaults.definitionsCreatureFlagsDiseases),
    FlagItem(1 << 4, GameDefaults.definitionsCreatureFlagsPoison),
    FlagItem(1 << 5, GameDefaults.definitionsCreatureFlagsDive),
    FlagItem(1 << 6, GameDefaults.definitionsCreatureFlagsInvisible),
    FlagItem(1 << 7, GameDefaults.definitionsCreatureFlagsAll),
    FlagItem(1 << 8, GameDefaults.definitionsCreatureFlagsSpecialNpc),
    FlagItem(1 << 9, GameDefaults.definitionsCreatureFlagsInfuriating),
    FlagItem(1 << 10, GameDefaults.definitionsCreatureFlagsZgCoins),
    FlagItem(1 << 11, GameDefaults.definitionsCreatureFlagsOldVersionNotUsed),
  ];

  /// GroupAIFlags in AzerothCore's CreatureGroups.h.
  static const formationOptions = [
    FlagItem(
      0x001,
      GameDefaults.definitionsCreatureFlagsFormationOptionsValue1,
    ),
    FlagItem(
      0x002,
      GameDefaults.definitionsCreatureFlagsFormationOptionsValue2,
    ),
    FlagItem(
      0x004,
      GameDefaults.definitionsCreatureFlagsFormationOptionsValue4,
    ),
    FlagItem(
      0x008,
      GameDefaults.definitionsCreatureFlagsFormationOptionsValue8,
    ),
    FlagItem(
      0x010,
      GameDefaults.definitionsCreatureFlagsFormationOptionsValue16,
    ),
    FlagItem(
      0x020,
      GameDefaults.definitionsCreatureFlagsFormationOptionsValue32,
    ),
    FlagItem(
      0x200,
      GameDefaults.definitionsCreatureFlagsFormationOptionsValue512,
    ),
  ];

  /// Unit-flag options
  static const unitFlagOptions = [
    FlagItem(
      0x00000001,
      GameDefaults.definitionsCreatureFlagsUnitFlagOptionsValue1,
    ), // Server Controlled
    FlagItem(
      0x00000002,
      GameDefaults.definitionsCreatureFlagsUnitFlagOptionsValue2,
    ), // Non Attackable
    FlagItem(
      0x00000004,
      GameDefaults.definitionsCreatureFlagsUnitFlagOptionsValue4,
    ), // Disable Move
    FlagItem(
      0x00000008,
      GameDefaults.definitionsCreatureFlagsUnitFlagOptionsValue8,
    ), // Player Controlled
    FlagItem(
      0x00000010,
      GameDefaults.definitionsCreatureFlagsUnitFlagOptionsValue16,
    ), // Rename
    FlagItem(
      0x00000020,
      GameDefaults.definitionsCreatureFlagsUnitFlagOptionsValue32,
    ), // Preparation
    FlagItem(0x00000040, 'UNK_6'),
    FlagItem(
      0x00000080,
      GameDefaults.definitionsCreatureFlagsUnitFlagOptionsValue128,
    ), // Not Attackable 1
    FlagItem(
      0x00000100,
      GameDefaults.definitionsCreatureFlagsUnitFlagOptionsValue256,
    ), // Immune To PC
    FlagItem(
      0x00000200,
      GameDefaults.definitionsCreatureFlagsUnitFlagOptionsValue512,
    ), // Immune To NPC
    FlagItem(
      0x00000400,
      GameDefaults.definitionsCreatureFlagsUnitFlagOptionsValue1024,
    ), // Looting
    FlagItem(
      0x00000800,
      GameDefaults.definitionsCreatureFlagsUnitFlagOptionsValue2048,
    ), // Pet In Combat
    FlagItem(0x00001000, 'PVP'),
    FlagItem(
      0x00002000,
      GameDefaults.definitionsCreatureFlagsUnitFlagOptionsValue8192,
    ), // Silenced
    FlagItem(
      0x00004000,
      GameDefaults.definitionsCreatureFlagsUnitFlagOptionsValue16384,
    ), // Cannot Swim
    FlagItem(
      0x00008000,
      GameDefaults.definitionsCreatureFlagsUnitFlagOptionsValue32768,
    ), // Swimming
    FlagItem(
      0x00010000,
      GameDefaults.definitionsCreatureFlagsUnitFlagOptionsValue65536,
    ), // Not Attackable 2
    FlagItem(
      0x00020000,
      GameDefaults.definitionsCreatureFlagsUnitFlagOptionsValue131072,
    ), // Pacified
    FlagItem(
      0x00040000,
      GameDefaults.definitionsConditionValueConfigConditionUnitStateFlagsValue8,
    ), // Stunned
    FlagItem(
      0x00080000,
      GameDefaults.definitionsCreatureFlagsUnitFlagOptionsValue524288,
    ), // In Combat
    FlagItem(
      0x00100000,
      GameDefaults.definitionsCreatureFlagsUnitFlagOptionsValue1048576,
    ), // Taxi Flight
    FlagItem(
      0x00200000,
      GameDefaults.definitionsCreatureFlagsUnitFlagOptionsValue2097152,
    ), // Disarmed
    FlagItem(
      0x00400000,
      GameDefaults.definitionsCreatureFlagsUnitFlagOptionsValue4194304,
    ), // Confused
    FlagItem(
      0x00800000,
      GameDefaults.definitionsCreatureFlagsUnitFlagOptionsValue8388608,
    ), // Fleeing
    FlagItem(
      0x01000000,
      GameDefaults.definitionsCreatureFlagsUnitFlagOptionsValue16777216,
    ), // Possessed
    FlagItem(
      0x02000000,
      GameDefaults.definitionsCreatureFlagsUnitFlagOptionsValue33554432,
    ), // Not Selectable
    FlagItem(
      0x04000000,
      GameDefaults.definitionsCreatureFlagsUnitFlagOptionsValue67108864,
    ), // Skinnable
    FlagItem(
      0x08000000,
      GameDefaults.definitionsCreatureFlagsUnitFlagOptionsValue134217728,
    ), // Mount
    FlagItem(0x10000000, 'UNK_28'),
    FlagItem(
      0x20000000,
      GameDefaults.definitionsCreatureFlagsUnitFlagOptionsValue536870912,
    ), // Prevent Emotes From Chat Text
    FlagItem(
      0x40000000,
      GameDefaults.definitionsCreatureFlagsUnitFlagOptionsValue1073741824,
    ), // Sheathe
    FlagItem(
      0x80000000,
      GameDefaults.definitionsCreatureFlagsUnitFlagOptionsValue2147483648,
    ), // Immune
  ];

  /// Unit-flag2 options
  static const unitFlag2Options = [
    FlagItem(
      0x00000001,
      GameDefaults.definitionsCreatureFlagsUnitFlag2OptionsValue1,
    ), // Feign Death
    FlagItem(
      0x00000002,
      GameDefaults.definitionsCreatureFlagsUnitFlag2OptionsValue2,
    ), // Hide Body
    FlagItem(
      0x00000004,
      GameDefaults.definitionsCreatureFlagsUnitFlag2OptionsValue4,
    ), // Ignore Reputation
    FlagItem(
      0x00000008,
      GameDefaults.definitionsCreatureFlagsUnitFlag2OptionsValue8,
    ), // Comprehend Lang
    FlagItem(
      0x00000010,
      GameDefaults.definitionsCreatureFlagsUnitFlag2OptionsValue16,
    ), // Mirror Image
    FlagItem(
      0x00000020,
      GameDefaults.definitionsCreatureFlagsUnitFlag2OptionsValue32,
    ), // Do Not Fade In
    FlagItem(
      0x00000040,
      GameDefaults.definitionsCreatureFlagsUnitFlag2OptionsValue64,
    ), // Force Movement
    FlagItem(
      0x00000080,
      GameDefaults.definitionsCreatureFlagsUnitFlag2OptionsValue128,
    ), // Disarm Offhand
    FlagItem(
      0x00000100,
      GameDefaults.definitionsCreatureFlagsUnitFlag2OptionsValue256,
    ), // Disable Pred Stats
    FlagItem(
      0x00000400,
      GameDefaults.definitionsCreatureFlagsUnitFlag2OptionsValue1024,
    ), // Disarm Ranged
    FlagItem(
      0x00000800,
      GameDefaults.definitionsCreatureFlagsUnitFlag2OptionsValue2048,
    ), // Regenerate Power
    FlagItem(
      0x00001000,
      GameDefaults.definitionsCreatureFlagsUnitFlag2OptionsValue4096,
    ), // Restrict Party Interaction
    FlagItem(
      0x00002000,
      GameDefaults.definitionsCreatureFlagsUnitFlag2OptionsValue8192,
    ), // Prevent Spell Click
    FlagItem(
      0x00004000,
      GameDefaults.definitionsCreatureFlagsUnitFlag2OptionsValue16384,
    ), // Allow Enemy Interact
    FlagItem(
      0x00008000,
      GameDefaults.definitionsCreatureFlagsUnitFlag2OptionsValue32768,
    ), // Cannot Turn
    FlagItem(0x00010000, 'UNK2'),
    FlagItem(
      0x00020000,
      GameDefaults.definitionsCreatureFlagsUnitFlag2OptionsValue131072,
    ), // Play Death Anim
    FlagItem(
      0x00040000,
      GameDefaults.definitionsCreatureFlagsUnitFlag2OptionsValue262144,
    ), // Allow Cheat Spells
    FlagItem(
      0x01000000,
      GameDefaults.definitionsCreatureFlagsUnitFlag2OptionsValue16777216,
    ), // Unused 6
  ];

  /// Immunity-spell-type options
  static const spellSchoolImmuneMaskOptions = [
    FlagItem(
      0x01,
      GameDefaults.definitionsCreatureEnumsDamageSchoolOptionsValue0,
    ), // Physical
    FlagItem(
      0x02,
      GameDefaults.definitionsCreatureEnumsResistanceSchoolOptionsValue1,
    ), // Holy
    FlagItem(
      0x04,
      GameDefaults.definitionsCreatureEnumsResistanceSchoolOptionsValue2,
    ), // Fire
    FlagItem(
      0x08,
      GameDefaults.definitionsCreatureEnumsResistanceSchoolOptionsValue3,
    ), // Nature
    FlagItem(
      0x10,
      GameDefaults.definitionsCreatureEnumsResistanceSchoolOptionsValue4,
    ), // Frost
    FlagItem(
      0x20,
      GameDefaults.definitionsCreatureEnumsResistanceSchoolOptionsValue5,
    ), // Shadow
    FlagItem(
      0x40,
      GameDefaults.definitionsCreatureEnumsResistanceSchoolOptionsValue6,
    ), // Arcane
  ];

  /// NPC-flag options
  static const npcFlagOptions = [
    FlagItem(
      0x00000001,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue1,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue12,
    ), // Gossip
    FlagItem(
      0x00000002,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue2,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue12,
    ), // Quest Giver
    FlagItem(0x00000004, 'UNK1'),
    FlagItem(0x00000008, 'UNK2'),
    FlagItem(
      0x00000010,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue16,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue16,
    ), // Trainer
    FlagItem(
      0x00000020,
      GameDefaults.definitionsCreatureEnumsTrainerTypeOptionsValue0,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue16,
    ), // Class Trainer
    FlagItem(
      0x00000040,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue64,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue16,
    ), // Profession Trainer
    FlagItem(
      0x00000080,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue128,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue128,
    ), // Vendor
    FlagItem(
      0x00000100,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue256,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue128,
    ), // Vendor Ammo
    FlagItem(
      0x00000200,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue512,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue128,
    ), // Vendor Food
    FlagItem(
      0x00000400,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue1024,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue128,
    ), // Vendor Poison
    FlagItem(
      0x00000800,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue2048,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue128,
    ), // Vendor Reagent
    FlagItem(
      0x00001000,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue4096,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue40962,
    ), // Repair
    FlagItem(
      0x00002000,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue8192,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue40962,
    ), // Flight Master
    FlagItem(
      0x00004000,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue16384,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue40962,
    ), // Spirit Healer
    FlagItem(
      0x00008000,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue32768,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue40962,
    ), // Spirit Guide
    FlagItem(
      0x00010000,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue65536,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue40962,
    ), // Innkeeper
    FlagItem(
      0x00020000,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue131072,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue40962,
    ), // Banker
    FlagItem(
      0x00040000,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue262144,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue40962,
    ), // Petitioner
    FlagItem(
      0x00080000,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue524288,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue40962,
    ), // Tabard Designer
    FlagItem(
      0x00100000,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue1048576,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue40962,
    ), // Battlemaster
    FlagItem(
      0x00200000,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue2097152,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue40962,
    ), // Auctioneer
    FlagItem(
      0x00400000,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue4194304,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue40962,
    ), // Stable Master
    FlagItem(
      0x00800000,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue8388608,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue40962,
    ), // Guild Banker
    FlagItem(
      0x01000000,
      GameDefaults
          .definitionsConditionSourceTypesConditionSourceTypeOptionsValue18,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue16777216,
    ), // Spellclick
    FlagItem(
      0x02000000,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue33554432,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue16777216,
    ), // Player Vehicle
    FlagItem(
      0x04000000,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue67108864,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue40962,
    ), // Mailbox
  ];

  /// Immunity-mechanic mask options for `creature_immunities.MechanicsMask`
  /// (`1 << mechanic` from SharedDefines.h `enum Mechanics`, 1..36).
  static const mechanicImmuneMaskOptions = [
    FlagItem(
      0x0000000002,
      GameDefaults.definitionsCreatureFlagsMechanicImmuneMaskOptionsValue2,
    ), // MECHANIC_CHARM = 1
    FlagItem(
      0x0000000004,
      GameDefaults.definitionsCreatureFlagsMechanicImmuneMaskOptionsValue4,
    ), // MECHANIC_DISORIENTED = 2
    FlagItem(
      0x0000000008,
      GameDefaults.definitionsCreatureFlagsUnitFlagOptionsValue2097152,
    ), // MECHANIC_DISARM = 3
    FlagItem(
      0x0000000010,
      GameDefaults.definitionsCreatureFlagsMechanicImmuneMaskOptionsValue16,
    ), // MECHANIC_DISTRACT = 4
    FlagItem(
      0x0000000020,
      GameDefaults.definitionsCreatureFlagsUnitFlagOptionsValue8388608,
    ), // MECHANIC_FEAR = 5
    FlagItem(
      0x0000000040,
      GameDefaults.definitionsCreatureFlagsMechanicImmuneMaskOptionsValue64,
    ), // MECHANIC_GRIP = 6
    FlagItem(
      0x0000000080,
      GameDefaults
          .definitionsConditionValueConfigConditionUnitStateFlagsValue1024,
    ), // MECHANIC_ROOT = 7
    FlagItem(
      0x0000000100,
      GameDefaults.definitionsCreatureFlagsMechanicImmuneMaskOptionsValue256,
    ), // MECHANIC_SLOW_ATTACK = 8
    FlagItem(
      0x0000000200,
      GameDefaults.definitionsCreatureFlagsUnitFlagOptionsValue8192,
    ), // MECHANIC_SILENCE = 9
    FlagItem(
      0x0000000400,
      GameDefaults.definitionsConditionValueConfigSleep,
    ), // MECHANIC_SLEEP = 10
    FlagItem(
      0x0000000800,
      GameDefaults.definitionsCreatureFlagsMechanicImmuneMaskOptionsValue2048,
    ), // MECHANIC_SNARE = 11
    FlagItem(
      0x0000001000,
      GameDefaults.definitionsConditionValueConfigConditionUnitStateFlagsValue8,
    ), // MECHANIC_STUN = 12
    FlagItem(
      0x0000002000,
      GameDefaults.definitionsCreatureFlagsMechanicImmuneMaskOptionsValue8192,
    ), // MECHANIC_FREEZE = 13
    FlagItem(
      0x0000004000,
      GameDefaults.definitionsCreatureFlagsMechanicImmuneMaskOptionsValue16384,
    ), // MECHANIC_KNOCKOUT = 14
    FlagItem(
      0x0000008000,
      GameDefaults.definitionsCreatureFlagsMechanicImmuneMaskOptionsValue32768,
    ), // MECHANIC_BLEED = 15
    FlagItem(
      0x0000010000,
      GameDefaults.definitionsCreatureFlagsMechanicImmuneMaskOptionsValue65536,
    ), // MECHANIC_BANDAGE = 16
    FlagItem(
      0x0000020000,
      GameDefaults.definitionsCreatureFlagsMechanicImmuneMaskOptionsValue131072,
    ), // MECHANIC_POLYMORPH = 17
    FlagItem(
      0x0000040000,
      GameDefaults.definitionsCreatureFlagsMechanicImmuneMaskOptionsValue262144,
    ), // MECHANIC_BANISH = 18
    FlagItem(
      0x0000080000,
      GameDefaults.definitionsCreatureFlagsMechanicImmuneMaskOptionsValue524288,
    ), // MECHANIC_SHIELD = 19
    FlagItem(
      0x0000100000,
      GameDefaults
          .definitionsCreatureFlagsMechanicImmuneMaskOptionsValue1048576,
    ), // MECHANIC_SHACKLE = 20
    FlagItem(
      0x0000200000,
      GameDefaults.definitionsCreatureFlagsUnitFlagOptionsValue134217728,
    ), // MECHANIC_MOUNT = 21
    FlagItem(
      0x0000400000,
      GameDefaults
          .definitionsCreatureFlagsMechanicImmuneMaskOptionsValue4194304,
    ), // MECHANIC_INFECTED = 22
    FlagItem(
      0x0000800000,
      GameDefaults
          .definitionsCreatureFlagsMechanicImmuneMaskOptionsValue8388608,
    ), // MECHANIC_TURN = 23
    FlagItem(
      0x0001000000,
      GameDefaults
          .definitionsCreatureFlagsMechanicImmuneMaskOptionsValue16777216,
    ), // MECHANIC_HORROR = 24
    FlagItem(
      0x0002000000,
      GameDefaults
          .definitionsCreatureFlagsMechanicImmuneMaskOptionsValue33554432,
    ), // MECHANIC_INVULNERABILITY = 25
    FlagItem(
      0x0004000000,
      GameDefaults
          .definitionsCreatureFlagsMechanicImmuneMaskOptionsValue67108864,
    ), // MECHANIC_INTERRUPT = 26
    FlagItem(
      0x0008000000,
      GameDefaults
          .definitionsCreatureFlagsMechanicImmuneMaskOptionsValue134217728,
    ), // MECHANIC_DAZE = 27
    FlagItem(
      0x0010000000,
      GameDefaults
          .definitionsCreatureFlagsMechanicImmuneMaskOptionsValue268435456,
    ), // MECHANIC_DISCOVERY = 28
    FlagItem(
      0x0020000000,
      GameDefaults
          .definitionsCreatureFlagsMechanicImmuneMaskOptionsValue536870912,
    ), // MECHANIC_IMMUNE_SHIELD = 29
    FlagItem(
      0x0040000000,
      GameDefaults
          .definitionsCreatureFlagsMechanicImmuneMaskOptionsValue1073741824,
    ), // MECHANIC_SAPPED = 30
    FlagItem(
      0x0080000000,
      GameDefaults
          .definitionsCreatureFlagsMechanicImmuneMaskOptionsValue2147483648,
    ), // MECHANIC_ENRAGED = 31
    FlagItem(
      0x0100000000,
      GameDefaults
          .definitionsCreatureFlagsMechanicImmuneMaskOptionsValue4294967296,
    ), // MECHANIC_WOUNDED = 32
    FlagItem(
      0x0200000000,
      GameDefaults
          .definitionsCreatureFlagsMechanicImmuneMaskOptionsValue8589934592,
    ), // MECHANIC_INFECTED_2 = 33
    FlagItem(
      0x0400000000,
      GameDefaults
          .definitionsCreatureFlagsMechanicImmuneMaskOptionsValue17179869184,
    ), // MECHANIC_INFECTED_3 = 34
    FlagItem(
      0x0800000000,
      GameDefaults
          .definitionsCreatureFlagsMechanicImmuneMaskOptionsValue34359738368,
    ), // MECHANIC_INFECTED_4 = 35
    FlagItem(
      0x1000000000,
      GameDefaults
          .definitionsCreatureFlagsMechanicImmuneMaskOptionsValue68719476736,
    ), // MECHANIC_TAUNTED = 36
  ];

  static const lootModeFlagOptions = [
    FlagItem(
      0x0001,
      GameDefaults.definitionsCreatureFlagsLootModeFlagOptionsValue1,
    ),
    FlagItem(
      0x0002,
      GameDefaults.definitionsCreatureFlagsLootModeFlagOptionsValue2,
    ),
    FlagItem(
      0x0004,
      GameDefaults.definitionsCreatureFlagsLootModeFlagOptionsValue4,
    ),
    FlagItem(
      0x0008,
      GameDefaults.definitionsCreatureFlagsLootModeFlagOptionsValue8,
    ),
    FlagItem(
      0x0010,
      GameDefaults.definitionsCreatureFlagsLootModeFlagOptionsValue16,
    ),
    // Not named in SharedDefines.h, but core base uses it for the 5th tier of
    // Gordok tribute.
    FlagItem(
      0x0020,
      GameDefaults.definitionsCreatureFlagsLootModeFlagOptionsValue32,
    ),
    FlagItem(
      0x8000,
      GameDefaults.definitionsCreatureFlagsLootModeFlagOptionsValue32768,
    ),
  ];

  /// Inhabit-type options
  static const inhabitTypeOptions = [
    FlagItem(
      0x01,
      GameDefaults.definitionsCreatureFlagsInhabitTypeOptionsValue1,
    ), // Ground
    FlagItem(
      0x02,
      GameDefaults.definitionsCreatureFlagsInhabitTypeOptionsValue2,
    ), // Water
    FlagItem(
      0x04,
      GameDefaults.definitionsConditionTypesConditionTypeOptionsValue46,
    ), // Flying
    FlagItem(
      0x08,
      GameDefaults
          .definitionsConditionValueConfigConditionUnitStateFlagsValue1024,
    ), // Root
  ];

  /// Extra-flag options
  static const flagsExtraOptions = [
    FlagItem(
      0x00000001,
      GameDefaults.definitionsCreatureFlagsFlagsExtraOptionsValue1,
    ), // Instance Bind
    FlagItem(
      0x00000002,
      GameDefaults.definitionsCreatureFlagsFlagsExtraOptionsValue2,
    ), // Civilian
    FlagItem(
      0x00000004,
      GameDefaults.definitionsCreatureFlagsFlagsExtraOptionsValue4,
    ), // No Parry
    FlagItem(
      0x00000008,
      GameDefaults.definitionsCreatureFlagsFlagsExtraOptionsValue8,
    ), // No Parry Hasten
    FlagItem(
      0x00000010,
      GameDefaults.definitionsCreatureFlagsFlagsExtraOptionsValue16,
    ), // No Block
    FlagItem(
      0x00000020,
      GameDefaults.definitionsCreatureFlagsFlagsExtraOptionsValue32,
    ), // No Crushing Blows
    FlagItem(
      0x00000040,
      GameDefaults.definitionsCreatureFlagsFlagsExtraOptionsValue64,
    ), // No XP
    FlagItem(
      0x00000080,
      GameDefaults.definitionsCreatureFlagsFlagsExtraOptionsValue128,
    ), // Trigger
    FlagItem(
      0x00000100,
      GameDefaults.definitionsCreatureFlagsFlagsExtraOptionsValue256,
    ), // No Taunt
    FlagItem(
      0x00000200,
      GameDefaults.definitionsCreatureFlagsFlagsExtraOptionsValue512,
    ), // No Move Flags Update
    FlagItem(
      0x00000400,
      GameDefaults.definitionsCreatureFlagsFlagsExtraOptionsValue1024,
    ), // Ghost Visibility
    FlagItem(
      0x00000800,
      GameDefaults.definitionsCreatureFlagsFlagsExtraOptionsValue2048,
    ), // Use Offhand Attack
    FlagItem(
      0x00001000,
      GameDefaults.definitionsCreatureFlagsFlagsExtraOptionsValue4096,
    ), // No Sell Vendor
    FlagItem(
      0x00002000,
      GameDefaults.definitionsCreatureFlagsFlagsExtraOptionsValue8192,
    ), // Cannot Enter Combat
    FlagItem(
      0x00004000,
      GameDefaults.definitionsCreatureFlagsFlagsExtraOptionsValue16384,
    ), // World Event
    FlagItem(
      0x00008000,
      GameDefaults.definitionsCreatureFlagsFlagsExtraOptionsValue32768,
    ), // Guard
    FlagItem(
      0x00010000,
      GameDefaults.definitionsCreatureFlagsFlagsExtraOptionsValue65536,
    ), // Ignore Feign Death
    FlagItem(
      0x00020000,
      GameDefaults.definitionsCreatureFlagsFlagsExtraOptionsValue131072,
    ), // No Crit
    FlagItem(
      0x00040000,
      GameDefaults.definitionsCreatureFlagsFlagsExtraOptionsValue262144,
    ), // No Skill Gains
    FlagItem(
      0x00080000,
      GameDefaults.definitionsCreatureFlagsFlagsExtraOptionsValue524288,
    ), // Taunt Diminishing Returns
    FlagItem(
      0x00100000,
      GameDefaults.definitionsCreatureFlagsFlagsExtraOptionsValue1048576,
    ), // All Diminish
    FlagItem(
      0x00200000,
      GameDefaults.definitionsCreatureFlagsFlagsExtraOptionsValue2097152,
    ), // No Player Damage Requirement
    FlagItem(
      0x00400000,
      GameDefaults.definitionsCreatureFlagsFlagsExtraOptionsValue4194304,
    ), // Avoid AoE
    FlagItem(
      0x00800000,
      GameDefaults.definitionsCreatureFlagsFlagsExtraOptionsValue8388608,
    ), // No Dodge
    FlagItem(
      0x01000000,
      GameDefaults.definitionsCreatureFlagsFlagsExtraOptionsValue16777216,
    ), // Module
    FlagItem(
      0x02000000,
      GameDefaults.definitionsCreatureFlagsFlagsExtraOptionsValue33554432,
    ), // Don't Call Assistance
    FlagItem(
      0x04000000,
      GameDefaults.definitionsCreatureFlagsFlagsExtraOptionsValue67108864,
    ), // Ignore All Assistance Calls
    FlagItem(
      0x08000000,
      GameDefaults.definitionsCreatureFlagsFlagsExtraOptionsValue134217728,
    ), // Don't Override Entry SAI
    // 0x10000000 is set dynamically by the server; never write it to the
    // database.
    FlagItem(
      0x20000000,
      GameDefaults
          .definitionsConditionValueConfigConditionUnitStateFlagsValue268435456,
    ), // Ignore Pathfinding
    FlagItem(
      0x40000000,
      GameDefaults.definitionsCreatureFlagsFlagsExtraOptionsValue1073741824,
    ), // Immunity Knockback
    FlagItem(
      0x80000000,
      GameDefaults.definitionsCreatureFlagsFlagsExtraOptionsValue2147483648,
    ), // Hard Reset
  ];

  /// Dynamic-flag options
  static const dynamicFlagOptions = [
    FlagItem(
      0x00000001,
      GameDefaults.definitionsCreatureFlagsDynamicFlagOptionsValue1,
    ), // Lootable
    FlagItem(
      0x00000002,
      GameDefaults.definitionsCreatureFlagsDynamicFlagOptionsValue2,
    ), // Track Unit
    FlagItem(
      0x00000004,
      GameDefaults.definitionsCreatureFlagsDynamicFlagOptionsValue4,
    ), // Tapped
    FlagItem(
      0x00000008,
      GameDefaults.definitionsCreatureFlagsDynamicFlagOptionsValue8,
    ), // Tapped By Player
    FlagItem(
      0x00000010,
      GameDefaults.definitionsCreatureFlagsDynamicFlagOptionsValue16,
    ), // Special Info
    FlagItem(
      0x00000020,
      GameDefaults
          .definitionsAchievementConstantsAchievementCriteriaTypeOptionsValue17,
    ), // Dead
    FlagItem(
      0x00000040,
      GameDefaults.definitionsCreatureFlagsDynamicFlagOptionsValue64,
    ), // Refer A Friend
    FlagItem(
      0x00000080,
      GameDefaults.definitionsCreatureFlagsDynamicFlagOptionsValue128,
    ), // Tapped By All Threat List
  ];

  /// Type-flag options
  static const creatureTypeFlagOptions = [
    FlagItem(
      0x00000001,
      GameDefaults.definitionsCreatureFlagsCreatureTypeFlagOptionsValue1,
    ), // Tameable
    FlagItem(
      0x00000002,
      GameDefaults.definitionsCreatureFlagsCreatureTypeFlagOptionsValue2,
    ), // Visible To Ghosts
    FlagItem(
      0x00000004,
      GameDefaults.definitionsCreatureFlagsCreatureTypeFlagOptionsValue4,
    ), // Boss Mob
    FlagItem(
      0x00000008,
      GameDefaults.definitionsCreatureFlagsCreatureTypeFlagOptionsValue8,
    ), // No Wound Anim
    FlagItem(
      0x00000010,
      GameDefaults.definitionsCreatureFlagsCreatureTypeFlagOptionsValue16,
    ), // No Faction Tooltip
    FlagItem(
      0x00000020,
      GameDefaults.definitionsCreatureFlagsCreatureTypeFlagOptionsValue32,
    ), // More Audible
    FlagItem(
      0x00000040,
      GameDefaults.definitionsCreatureFlagsCreatureTypeFlagOptionsValue64,
    ), // Spell Attackable
    FlagItem(
      0x00000080,
      GameDefaults.definitionsCreatureFlagsCreatureTypeFlagOptionsValue128,
    ), // Interact While Dead
    FlagItem(
      0x00000100,
      GameDefaults.definitionsCreatureFlagsCreatureTypeFlagOptionsValue256,
    ), // Skin With Herbalism
    FlagItem(
      0x00000200,
      GameDefaults.definitionsCreatureFlagsCreatureTypeFlagOptionsValue512,
    ), // Skin With Mining
    FlagItem(
      0x00000400,
      GameDefaults.definitionsCreatureFlagsCreatureTypeFlagOptionsValue1024,
    ), // No Death Message
    FlagItem(
      0x00000800,
      GameDefaults.definitionsCreatureFlagsCreatureTypeFlagOptionsValue2048,
    ), // Allow Mounted Combat
    FlagItem(
      0x00001000,
      GameDefaults.definitionsCreatureFlagsCreatureTypeFlagOptionsValue4096,
    ), // Can Assist
    FlagItem(
      0x00002000,
      GameDefaults.definitionsCreatureFlagsCreatureTypeFlagOptionsValue8192,
    ), // No Pet Bar
    FlagItem(
      0x00004000,
      GameDefaults.definitionsCreatureFlagsCreatureTypeFlagOptionsValue16384,
    ), // Mask UID
    FlagItem(
      0x00008000,
      GameDefaults.definitionsCreatureFlagsCreatureTypeFlagOptionsValue32768,
    ), // Skin With Engineering
    FlagItem(
      0x00010000,
      GameDefaults.definitionsCreatureFlagsCreatureTypeFlagOptionsValue65536,
    ), // Tameable Exotic
    FlagItem(
      0x00020000,
      GameDefaults.definitionsCreatureFlagsCreatureTypeFlagOptionsValue131072,
    ), // Use Model Collision Size
    FlagItem(
      0x00040000,
      GameDefaults.definitionsCreatureFlagsCreatureTypeFlagOptionsValue262144,
    ), // Allow Interaction While In Combat
    FlagItem(
      0x00080000,
      GameDefaults.definitionsCreatureFlagsCreatureTypeFlagOptionsValue524288,
    ), // Collide With Missiles
    FlagItem(
      0x00100000,
      GameDefaults.definitionsCreatureFlagsCreatureTypeFlagOptionsValue1048576,
    ), // No Name Plate
    FlagItem(
      0x00200000,
      GameDefaults.definitionsCreatureFlagsCreatureTypeFlagOptionsValue2097152,
    ), // Do Not Play Mounted Animations
    FlagItem(
      0x00400000,
      GameDefaults.definitionsCreatureFlagsCreatureTypeFlagOptionsValue4194304,
    ), // Link All
    FlagItem(
      0x00800000,
      GameDefaults.definitionsCreatureFlagsCreatureTypeFlagOptionsValue8388608,
    ), // Interact Only With Creator
    FlagItem(
      0x01000000,
      GameDefaults.definitionsCreatureFlagsCreatureTypeFlagOptionsValue16777216,
    ), // Do Not Play Unit Event Sounds
    FlagItem(
      0x02000000,
      GameDefaults.definitionsCreatureFlagsCreatureTypeFlagOptionsValue33554432,
    ), // Has No Shadow Blob
    FlagItem(
      0x04000000,
      GameDefaults.definitionsCreatureFlagsCreatureTypeFlagOptionsValue67108864,
    ), // Treat As Raid Unit
    FlagItem(
      0x08000000,
      GameDefaults
          .definitionsCreatureFlagsCreatureTypeFlagOptionsValue134217728,
    ), // Force Gossip
    FlagItem(
      0x10000000,
      GameDefaults
          .definitionsCreatureFlagsCreatureTypeFlagOptionsValue268435456,
    ), // Do Not Sheathe
    FlagItem(
      0x20000000,
      GameDefaults
          .definitionsCreatureFlagsCreatureTypeFlagOptionsValue536870912,
    ), // Do Not Target On Interaction
    FlagItem(
      0x40000000,
      GameDefaults
          .definitionsCreatureFlagsCreatureTypeFlagOptionsValue1073741824,
    ), // Do Not Render Object Name
    FlagItem(
      0x80000000,
      GameDefaults
          .definitionsCreatureFlagsCreatureTypeFlagOptionsValue2147483648,
    ), // Quest Boss
  ];
}
