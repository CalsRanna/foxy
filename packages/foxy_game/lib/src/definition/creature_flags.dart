// Creature Template flag constant definitions
// Source: AzerothCore SharedDefines.h, UnitDefines.h

import 'package:foxy_game/src/definition/flag_item.dart';
import 'package:foxy_i18n/message.dart';

abstract final class CreatureFlags {
  /// Creature::LoadTemplateImmunities uses bit i for DispelType i.
  static const dispelTypeMaskOptions = [
    FlagItem(
      1 << 0,
      FoxyGameCreatureMessages.flagsConditionErrorTypeOptionsValue0,
    ),
    FlagItem(1 << 1, FoxyGameCreatureMessages.flagsMagic),
    FlagItem(1 << 2, FoxyGameCreatureMessages.flagsCurse),
    FlagItem(1 << 3, FoxyGameCreatureMessages.flagsDiseases),
    FlagItem(1 << 4, FoxyGameCreatureMessages.flagsPoison),
    FlagItem(1 << 5, FoxyGameCreatureMessages.flagsDive),
    FlagItem(1 << 6, FoxyGameCreatureMessages.flagsInvisible),
    FlagItem(1 << 7, FoxyGameCreatureMessages.flagsAll),
    FlagItem(1 << 8, FoxyGameCreatureMessages.flagsSpecialNpc),
    FlagItem(1 << 9, FoxyGameCreatureMessages.flagsInfuriating),
    FlagItem(1 << 10, FoxyGameCreatureMessages.flagsZgCoins),
    FlagItem(1 << 11, FoxyGameCreatureMessages.flagsOldVersionNotUsed),
  ];

  /// GroupAIFlags in AzerothCore's CreatureGroups.h.
  static const formationOptions = [
    FlagItem(0x001, FoxyGameCreatureMessages.flagsFormationOptionsValue1),
    FlagItem(0x002, FoxyGameCreatureMessages.flagsFormationOptionsValue2),
    FlagItem(0x004, FoxyGameCreatureMessages.flagsFormationOptionsValue4),
    FlagItem(0x008, FoxyGameCreatureMessages.flagsFormationOptionsValue8),
    FlagItem(0x010, FoxyGameCreatureMessages.flagsFormationOptionsValue16),
    FlagItem(0x020, FoxyGameCreatureMessages.flagsFormationOptionsValue32),
    FlagItem(0x200, FoxyGameCreatureMessages.flagsFormationOptionsValue512),
  ];

