// Creature Template flag constant definitions
// Source: AzerothCore SharedDefines.h, UnitDefines.h

import 'package:foxy_game/src/definition/flag_item.dart';
import 'package:foxy_i18n/message.dart';

abstract final class CreatureFlags {
  /// Creature::LoadTemplateImmunities uses bit i for DispelType i.
  static const dispelTypeMaskOptions = [
    FlagItem(1 << 0, FoxyMsg.gameCreatureFlagsConditionErrorTypeOptionsValue0),
    FlagItem(1 << 1, FoxyMsg.gameCreatureFlagsMagic),
    FlagItem(1 << 2, FoxyMsg.gameCreatureFlagsCurse),
    FlagItem(1 << 3, FoxyMsg.gameCreatureFlagsDiseases),
    FlagItem(1 << 4, FoxyMsg.gameCreatureFlagsPoison),
    FlagItem(1 << 5, FoxyMsg.gameCreatureFlagsDive),
    FlagItem(1 << 6, FoxyMsg.gameCreatureFlagsInvisible),
    FlagItem(1 << 7, FoxyMsg.gameCreatureFlagsAll),
    FlagItem(1 << 8, FoxyMsg.gameCreatureFlagsSpecialNpc),
    FlagItem(1 << 9, FoxyMsg.gameCreatureFlagsInfuriating),
    FlagItem(1 << 10, FoxyMsg.gameCreatureFlagsZgCoins),
    FlagItem(1 << 11, FoxyMsg.gameCreatureFlagsOldVersionNotUsed),
  ];

  /// GroupAIFlags in AzerothCore's CreatureGroups.h.
  static const formationOptions = [
    FlagItem(0x001, FoxyMsg.gameCreatureFlagsFormationOptionsValue1),
    FlagItem(0x002, FoxyMsg.gameCreatureFlagsFormationOptionsValue2),
    FlagItem(0x004, FoxyMsg.gameCreatureFlagsFormationOptionsValue4),
    FlagItem(0x008, FoxyMsg.gameCreatureFlagsFormationOptionsValue8),
    FlagItem(0x010, FoxyMsg.gameCreatureFlagsFormationOptionsValue16),
    FlagItem(0x020, FoxyMsg.gameCreatureFlagsFormationOptionsValue32),
    FlagItem(0x200, FoxyMsg.gameCreatureFlagsFormationOptionsValue512),
  ];