  /// Unit-flag options
  static const unitFlagOptions = [
    FlagItem(
      0x00000001,
      FoxyGameCreatureMessages.flagsUnitFlagOptionsValue1,
    ), // Server Controlled
    FlagItem(
      0x00000002,
      FoxyGameCreatureMessages.flagsUnitFlagOptionsValue2,
    ), // Non Attackable
    FlagItem(
      0x00000004,
      FoxyGameCreatureMessages.flagsUnitFlagOptionsValue4,
    ), // Disable Move
    FlagItem(
      0x00000008,
      FoxyGameCreatureMessages.flagsUnitFlagOptionsValue8,
    ), // Player Controlled
    FlagItem(
      0x00000010,
      FoxyGameCreatureMessages.flagsUnitFlagOptionsValue16,
    ), // Rename
    FlagItem(
      0x00000020,
      FoxyGameCreatureMessages.flagsUnitFlagOptionsValue32,
    ), // Preparation
    FlagItem(0x00000040, FoxyMessage.literal('UNK_6')),
    FlagItem(
      0x00000080,
      FoxyGameCreatureMessages.flagsUnitFlagOptionsValue128,
    ), // Not Attackable 1
    FlagItem(
      0x00000100,
      FoxyGameCreatureMessages.flagsUnitFlagOptionsValue256,
    ), // Immune To PC
    FlagItem(
      0x00000200,
      FoxyGameCreatureMessages.flagsUnitFlagOptionsValue512,
    ), // Immune To NPC
    FlagItem(
      0x00000400,
      FoxyGameCreatureMessages.flagsUnitFlagOptionsValue1024,
    ), // Looting
    FlagItem(
      0x00000800,
      FoxyGameCreatureMessages.flagsUnitFlagOptionsValue2048,
    ), // Pet In Combat
    FlagItem(0x00001000, FoxyMessage.literal('PVP')),
    FlagItem(
      0x00002000,
      FoxyGameCreatureMessages.flagsUnitFlagOptionsValue8192,
    ), // Silenced
    FlagItem(
      0x00004000,
      FoxyGameCreatureMessages.flagsUnitFlagOptionsValue16384,
    ), // Cannot Swim
    FlagItem(
      0x00008000,
      FoxyGameCreatureMessages.flagsUnitFlagOptionsValue32768,
    ), // Swimming
    FlagItem(
      0x00010000,
      FoxyGameCreatureMessages.flagsUnitFlagOptionsValue65536,
    ), // Not Attackable 2
    FlagItem(
      0x00020000,
      FoxyGameCreatureMessages.flagsUnitFlagOptionsValue131072,
    ), // Pacified
    FlagItem(
      0x00040000,
      FoxyGameCreatureMessages.flagsConditionUnitStateFlagsValue8,
    ), // Stunned
    FlagItem(
      0x00080000,
      FoxyGameCreatureMessages.flagsUnitFlagOptionsValue524288,
    ), // In Combat
    FlagItem(
      0x00100000,
      FoxyGameCreatureMessages.flagsUnitFlagOptionsValue1048576,
    ), // Taxi Flight
    FlagItem(
      0x00200000,
      FoxyGameCreatureMessages.flagsUnitFlagOptionsValue2097152,
    ), // Disarmed
    FlagItem(
      0x00400000,
      FoxyGameCreatureMessages.flagsUnitFlagOptionsValue4194304,
    ), // Confused
    FlagItem(
      0x00800000,
      FoxyGameCreatureMessages.flagsUnitFlagOptionsValue8388608,
    ), // Fleeing
    FlagItem(
      0x01000000,
      FoxyGameCreatureMessages.flagsUnitFlagOptionsValue16777216,
    ), // Possessed
    FlagItem(
      0x02000000,
      FoxyGameCreatureMessages.flagsUnitFlagOptionsValue33554432,
    ), // Not Selectable
    FlagItem(
      0x04000000,
      FoxyGameCreatureMessages.flagsUnitFlagOptionsValue67108864,
    ), // Skinnable
    FlagItem(
      0x08000000,
      FoxyGameCreatureMessages.flagsUnitFlagOptionsValue134217728,
    ), // Mount
    FlagItem(0x10000000, FoxyMessage.literal('UNK_28')),
    FlagItem(
      0x20000000,
      FoxyGameCreatureMessages.flagsUnitFlagOptionsValue536870912,
    ), // Prevent Emotes From Chat Text
    FlagItem(
      0x40000000,
      FoxyGameCreatureMessages.flagsUnitFlagOptionsValue1073741824,
    ), // Sheathe
    FlagItem(
      0x80000000,
      FoxyGameCreatureMessages.flagsUnitFlagOptionsValue2147483648,
    ), // Immune
  ];

  /// Unit-flag2 options
  static const unitFlag2Options = [
    FlagItem(
      0x00000001,
      FoxyGameCreatureMessages.flagsUnitFlag2OptionsValue1,
    ), // Feign Death
    FlagItem(
      0x00000002,
      FoxyGameCreatureMessages.flagsUnitFlag2OptionsValue2,
    ), // Hide Body
    FlagItem(
      0x00000004,
      FoxyGameCreatureMessages.flagsUnitFlag2OptionsValue4,
    ), // Ignore Reputation
    FlagItem(
      0x00000008,
      FoxyGameCreatureMessages.flagsUnitFlag2OptionsValue8,
    ), // Comprehend Lang
    FlagItem(
      0x00000010,
      FoxyGameCreatureMessages.flagsUnitFlag2OptionsValue16,
    ), // Mirror Image
    FlagItem(
      0x00000020,
      FoxyGameCreatureMessages.flagsUnitFlag2OptionsValue32,
    ), // Do Not Fade In
    FlagItem(
      0x00000040,
      FoxyGameCreatureMessages.flagsUnitFlag2OptionsValue64,
    ), // Force Movement
    FlagItem(
      0x00000080,
      FoxyGameCreatureMessages.flagsUnitFlag2OptionsValue128,
    ), // Disarm Offhand
    FlagItem(
      0x00000100,
      FoxyGameCreatureMessages.flagsUnitFlag2OptionsValue256,
    ), // Disable Pred Stats
    FlagItem(
      0x00000400,
      FoxyGameCreatureMessages.flagsUnitFlag2OptionsValue1024,
    ), // Disarm Ranged
    FlagItem(
      0x00000800,
      FoxyGameCreatureMessages.flagsUnitFlag2OptionsValue2048,
    ), // Regenerate Power
    FlagItem(
      0x00001000,
      FoxyGameCreatureMessages.flagsUnitFlag2OptionsValue4096,
    ), // Restrict Party Interaction
    FlagItem(
      0x00002000,
      FoxyGameCreatureMessages.flagsUnitFlag2OptionsValue8192,
    ), // Prevent Spell Click
    FlagItem(
      0x00004000,
      FoxyGameCreatureMessages.flagsUnitFlag2OptionsValue16384,
    ), // Allow Enemy Interact
    FlagItem(
      0x00008000,
      FoxyGameCreatureMessages.flagsUnitFlag2OptionsValue32768,
    ), // Cannot Turn
    FlagItem(0x00010000, FoxyMessage.literal('UNK2')),
    FlagItem(
      0x00020000,
      FoxyGameCreatureMessages.flagsUnitFlag2OptionsValue131072,
    ), // Play Death Anim
    FlagItem(
      0x00040000,
      FoxyGameCreatureMessages.flagsUnitFlag2OptionsValue262144,
    ), // Allow Cheat Spells
    FlagItem(
      0x01000000,
      FoxyGameCreatureMessages.flagsUnitFlag2OptionsValue16777216,
    ), // Unused 6
  ];