  /// Unit-flag options
  static const unitFlagOptions = [
    FlagItem(
      0x00000001,
      FoxyMsg.gameCreatureFlagsUnitFlagOptionsValue1,
    ), // Server Controlled
    FlagItem(
      0x00000002,
      FoxyMsg.gameCreatureFlagsUnitFlagOptionsValue2,
    ), // Non Attackable
    FlagItem(
      0x00000004,
      FoxyMsg.gameCreatureFlagsUnitFlagOptionsValue4,
    ), // Disable Move
    FlagItem(
      0x00000008,
      FoxyMsg.gameCreatureFlagsUnitFlagOptionsValue8,
    ), // Player Controlled
    FlagItem(
      0x00000010,
      FoxyMsg.gameCreatureFlagsUnitFlagOptionsValue16,
    ), // Rename
    FlagItem(
      0x00000020,
      FoxyMsg.gameCreatureFlagsUnitFlagOptionsValue32,
    ), // Preparation
    FlagItem(0x00000040, FoxyMessage.literal('UNK_6')),
    FlagItem(
      0x00000080,
      FoxyMsg.gameCreatureFlagsUnitFlagOptionsValue128,
    ), // Not Attackable 1
    FlagItem(
      0x00000100,
      FoxyMsg.gameCreatureFlagsUnitFlagOptionsValue256,
    ), // Immune To PC
    FlagItem(
      0x00000200,
      FoxyMsg.gameCreatureFlagsUnitFlagOptionsValue512,
    ), // Immune To NPC
    FlagItem(
      0x00000400,
      FoxyMsg.gameCreatureFlagsUnitFlagOptionsValue1024,
    ), // Looting
    FlagItem(
      0x00000800,
      FoxyMsg.gameCreatureFlagsUnitFlagOptionsValue2048,
    ), // Pet In Combat
    FlagItem(0x00001000, FoxyMessage.literal('PVP')),
    FlagItem(
      0x00002000,
      FoxyMsg.gameCreatureFlagsUnitFlagOptionsValue8192,
    ), // Silenced
    FlagItem(
      0x00004000,
      FoxyMsg.gameCreatureFlagsUnitFlagOptionsValue16384,
    ), // Cannot Swim
    FlagItem(
      0x00008000,
      FoxyMsg.gameCreatureFlagsUnitFlagOptionsValue32768,
    ), // Swimming
    FlagItem(
      0x00010000,
      FoxyMsg.gameCreatureFlagsUnitFlagOptionsValue65536,
    ), // Not Attackable 2
    FlagItem(
      0x00020000,
      FoxyMsg.gameCreatureFlagsUnitFlagOptionsValue131072,
    ), // Pacified
    FlagItem(
      0x00040000,
      FoxyMsg.gameCreatureFlagsConditionUnitStateFlagsValue8,
    ), // Stunned
    FlagItem(
      0x00080000,
      FoxyMsg.gameCreatureFlagsUnitFlagOptionsValue524288,
    ), // In Combat
    FlagItem(
      0x00100000,
      FoxyMsg.gameCreatureFlagsUnitFlagOptionsValue1048576,
    ), // Taxi Flight
    FlagItem(
      0x00200000,
      FoxyMsg.gameCreatureFlagsUnitFlagOptionsValue2097152,
    ), // Disarmed
    FlagItem(
      0x00400000,
      FoxyMsg.gameCreatureFlagsUnitFlagOptionsValue4194304,
    ), // Confused
    FlagItem(
      0x00800000,
      FoxyMsg.gameCreatureFlagsUnitFlagOptionsValue8388608,
    ), // Fleeing
    FlagItem(
      0x01000000,
      FoxyMsg.gameCreatureFlagsUnitFlagOptionsValue16777216,
    ), // Possessed
    FlagItem(
      0x02000000,
      FoxyMsg.gameCreatureFlagsUnitFlagOptionsValue33554432,
    ), // Not Selectable
    FlagItem(
      0x04000000,
      FoxyMsg.gameCreatureFlagsUnitFlagOptionsValue67108864,
    ), // Skinnable
    FlagItem(
      0x08000000,
      FoxyMsg.gameCreatureFlagsUnitFlagOptionsValue134217728,
    ), // Mount
    FlagItem(0x10000000, FoxyMessage.literal('UNK_28')),
    FlagItem(
      0x20000000,
      FoxyMsg.gameCreatureFlagsUnitFlagOptionsValue536870912,
    ), // Prevent Emotes From Chat Text
    FlagItem(
      0x40000000,
      FoxyMsg.gameCreatureFlagsUnitFlagOptionsValue1073741824,
    ), // Sheathe
    FlagItem(
      0x80000000,
      FoxyMsg.gameCreatureFlagsUnitFlagOptionsValue2147483648,
    ), // Immune
  ];

  /// Unit-flag2 options
  static const unitFlag2Options = [
    FlagItem(
      0x00000001,
      FoxyMsg.gameCreatureFlagsUnitFlag2OptionsValue1,
    ), // Feign Death
    FlagItem(
      0x00000002,
      FoxyMsg.gameCreatureFlagsUnitFlag2OptionsValue2,
    ), // Hide Body
    FlagItem(
      0x00000004,
      FoxyMsg.gameCreatureFlagsUnitFlag2OptionsValue4,
    ), // Ignore Reputation
    FlagItem(
      0x00000008,
      FoxyMsg.gameCreatureFlagsUnitFlag2OptionsValue8,
    ), // Comprehend Lang
    FlagItem(
      0x00000010,
      FoxyMsg.gameCreatureFlagsUnitFlag2OptionsValue16,
    ), // Mirror Image
    FlagItem(
      0x00000020,
      FoxyMsg.gameCreatureFlagsUnitFlag2OptionsValue32,
    ), // Do Not Fade In
    FlagItem(
      0x00000040,
      FoxyMsg.gameCreatureFlagsUnitFlag2OptionsValue64,
    ), // Force Movement
    FlagItem(
      0x00000080,
      FoxyMsg.gameCreatureFlagsUnitFlag2OptionsValue128,
    ), // Disarm Offhand
    FlagItem(
      0x00000100,
      FoxyMsg.gameCreatureFlagsUnitFlag2OptionsValue256,
    ), // Disable Pred Stats
    FlagItem(
      0x00000400,
      FoxyMsg.gameCreatureFlagsUnitFlag2OptionsValue1024,
    ), // Disarm Ranged
    FlagItem(
      0x00000800,
      FoxyMsg.gameCreatureFlagsUnitFlag2OptionsValue2048,
    ), // Regenerate Power
    FlagItem(
      0x00001000,
      FoxyMsg.gameCreatureFlagsUnitFlag2OptionsValue4096,
    ), // Restrict Party Interaction
    FlagItem(
      0x00002000,
      FoxyMsg.gameCreatureFlagsUnitFlag2OptionsValue8192,
    ), // Prevent Spell Click
    FlagItem(
      0x00004000,
      FoxyMsg.gameCreatureFlagsUnitFlag2OptionsValue16384,
    ), // Allow Enemy Interact
    FlagItem(
      0x00008000,
      FoxyMsg.gameCreatureFlagsUnitFlag2OptionsValue32768,
    ), // Cannot Turn
    FlagItem(0x00010000, FoxyMessage.literal('UNK2')),
    FlagItem(
      0x00020000,
      FoxyMsg.gameCreatureFlagsUnitFlag2OptionsValue131072,
    ), // Play Death Anim
    FlagItem(
      0x00040000,
      FoxyMsg.gameCreatureFlagsUnitFlag2OptionsValue262144,
    ), // Allow Cheat Spells
    FlagItem(
      0x01000000,
      FoxyMsg.gameCreatureFlagsUnitFlag2OptionsValue16777216,
    ), // Unused 6
  ];

  /// Immunity-spell-type options
  static const spellSchoolImmuneMaskOptions = [
    FlagItem(
      0x01,
      FoxyMsg.gameCreatureFlagsDamageSchoolOptionsValue0,
    ), // Physical
    FlagItem(
      0x02,
      FoxyMsg.gameCreatureFlagsResistanceSchoolOptionsValue1,
    ), // Holy
    FlagItem(
      0x04,
      FoxyMsg.gameCreatureFlagsResistanceSchoolOptionsValue2,
    ), // Fire
    FlagItem(
      0x08,
      FoxyMsg.gameCreatureFlagsResistanceSchoolOptionsValue3,
    ), // Nature
    FlagItem(
      0x10,
      FoxyMsg.gameCreatureFlagsResistanceSchoolOptionsValue4,
    ), // Frost
    FlagItem(
      0x20,
      FoxyMsg.gameCreatureFlagsResistanceSchoolOptionsValue5,
    ), // Shadow
    FlagItem(
      0x40,
      FoxyMsg.gameCreatureFlagsResistanceSchoolOptionsValue6,
    ), // Arcane
  ];

  /// NPC-flag options
  static const npcFlagOptions = [
    FlagItem(
      0x00000001,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue1,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue12,
    ), // Gossip
    FlagItem(
      0x00000002,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue2,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue12,
    ), // Quest Giver
    FlagItem(0x00000004, FoxyMessage.literal('UNK1')),
    FlagItem(0x00000008, FoxyMessage.literal('UNK2')),
    FlagItem(
      0x00000010,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue16,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue16,
    ), // Trainer
    FlagItem(
      0x00000020,
      FoxyMsg.gameCreatureFlagsTrainerTypeOptionsValue0,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue16,
    ), // Class Trainer
    FlagItem(
      0x00000040,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue64,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue16,
    ), // Profession Trainer
    FlagItem(
      0x00000080,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue128,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue128,
    ), // Vendor
    FlagItem(
      0x00000100,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue256,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue128,
    ), // Vendor Ammo
    FlagItem(
      0x00000200,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue512,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue128,
    ), // Vendor Food
    FlagItem(
      0x00000400,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue1024,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue128,
    ), // Vendor Poison
    FlagItem(
      0x00000800,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue2048,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue128,
    ), // Vendor Reagent
    FlagItem(
      0x00001000,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue4096,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue40962,
    ), // Repair
    FlagItem(
      0x00002000,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue8192,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue40962,
    ), // Flight Master
    FlagItem(
      0x00004000,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue16384,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue40962,
    ), // Spirit Healer
    FlagItem(
      0x00008000,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue32768,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue40962,
    ), // Spirit Guide
    FlagItem(
      0x00010000,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue65536,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue40962,
    ), // Innkeeper
    FlagItem(
      0x00020000,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue131072,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue40962,
    ), // Banker
    FlagItem(
      0x00040000,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue262144,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue40962,
    ), // Petitioner
    FlagItem(
      0x00080000,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue524288,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue40962,
    ), // Tabard Designer
    FlagItem(
      0x00100000,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue1048576,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue40962,
    ), // Battlemaster
    FlagItem(
      0x00200000,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue2097152,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue40962,
    ), // Auctioneer
    FlagItem(
      0x00400000,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue4194304,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue40962,
    ), // Stable Master
    FlagItem(
      0x00800000,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue8388608,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue40962,
    ), // Guild Banker
    FlagItem(
      0x01000000,
      FoxyMsg.gameCreatureFlagsConditionSourceTypeOptionsValue18,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue16777216,
    ), // Spellclick
    FlagItem(
      0x02000000,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue33554432,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue16777216,
    ), // Player Vehicle
    FlagItem(
      0x04000000,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue67108864,
      FoxyMsg.gameCreatureFlagsNpcFlagOptionsValue40962,
    ), // Mailbox
  ];