  /// Immunity-spell-type options
  static const spellSchoolImmuneMaskOptions = [
    FlagItem(
      0x01,
      FoxyGameCreatureMessages.flagsDamageSchoolOptionsValue0,
    ), // Physical
    FlagItem(
      0x02,
      FoxyGameCreatureMessages.flagsResistanceSchoolOptionsValue1,
    ), // Holy
    FlagItem(
      0x04,
      FoxyGameCreatureMessages.flagsResistanceSchoolOptionsValue2,
    ), // Fire
    FlagItem(
      0x08,
      FoxyGameCreatureMessages.flagsResistanceSchoolOptionsValue3,
    ), // Nature
    FlagItem(
      0x10,
      FoxyGameCreatureMessages.flagsResistanceSchoolOptionsValue4,
    ), // Frost
    FlagItem(
      0x20,
      FoxyGameCreatureMessages.flagsResistanceSchoolOptionsValue5,
    ), // Shadow
    FlagItem(
      0x40,
      FoxyGameCreatureMessages.flagsResistanceSchoolOptionsValue6,
    ), // Arcane
  ];

  /// NPC-flag options
  static const npcFlagOptions = [
    FlagItem(
      0x00000001,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue1,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue12,
    ), // Gossip
    FlagItem(
      0x00000002,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue2,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue12,
    ), // Quest Giver
    FlagItem(0x00000004, FoxyMessage.literal('UNK1')),
    FlagItem(0x00000008, FoxyMessage.literal('UNK2')),
    FlagItem(
      0x00000010,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue16,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue16,
    ), // Trainer
    FlagItem(
      0x00000020,
      FoxyGameCreatureMessages.flagsTrainerTypeOptionsValue0,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue16,
    ), // Class Trainer
    FlagItem(
      0x00000040,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue64,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue16,
    ), // Profession Trainer
    FlagItem(
      0x00000080,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue128,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue128,
    ), // Vendor
    FlagItem(
      0x00000100,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue256,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue128,
    ), // Vendor Ammo
    FlagItem(
      0x00000200,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue512,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue128,
    ), // Vendor Food
    FlagItem(
      0x00000400,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue1024,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue128,
    ), // Vendor Poison
    FlagItem(
      0x00000800,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue2048,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue128,
    ), // Vendor Reagent
    FlagItem(
      0x00001000,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue4096,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue40962,
    ), // Repair
    FlagItem(
      0x00002000,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue8192,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue40962,
    ), // Flight Master
    FlagItem(
      0x00004000,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue16384,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue40962,
    ), // Spirit Healer
    FlagItem(
      0x00008000,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue32768,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue40962,
    ), // Spirit Guide
    FlagItem(
      0x00010000,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue65536,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue40962,
    ), // Innkeeper
    FlagItem(
      0x00020000,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue131072,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue40962,
    ), // Banker
    FlagItem(
      0x00040000,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue262144,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue40962,
    ), // Petitioner
    FlagItem(
      0x00080000,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue524288,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue40962,
    ), // Tabard Designer
    FlagItem(
      0x00100000,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue1048576,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue40962,
    ), // Battlemaster
    FlagItem(
      0x00200000,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue2097152,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue40962,
    ), // Auctioneer
    FlagItem(
      0x00400000,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue4194304,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue40962,
    ), // Stable Master
    FlagItem(
      0x00800000,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue8388608,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue40962,
    ), // Guild Banker
    FlagItem(
      0x01000000,
      FoxyGameCreatureMessages.flagsConditionSourceTypeOptionsValue18,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue16777216,
    ), // Spellclick
    FlagItem(
      0x02000000,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue33554432,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue16777216,
    ), // Player Vehicle
    FlagItem(
      0x04000000,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue67108864,
      FoxyGameCreatureMessages.flagsNpcFlagOptionsValue40962,
    ), // Mailbox
  ];

  /// Immunity-mechanic mask options for `creature_immunities.MechanicsMask`
  /// (`1 << mechanic` from SharedDefines.h `enum Mechanics`, 1..36).
  static const mechanicImmuneMaskOptions = [
    FlagItem(
      0x0000000002,
      FoxyGameCreatureMessages.flagsMechanicImmuneMaskOptionsValue2,
    ), // MECHANIC_CHARM = 1
    FlagItem(
      0x0000000004,
      FoxyGameCreatureMessages.flagsMechanicImmuneMaskOptionsValue4,
    ), // MECHANIC_DISORIENTED = 2
    FlagItem(
      0x0000000008,
      FoxyGameCreatureMessages.flagsMechanicImmuneMaskOptionsValue8,
    ), // MECHANIC_DISARM = 3
    FlagItem(
      0x0000000010,
      FoxyGameCreatureMessages.flagsMechanicImmuneMaskOptionsValue16,
    ), // MECHANIC_DISTRACT = 4
    FlagItem(
      0x0000000020,
      FoxyGameCreatureMessages.flagsMechanicImmuneMaskOptionsValue32,
    ), // MECHANIC_FEAR = 5
    FlagItem(
      0x0000000040,
      FoxyGameCreatureMessages.flagsMechanicImmuneMaskOptionsValue64,
    ), // MECHANIC_GRIP = 6
    FlagItem(
      0x0000000080,
      FoxyGameCreatureMessages.flagsMechanicImmuneMaskOptionsValue128,
    ), // MECHANIC_ROOT = 7
    FlagItem(
      0x0000000100,
      FoxyGameCreatureMessages.flagsMechanicImmuneMaskOptionsValue256,
    ), // MECHANIC_SLOW_ATTACK = 8
    FlagItem(
      0x0000000200,
      FoxyGameCreatureMessages.flagsMechanicImmuneMaskOptionsValue512,
    ), // MECHANIC_SILENCE = 9
    FlagItem(
      0x0000000400,
      FoxyGameCreatureMessages.flagsSleep,
    ), // MECHANIC_SLEEP = 10
    FlagItem(
      0x0000000800,
      FoxyGameCreatureMessages.flagsMechanicImmuneMaskOptionsValue2048,
    ), // MECHANIC_SNARE = 11
    FlagItem(
      0x0000001000,
      FoxyGameCreatureMessages.flagsMechanicImmuneMaskOptionsValue4096,
    ), // MECHANIC_STUN = 12
    FlagItem(
      0x0000002000,
      FoxyGameCreatureMessages.flagsMechanicImmuneMaskOptionsValue8192,
    ), // MECHANIC_FREEZE = 13
    FlagItem(
      0x0000004000,
      FoxyGameCreatureMessages.flagsMechanicImmuneMaskOptionsValue16384,
    ), // MECHANIC_KNOCKOUT = 14
    FlagItem(
      0x0000008000,
      FoxyGameCreatureMessages.flagsMechanicImmuneMaskOptionsValue32768,
    ), // MECHANIC_BLEED = 15
    FlagItem(
      0x0000010000,
      FoxyGameCreatureMessages.flagsMechanicImmuneMaskOptionsValue65536,
    ), // MECHANIC_BANDAGE = 16
    FlagItem(
      0x0000020000,
      FoxyGameCreatureMessages.flagsMechanicImmuneMaskOptionsValue131072,
    ), // MECHANIC_POLYMORPH = 17
    FlagItem(
      0x0000040000,
      FoxyGameCreatureMessages.flagsMechanicImmuneMaskOptionsValue262144,
    ), // MECHANIC_BANISH = 18
    FlagItem(
      0x0000080000,
      FoxyGameCreatureMessages.flagsMechanicImmuneMaskOptionsValue524288,
    ), // MECHANIC_SHIELD = 19
    FlagItem(
      0x0000100000,
      FoxyGameCreatureMessages.flagsMechanicImmuneMaskOptionsValue1048576,
    ), // MECHANIC_SHACKLE = 20
    FlagItem(
      0x0000200000,
      FoxyGameCreatureMessages.flagsMechanicImmuneMaskOptionsValue2097152,
    ), // MECHANIC_MOUNT = 21
    FlagItem(
      0x0000400000,
      FoxyGameCreatureMessages.flagsMechanicImmuneMaskOptionsValue4194304,
    ), // MECHANIC_INFECTED = 22
    FlagItem(
      0x0000800000,
      FoxyGameCreatureMessages.flagsMechanicImmuneMaskOptionsValue8388608,
    ), // MECHANIC_TURN = 23
    FlagItem(
      0x0001000000,
      FoxyGameCreatureMessages.flagsMechanicImmuneMaskOptionsValue16777216,
    ), // MECHANIC_HORROR = 24
    FlagItem(
      0x0002000000,
      FoxyGameCreatureMessages.flagsMechanicImmuneMaskOptionsValue33554432,
    ), // MECHANIC_INVULNERABILITY = 25
    FlagItem(
      0x0004000000,
      FoxyGameCreatureMessages.flagsMechanicImmuneMaskOptionsValue67108864,
    ), // MECHANIC_INTERRUPT = 26
    FlagItem(
      0x0008000000,
      FoxyGameCreatureMessages.flagsMechanicImmuneMaskOptionsValue134217728,
    ), // MECHANIC_DAZE = 27
    FlagItem(
      0x0010000000,
      FoxyGameCreatureMessages.flagsMechanicImmuneMaskOptionsValue268435456,
    ), // MECHANIC_DISCOVERY = 28
    FlagItem(
      0x0020000000,
      FoxyGameCreatureMessages.flagsMechanicImmuneMaskOptionsValue536870912,
    ), // MECHANIC_IMMUNE_SHIELD = 29
    FlagItem(
      0x0040000000,
      FoxyGameCreatureMessages.flagsMechanicImmuneMaskOptionsValue1073741824,
    ), // MECHANIC_SAPPED = 30
    FlagItem(
      0x0080000000,
      FoxyGameCreatureMessages.flagsMechanicImmuneMaskOptionsValue2147483648,
    ), // MECHANIC_ENRAGED = 31
    FlagItem(
      0x0100000000,
      FoxyGameCreatureMessages.flagsMechanicImmuneMaskOptionsValue4294967296,
    ), // MECHANIC_WOUNDED = 32
    FlagItem(
      0x0200000000,
      FoxyGameCreatureMessages.flagsMechanicImmuneMaskOptionsValue8589934592,
    ), // MECHANIC_INFECTED_2 = 33
    FlagItem(
      0x0400000000,
      FoxyGameCreatureMessages.flagsMechanicImmuneMaskOptionsValue17179869184,
    ), // MECHANIC_INFECTED_3 = 34
    FlagItem(
      0x0800000000,
      FoxyGameCreatureMessages.flagsMechanicImmuneMaskOptionsValue34359738368,
    ), // MECHANIC_INFECTED_4 = 35
    FlagItem(
      0x1000000000,
      FoxyGameCreatureMessages.flagsMechanicImmuneMaskOptionsValue68719476736,
    ), // MECHANIC_TAUNTED = 36
  ];