  /// Immunity-mechanic mask options for `creature_immunities.MechanicsMask`
  /// (`1 << mechanic` from SharedDefines.h `enum Mechanics`, 1..36).
  static const mechanicImmuneMaskOptions = [
    FlagItem(
      0x0000000002,
      FoxyMsg.gameCreatureFlagsMechanicImmuneMaskOptionsValue2,
    ), // MECHANIC_CHARM = 1
    FlagItem(
      0x0000000004,
      FoxyMsg.gameCreatureFlagsMechanicImmuneMaskOptionsValue4,
    ), // MECHANIC_DISORIENTED = 2
    FlagItem(
      0x0000000008,
      FoxyMsg.gameCreatureFlagsUnitFlagOptionsValue2097152,
    ), // MECHANIC_DISARM = 3
    FlagItem(
      0x0000000010,
      FoxyMsg.gameCreatureFlagsMechanicImmuneMaskOptionsValue16,
    ), // MECHANIC_DISTRACT = 4
    FlagItem(
      0x0000000020,
      FoxyMsg.gameCreatureFlagsUnitFlagOptionsValue8388608,
    ), // MECHANIC_FEAR = 5
    FlagItem(
      0x0000000040,
      FoxyMsg.gameCreatureFlagsMechanicImmuneMaskOptionsValue64,
    ), // MECHANIC_GRIP = 6
    FlagItem(
      0x0000000080,
      FoxyMsg.gameCreatureFlagsConditionUnitStateFlagsValue1024,
    ), // MECHANIC_ROOT = 7
    FlagItem(
      0x0000000100,
      FoxyMsg.gameCreatureFlagsMechanicImmuneMaskOptionsValue256,
    ), // MECHANIC_SLOW_ATTACK = 8
    FlagItem(
      0x0000000200,
      FoxyMsg.gameCreatureFlagsUnitFlagOptionsValue8192,
    ), // MECHANIC_SILENCE = 9
    FlagItem(
      0x0000000400,
      FoxyMsg.gameCreatureFlagsSleep,
    ), // MECHANIC_SLEEP = 10
    FlagItem(
      0x0000000800,
      FoxyMsg.gameCreatureFlagsMechanicImmuneMaskOptionsValue2048,
    ), // MECHANIC_SNARE = 11
    FlagItem(
      0x0000001000,
      FoxyMsg.gameCreatureFlagsConditionUnitStateFlagsValue8,
    ), // MECHANIC_STUN = 12
    FlagItem(
      0x0000002000,
      FoxyMsg.gameCreatureFlagsMechanicImmuneMaskOptionsValue8192,
    ), // MECHANIC_FREEZE = 13
    FlagItem(
      0x0000004000,
      FoxyMsg.gameCreatureFlagsMechanicImmuneMaskOptionsValue16384,
    ), // MECHANIC_KNOCKOUT = 14
    FlagItem(
      0x0000008000,
      FoxyMsg.gameCreatureFlagsMechanicImmuneMaskOptionsValue32768,
    ), // MECHANIC_BLEED = 15
    FlagItem(
      0x0000010000,
      FoxyMsg.gameCreatureFlagsMechanicImmuneMaskOptionsValue65536,
    ), // MECHANIC_BANDAGE = 16
    FlagItem(
      0x0000020000,
      FoxyMsg.gameCreatureFlagsMechanicImmuneMaskOptionsValue131072,
    ), // MECHANIC_POLYMORPH = 17
    FlagItem(
      0x0000040000,
      FoxyMsg.gameCreatureFlagsMechanicImmuneMaskOptionsValue262144,
    ), // MECHANIC_BANISH = 18
    FlagItem(
      0x0000080000,
      FoxyMsg.gameCreatureFlagsMechanicImmuneMaskOptionsValue524288,
    ), // MECHANIC_SHIELD = 19
    FlagItem(
      0x0000100000,
      FoxyMsg.gameCreatureFlagsMechanicImmuneMaskOptionsValue1048576,
    ), // MECHANIC_SHACKLE = 20
    FlagItem(
      0x0000200000,
      FoxyMsg.gameCreatureFlagsUnitFlagOptionsValue134217728,
    ), // MECHANIC_MOUNT = 21
    FlagItem(
      0x0000400000,
      FoxyMsg.gameCreatureFlagsMechanicImmuneMaskOptionsValue4194304,
    ), // MECHANIC_INFECTED = 22
    FlagItem(
      0x0000800000,
      FoxyMsg.gameCreatureFlagsMechanicImmuneMaskOptionsValue8388608,
    ), // MECHANIC_TURN = 23
    FlagItem(
      0x0001000000,
      FoxyMsg.gameCreatureFlagsMechanicImmuneMaskOptionsValue16777216,
    ), // MECHANIC_HORROR = 24
    FlagItem(
      0x0002000000,
      FoxyMsg.gameCreatureFlagsMechanicImmuneMaskOptionsValue33554432,
    ), // MECHANIC_INVULNERABILITY = 25
    FlagItem(
      0x0004000000,
      FoxyMsg.gameCreatureFlagsMechanicImmuneMaskOptionsValue67108864,
    ), // MECHANIC_INTERRUPT = 26
    FlagItem(
      0x0008000000,
      FoxyMsg.gameCreatureFlagsMechanicImmuneMaskOptionsValue134217728,
    ), // MECHANIC_DAZE = 27
    FlagItem(
      0x0010000000,
      FoxyMsg.gameCreatureFlagsMechanicImmuneMaskOptionsValue268435456,
    ), // MECHANIC_DISCOVERY = 28
    FlagItem(
      0x0020000000,
      FoxyMsg.gameCreatureFlagsMechanicImmuneMaskOptionsValue536870912,
    ), // MECHANIC_IMMUNE_SHIELD = 29
    FlagItem(
      0x0040000000,
      FoxyMsg.gameCreatureFlagsMechanicImmuneMaskOptionsValue1073741824,
    ), // MECHANIC_SAPPED = 30
    FlagItem(
      0x0080000000,
      FoxyMsg.gameCreatureFlagsMechanicImmuneMaskOptionsValue2147483648,
    ), // MECHANIC_ENRAGED = 31
    FlagItem(
      0x0100000000,
      FoxyMsg.gameCreatureFlagsMechanicImmuneMaskOptionsValue4294967296,
    ), // MECHANIC_WOUNDED = 32
    FlagItem(
      0x0200000000,
      FoxyMsg.gameCreatureFlagsMechanicImmuneMaskOptionsValue8589934592,
    ), // MECHANIC_INFECTED_2 = 33
    FlagItem(
      0x0400000000,
      FoxyMsg.gameCreatureFlagsMechanicImmuneMaskOptionsValue17179869184,
    ), // MECHANIC_INFECTED_3 = 34
    FlagItem(
      0x0800000000,
      FoxyMsg.gameCreatureFlagsMechanicImmuneMaskOptionsValue34359738368,
    ), // MECHANIC_INFECTED_4 = 35
    FlagItem(
      0x1000000000,
      FoxyMsg.gameCreatureFlagsMechanicImmuneMaskOptionsValue68719476736,
    ), // MECHANIC_TAUNTED = 36
  ];

  static const lootModeFlagOptions = [
    FlagItem(0x0001, FoxyMsg.gameCreatureFlagsLootModeFlagOptionsValue1),
    FlagItem(0x0002, FoxyMsg.gameCreatureFlagsLootModeFlagOptionsValue2),
    FlagItem(0x0004, FoxyMsg.gameCreatureFlagsLootModeFlagOptionsValue4),
    FlagItem(0x0008, FoxyMsg.gameCreatureFlagsLootModeFlagOptionsValue8),
    FlagItem(0x0010, FoxyMsg.gameCreatureFlagsLootModeFlagOptionsValue16),
    // Not named in SharedDefines.h, but core base uses it for the 5th tier of
    // Gordok tribute.
    FlagItem(0x0020, FoxyMsg.gameCreatureFlagsLootModeFlagOptionsValue32),
    FlagItem(0x8000, FoxyMsg.gameCreatureFlagsLootModeFlagOptionsValue32768),
  ];

  /// Inhabit-type options
  static const inhabitTypeOptions = [
    FlagItem(0x01, FoxyMsg.gameCreatureFlagsInhabitTypeOptionsValue1), // Ground
    FlagItem(0x02, FoxyMsg.gameCreatureFlagsInhabitTypeOptionsValue2), // Water
    FlagItem(
      0x04,
      FoxyMsg.gameCreatureFlagsConditionTypeOptionsValue46,
    ), // Flying
    FlagItem(
      0x08,
      FoxyMsg.gameCreatureFlagsConditionUnitStateFlagsValue1024,
    ), // Root
  ];