  static const lootModeFlagOptions = [
    FlagItem(0x0001, FoxyGameCreatureMessages.flagsLootModeFlagOptionsValue1),
    FlagItem(0x0002, FoxyGameCreatureMessages.flagsLootModeFlagOptionsValue2),
    FlagItem(0x0004, FoxyGameCreatureMessages.flagsLootModeFlagOptionsValue4),
    FlagItem(0x0008, FoxyGameCreatureMessages.flagsLootModeFlagOptionsValue8),
    FlagItem(0x0010, FoxyGameCreatureMessages.flagsLootModeFlagOptionsValue16),
    // Not named in SharedDefines.h, but core base uses it for the 5th tier of
    // Gordok tribute.
    FlagItem(0x0020, FoxyGameCreatureMessages.flagsLootModeFlagOptionsValue32),
    FlagItem(
      0x8000,
      FoxyGameCreatureMessages.flagsLootModeFlagOptionsValue32768,
    ),
  ];

  /// Inhabit-type options
  static const inhabitTypeOptions = [
    FlagItem(
      0x01,
      FoxyGameCreatureMessages.flagsInhabitTypeOptionsValue1,
    ), // Ground
    FlagItem(
      0x02,
      FoxyGameCreatureMessages.flagsInhabitTypeOptionsValue2,
    ), // Water
    FlagItem(
      0x04,
      FoxyGameCreatureMessages.flagsConditionTypeOptionsValue46,
    ), // Flying
    FlagItem(
      0x08,
      FoxyGameCreatureMessages.flagsConditionUnitStateFlagsValue1024,
    ), // Root
  ];