  /// Extra-flag options
  static const flagsExtraOptions = [
    FlagItem(
      0x00000001,
      FoxyMsg.gameCreatureFlagsFlagsExtraOptionsValue1,
    ), // Instance Bind
    FlagItem(
      0x00000002,
      FoxyMsg.gameCreatureFlagsFlagsExtraOptionsValue2,
    ), // Civilian
    FlagItem(
      0x00000004,
      FoxyMsg.gameCreatureFlagsFlagsExtraOptionsValue4,
    ), // No Parry
    FlagItem(
      0x00000008,
      FoxyMsg.gameCreatureFlagsFlagsExtraOptionsValue8,
    ), // No Parry Hasten
    FlagItem(
      0x00000010,
      FoxyMsg.gameCreatureFlagsFlagsExtraOptionsValue16,
    ), // No Block
    FlagItem(
      0x00000020,
      FoxyMsg.gameCreatureFlagsFlagsExtraOptionsValue32,
    ), // No Crushing Blows
    FlagItem(
      0x00000040,
      FoxyMsg.gameCreatureFlagsFlagsExtraOptionsValue64,
    ), // No XP
    FlagItem(
      0x00000080,
      FoxyMsg.gameCreatureFlagsFlagsExtraOptionsValue128,
    ), // Trigger
    FlagItem(
      0x00000100,
      FoxyMsg.gameCreatureFlagsFlagsExtraOptionsValue256,
    ), // No Taunt
    FlagItem(
      0x00000200,
      FoxyMsg.gameCreatureFlagsFlagsExtraOptionsValue512,
    ), // No Move Flags Update
    FlagItem(
      0x00000400,
      FoxyMsg.gameCreatureFlagsFlagsExtraOptionsValue1024,
    ), // Ghost Visibility
    FlagItem(
      0x00000800,
      FoxyMsg.gameCreatureFlagsFlagsExtraOptionsValue2048,
    ), // Use Offhand Attack
    FlagItem(
      0x00001000,
      FoxyMsg.gameCreatureFlagsFlagsExtraOptionsValue4096,
    ), // No Sell Vendor
    FlagItem(
      0x00002000,
      FoxyMsg.gameCreatureFlagsFlagsExtraOptionsValue8192,
    ), // Cannot Enter Combat
    FlagItem(
      0x00004000,
      FoxyMsg.gameCreatureFlagsFlagsExtraOptionsValue16384,
    ), // World Event
    FlagItem(
      0x00008000,
      FoxyMsg.gameCreatureFlagsFlagsExtraOptionsValue32768,
    ), // Guard
    FlagItem(
      0x00010000,
      FoxyMsg.gameCreatureFlagsFlagsExtraOptionsValue65536,
    ), // Ignore Feign Death
    FlagItem(
      0x00020000,
      FoxyMsg.gameCreatureFlagsFlagsExtraOptionsValue131072,
    ), // No Crit
    FlagItem(
      0x00040000,
      FoxyMsg.gameCreatureFlagsFlagsExtraOptionsValue262144,
    ), // No Skill Gains
    FlagItem(
      0x00080000,
      FoxyMsg.gameCreatureFlagsFlagsExtraOptionsValue524288,
    ), // Taunt Diminishing Returns
    FlagItem(
      0x00100000,
      FoxyMsg.gameCreatureFlagsFlagsExtraOptionsValue1048576,
    ), // All Diminish
    FlagItem(
      0x00200000,
      FoxyMsg.gameCreatureFlagsFlagsExtraOptionsValue2097152,
    ), // No Player Damage Requirement
    FlagItem(
      0x00400000,
      FoxyMsg.gameCreatureFlagsFlagsExtraOptionsValue4194304,
    ), // Avoid AoE
    FlagItem(
      0x00800000,
      FoxyMsg.gameCreatureFlagsFlagsExtraOptionsValue8388608,
    ), // No Dodge
    FlagItem(
      0x01000000,
      FoxyMsg.gameCreatureFlagsFlagsExtraOptionsValue16777216,
    ), // Module
    FlagItem(
      0x02000000,
      FoxyMsg.gameCreatureFlagsFlagsExtraOptionsValue33554432,
    ), // Don't Call Assistance
    FlagItem(
      0x04000000,
      FoxyMsg.gameCreatureFlagsFlagsExtraOptionsValue67108864,
    ), // Ignore All Assistance Calls
    FlagItem(
      0x08000000,
      FoxyMsg.gameCreatureFlagsFlagsExtraOptionsValue134217728,
    ), // Don't Override Entry SAI
    // 0x10000000 is set dynamically by the server; never write it to the
    // database.
    FlagItem(
      0x20000000,
      FoxyMsg.gameCreatureFlagsConditionUnitStateFlagsValue268435456,
    ), // Ignore Pathfinding
    FlagItem(
      0x40000000,
      FoxyMsg.gameCreatureFlagsFlagsExtraOptionsValue1073741824,
    ), // Immunity Knockback
    FlagItem(
      0x80000000,
      FoxyMsg.gameCreatureFlagsFlagsExtraOptionsValue2147483648,
    ), // Hard Reset
  ];

  /// Dynamic-flag options
  static const dynamicFlagOptions = [
    FlagItem(
      0x00000001,
      FoxyMsg.gameCreatureFlagsDynamicFlagOptionsValue1,
    ), // Lootable
    FlagItem(
      0x00000002,
      FoxyMsg.gameCreatureFlagsDynamicFlagOptionsValue2,
    ), // Track Unit
    FlagItem(
      0x00000004,
      FoxyMsg.gameCreatureFlagsDynamicFlagOptionsValue4,
    ), // Tapped
    FlagItem(
      0x00000008,
      FoxyMsg.gameCreatureFlagsDynamicFlagOptionsValue8,
    ), // Tapped By Player
    FlagItem(
      0x00000010,
      FoxyMsg.gameCreatureFlagsDynamicFlagOptionsValue16,
    ), // Special Info
    FlagItem(
      0x00000020,
      FoxyMsg.gameCreatureFlagsAchievementCriteriaTypeOptionsValue17,
    ), // Dead
    FlagItem(
      0x00000040,
      FoxyMsg.gameCreatureFlagsDynamicFlagOptionsValue64,
    ), // Refer A Friend
    FlagItem(
      0x00000080,
      FoxyMsg.gameCreatureFlagsDynamicFlagOptionsValue128,
    ), // Tapped By All Threat List
  ];