  /// Extra-flag options
  static const flagsExtraOptions = [
    FlagItem(
      0x00000001,
      FoxyGameCreatureMessages.flagsFlagsExtraOptionsValue1,
    ), // Instance Bind
    FlagItem(
      0x00000002,
      FoxyGameCreatureMessages.flagsFlagsExtraOptionsValue2,
    ), // Civilian
    FlagItem(
      0x00000004,
      FoxyGameCreatureMessages.flagsFlagsExtraOptionsValue4,
    ), // No Parry
    FlagItem(
      0x00000008,
      FoxyGameCreatureMessages.flagsFlagsExtraOptionsValue8,
    ), // No Parry Hasten
    FlagItem(
      0x00000010,
      FoxyGameCreatureMessages.flagsFlagsExtraOptionsValue16,
    ), // No Block
    FlagItem(
      0x00000020,
      FoxyGameCreatureMessages.flagsFlagsExtraOptionsValue32,
    ), // No Crushing Blows
    FlagItem(
      0x00000040,
      FoxyGameCreatureMessages.flagsFlagsExtraOptionsValue64,
    ), // No XP
    FlagItem(
      0x00000080,
      FoxyGameCreatureMessages.flagsFlagsExtraOptionsValue128,
    ), // Trigger
    FlagItem(
      0x00000100,
      FoxyGameCreatureMessages.flagsFlagsExtraOptionsValue256,
    ), // No Taunt
    FlagItem(
      0x00000200,
      FoxyGameCreatureMessages.flagsFlagsExtraOptionsValue512,
    ), // No Move Flags Update
    FlagItem(
      0x00000400,
      FoxyGameCreatureMessages.flagsFlagsExtraOptionsValue1024,
    ), // Ghost Visibility
    FlagItem(
      0x00000800,
      FoxyGameCreatureMessages.flagsFlagsExtraOptionsValue2048,
    ), // Use Offhand Attack
    FlagItem(
      0x00001000,
      FoxyGameCreatureMessages.flagsFlagsExtraOptionsValue4096,
    ), // No Sell Vendor
    FlagItem(
      0x00002000,
      FoxyGameCreatureMessages.flagsFlagsExtraOptionsValue8192,
    ), // Cannot Enter Combat
    FlagItem(
      0x00004000,
      FoxyGameCreatureMessages.flagsFlagsExtraOptionsValue16384,
    ), // World Event
    FlagItem(
      0x00008000,
      FoxyGameCreatureMessages.flagsFlagsExtraOptionsValue32768,
    ), // Guard
    FlagItem(
      0x00010000,
      FoxyGameCreatureMessages.flagsFlagsExtraOptionsValue65536,
    ), // Ignore Feign Death
    FlagItem(
      0x00020000,
      FoxyGameCreatureMessages.flagsFlagsExtraOptionsValue131072,
    ), // No Crit
    FlagItem(
      0x00040000,
      FoxyGameCreatureMessages.flagsFlagsExtraOptionsValue262144,
    ), // No Skill Gains
    FlagItem(
      0x00080000,
      FoxyGameCreatureMessages.flagsFlagsExtraOptionsValue524288,
    ), // Taunt Diminishing Returns
    FlagItem(
      0x00100000,
      FoxyGameCreatureMessages.flagsFlagsExtraOptionsValue1048576,
    ), // All Diminish
    FlagItem(
      0x00200000,
      FoxyGameCreatureMessages.flagsFlagsExtraOptionsValue2097152,
    ), // No Player Damage Requirement
    FlagItem(
      0x00400000,
      FoxyGameCreatureMessages.flagsFlagsExtraOptionsValue4194304,
    ), // Avoid AoE
    FlagItem(
      0x00800000,
      FoxyGameCreatureMessages.flagsFlagsExtraOptionsValue8388608,
    ), // No Dodge
    FlagItem(
      0x01000000,
      FoxyGameCreatureMessages.flagsFlagsExtraOptionsValue16777216,
    ), // Module
    FlagItem(
      0x02000000,
      FoxyGameCreatureMessages.flagsFlagsExtraOptionsValue33554432,
    ), // Don't Call Assistance
    FlagItem(
      0x04000000,
      FoxyGameCreatureMessages.flagsFlagsExtraOptionsValue67108864,
    ), // Ignore All Assistance Calls
    FlagItem(
      0x08000000,
      FoxyGameCreatureMessages.flagsFlagsExtraOptionsValue134217728,
    ), // Don't Override Entry SAI
    // 0x10000000 is set dynamically by the server; never write it to the
    // database.
    FlagItem(
      0x20000000,
      FoxyGameCreatureMessages.flagsConditionUnitStateFlagsValue268435456,
    ), // Ignore Pathfinding
    FlagItem(
      0x40000000,
      FoxyGameCreatureMessages.flagsFlagsExtraOptionsValue1073741824,
    ), // Immunity Knockback
    FlagItem(
      0x80000000,
      FoxyGameCreatureMessages.flagsFlagsExtraOptionsValue2147483648,
    ), // Hard Reset
  ];

  /// Dynamic-flag options
  static const dynamicFlagOptions = [
    FlagItem(
      0x00000001,
      FoxyGameCreatureMessages.flagsDynamicFlagOptionsValue1,
    ), // Lootable
    FlagItem(
      0x00000002,
      FoxyGameCreatureMessages.flagsDynamicFlagOptionsValue2,
    ), // Track Unit
    FlagItem(
      0x00000004,
      FoxyGameCreatureMessages.flagsDynamicFlagOptionsValue4,
    ), // Tapped
    FlagItem(
      0x00000008,
      FoxyGameCreatureMessages.flagsDynamicFlagOptionsValue8,
    ), // Tapped By Player
    FlagItem(
      0x00000010,
      FoxyGameCreatureMessages.flagsDynamicFlagOptionsValue16,
    ), // Special Info
    FlagItem(
      0x00000020,
      FoxyGameCreatureMessages.flagsDynamicFlagOptionsValue32,
    ), // Dead
    FlagItem(
      0x00000040,
      FoxyGameCreatureMessages.flagsDynamicFlagOptionsValue64,
    ), // Refer A Friend
    FlagItem(
      0x00000080,
      FoxyGameCreatureMessages.flagsDynamicFlagOptionsValue128,
    ), // Tapped By All Threat List
  ];