  /// Type-flag options
  static const creatureTypeFlagOptions = [
    FlagItem(
      0x00000001,
      FoxyMsg.gameCreatureFlagsCreatureTypeFlagOptionsValue1,
    ), // Tameable
    FlagItem(
      0x00000002,
      FoxyMsg.gameCreatureFlagsCreatureTypeFlagOptionsValue2,
    ), // Visible To Ghosts
    FlagItem(
      0x00000004,
      FoxyMsg.gameCreatureFlagsCreatureTypeFlagOptionsValue4,
    ), // Boss Mob
    FlagItem(
      0x00000008,
      FoxyMsg.gameCreatureFlagsCreatureTypeFlagOptionsValue8,
    ), // No Wound Anim
    FlagItem(
      0x00000010,
      FoxyMsg.gameCreatureFlagsCreatureTypeFlagOptionsValue16,
    ), // No Faction Tooltip
    FlagItem(
      0x00000020,
      FoxyMsg.gameCreatureFlagsCreatureTypeFlagOptionsValue32,
    ), // More Audible
    FlagItem(
      0x00000040,
      FoxyMsg.gameCreatureFlagsCreatureTypeFlagOptionsValue64,
    ), // Spell Attackable
    FlagItem(
      0x00000080,
      FoxyMsg.gameCreatureFlagsCreatureTypeFlagOptionsValue128,
    ), // Interact While Dead
    FlagItem(
      0x00000100,
      FoxyMsg.gameCreatureFlagsCreatureTypeFlagOptionsValue256,
    ), // Skin With Herbalism
    FlagItem(
      0x00000200,
      FoxyMsg.gameCreatureFlagsCreatureTypeFlagOptionsValue512,
    ), // Skin With Mining
    FlagItem(
      0x00000400,
      FoxyMsg.gameCreatureFlagsCreatureTypeFlagOptionsValue1024,
    ), // No Death Message
    FlagItem(
      0x00000800,
      FoxyMsg.gameCreatureFlagsCreatureTypeFlagOptionsValue2048,
    ), // Allow Mounted Combat
    FlagItem(
      0x00001000,
      FoxyMsg.gameCreatureFlagsCreatureTypeFlagOptionsValue4096,
    ), // Can Assist
    FlagItem(
      0x00002000,
      FoxyMsg.gameCreatureFlagsCreatureTypeFlagOptionsValue8192,
    ), // No Pet Bar
    FlagItem(
      0x00004000,
      FoxyMsg.gameCreatureFlagsCreatureTypeFlagOptionsValue16384,
    ), // Mask UID
    FlagItem(
      0x00008000,
      FoxyMsg.gameCreatureFlagsCreatureTypeFlagOptionsValue32768,
    ), // Skin With Engineering
    FlagItem(
      0x00010000,
      FoxyMsg.gameCreatureFlagsCreatureTypeFlagOptionsValue65536,
    ), // Tameable Exotic
    FlagItem(
      0x00020000,
      FoxyMsg.gameCreatureFlagsCreatureTypeFlagOptionsValue131072,
    ), // Use Model Collision Size
    FlagItem(
      0x00040000,
      FoxyMsg.gameCreatureFlagsCreatureTypeFlagOptionsValue262144,
    ), // Allow Interaction While In Combat
    FlagItem(
      0x00080000,
      FoxyMsg.gameCreatureFlagsCreatureTypeFlagOptionsValue524288,
    ), // Collide With Missiles
    FlagItem(
      0x00100000,
      FoxyMsg.gameCreatureFlagsCreatureTypeFlagOptionsValue1048576,
    ), // No Name Plate
    FlagItem(
      0x00200000,
      FoxyMsg.gameCreatureFlagsCreatureTypeFlagOptionsValue2097152,
    ), // Do Not Play Mounted Animations
    FlagItem(
      0x00400000,
      FoxyMsg.gameCreatureFlagsCreatureTypeFlagOptionsValue4194304,
    ), // Link All
    FlagItem(
      0x00800000,
      FoxyMsg.gameCreatureFlagsCreatureTypeFlagOptionsValue8388608,
    ), // Interact Only With Creator
    FlagItem(
      0x01000000,
      FoxyMsg.gameCreatureFlagsCreatureTypeFlagOptionsValue16777216,
    ), // Do Not Play Unit Event Sounds
    FlagItem(
      0x02000000,
      FoxyMsg.gameCreatureFlagsCreatureTypeFlagOptionsValue33554432,
    ), // Has No Shadow Blob
    FlagItem(
      0x04000000,
      FoxyMsg.gameCreatureFlagsCreatureTypeFlagOptionsValue67108864,
    ), // Treat As Raid Unit
    FlagItem(
      0x08000000,
      FoxyMsg.gameCreatureFlagsCreatureTypeFlagOptionsValue134217728,
    ), // Force Gossip
    FlagItem(
      0x10000000,
      FoxyMsg.gameCreatureFlagsCreatureTypeFlagOptionsValue268435456,
    ), // Do Not Sheathe
    FlagItem(
      0x20000000,
      FoxyMsg.gameCreatureFlagsCreatureTypeFlagOptionsValue536870912,
    ), // Do Not Target On Interaction
    FlagItem(
      0x40000000,
      FoxyMsg.gameCreatureFlagsCreatureTypeFlagOptionsValue1073741824,
    ), // Do Not Render Object Name
    FlagItem(
      0x80000000,
      FoxyMsg.gameCreatureFlagsCreatureTypeFlagOptionsValue2147483648,
    ), // Quest Boss
  ];
}