  /// Type-flag options
  static const creatureTypeFlagOptions = [
    FlagItem(
      0x00000001,
      FoxyGameCreatureMessages.flagsCreatureTypeFlagOptionsValue1,
    ), // Tameable
    FlagItem(
      0x00000002,
      FoxyGameCreatureMessages.flagsCreatureTypeFlagOptionsValue2,
    ), // Visible To Ghosts
    FlagItem(
      0x00000004,
      FoxyGameCreatureMessages.flagsCreatureTypeFlagOptionsValue4,
    ), // Boss Mob
    FlagItem(
      0x00000008,
      FoxyGameCreatureMessages.flagsCreatureTypeFlagOptionsValue8,
    ), // No Wound Anim
    FlagItem(
      0x00000010,
      FoxyGameCreatureMessages.flagsCreatureTypeFlagOptionsValue16,
    ), // No Faction Tooltip
    FlagItem(
      0x00000020,
      FoxyGameCreatureMessages.flagsCreatureTypeFlagOptionsValue32,
    ), // More Audible
    FlagItem(
      0x00000040,
      FoxyGameCreatureMessages.flagsCreatureTypeFlagOptionsValue64,
    ), // Spell Attackable
    FlagItem(
      0x00000080,
      FoxyGameCreatureMessages.flagsCreatureTypeFlagOptionsValue128,
    ), // Interact While Dead
    FlagItem(
      0x00000100,
      FoxyGameCreatureMessages.flagsCreatureTypeFlagOptionsValue256,
    ), // Skin With Herbalism
    FlagItem(
      0x00000200,
      FoxyGameCreatureMessages.flagsCreatureTypeFlagOptionsValue512,
    ), // Skin With Mining
    FlagItem(
      0x00000400,
      FoxyGameCreatureMessages.flagsCreatureTypeFlagOptionsValue1024,
    ), // No Death Message
    FlagItem(
      0x00000800,
      FoxyGameCreatureMessages.flagsCreatureTypeFlagOptionsValue2048,
    ), // Allow Mounted Combat
    FlagItem(
      0x00001000,
      FoxyGameCreatureMessages.flagsCreatureTypeFlagOptionsValue4096,
    ), // Can Assist
    FlagItem(
      0x00002000,
      FoxyGameCreatureMessages.flagsCreatureTypeFlagOptionsValue8192,
    ), // No Pet Bar
    FlagItem(
      0x00004000,
      FoxyGameCreatureMessages.flagsCreatureTypeFlagOptionsValue16384,
    ), // Mask UID
    FlagItem(
      0x00008000,
      FoxyGameCreatureMessages.flagsCreatureTypeFlagOptionsValue32768,
    ), // Skin With Engineering
    FlagItem(
      0x00010000,
      FoxyGameCreatureMessages.flagsCreatureTypeFlagOptionsValue65536,
    ), // Tameable Exotic
    FlagItem(
      0x00020000,
      FoxyGameCreatureMessages.flagsCreatureTypeFlagOptionsValue131072,
    ), // Use Model Collision Size
    FlagItem(
      0x00040000,
      FoxyGameCreatureMessages.flagsCreatureTypeFlagOptionsValue262144,
    ), // Allow Interaction While In Combat
    FlagItem(
      0x00080000,
      FoxyGameCreatureMessages.flagsCreatureTypeFlagOptionsValue524288,
    ), // Collide With Missiles
    FlagItem(
      0x00100000,
      FoxyGameCreatureMessages.flagsCreatureTypeFlagOptionsValue1048576,
    ), // No Name Plate
    FlagItem(
      0x00200000,
      FoxyGameCreatureMessages.flagsCreatureTypeFlagOptionsValue2097152,
    ), // Do Not Play Mounted Animations
    FlagItem(
      0x00400000,
      FoxyGameCreatureMessages.flagsCreatureTypeFlagOptionsValue4194304,
    ), // Link All
    FlagItem(
      0x00800000,
      FoxyGameCreatureMessages.flagsCreatureTypeFlagOptionsValue8388608,
    ), // Interact Only With Creator
    FlagItem(
      0x01000000,
      FoxyGameCreatureMessages.flagsCreatureTypeFlagOptionsValue16777216,
    ), // Do Not Play Unit Event Sounds
    FlagItem(
      0x02000000,
      FoxyGameCreatureMessages.flagsCreatureTypeFlagOptionsValue33554432,
    ), // Has No Shadow Blob
    FlagItem(
      0x04000000,
      FoxyGameCreatureMessages.flagsCreatureTypeFlagOptionsValue67108864,
    ), // Treat As Raid Unit
    FlagItem(
      0x08000000,
      FoxyGameCreatureMessages.flagsCreatureTypeFlagOptionsValue134217728,
    ), // Force Gossip
    FlagItem(
      0x10000000,
      FoxyGameCreatureMessages.flagsCreatureTypeFlagOptionsValue268435456,
    ), // Do Not Sheathe
    FlagItem(
      0x20000000,
      FoxyGameCreatureMessages.flagsCreatureTypeFlagOptionsValue536870912,
    ), // Do Not Target On Interaction
    FlagItem(
      0x40000000,
      FoxyGameCreatureMessages.flagsCreatureTypeFlagOptionsValue1073741824,
    ), // Do Not Render Object Name
    FlagItem(
      0x80000000,
      FoxyGameCreatureMessages.flagsCreatureTypeFlagOptionsValue2147483648,
    ), // Quest Boss
  ];
}
