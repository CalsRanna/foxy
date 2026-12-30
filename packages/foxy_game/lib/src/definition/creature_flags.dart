// Creature Template flag constant definitions
// Source: AzerothCore SharedDefines.h, UnitDefines.h

import 'package:foxy_game/src/definition/flag_item.dart';
import 'package:foxy_i18n/message.dart';

abstract final class CreatureFlags {
  /// Creature::LoadTemplateImmunities uses bit i for DispelType i.
  static const dispelTypeMaskOptions = [
    FlagItem(
      1 << 0,
      FoxyConstMessages.gameCreatureFlagsConditionErrorTypeOptionsValue0,
    ),
    FlagItem(1 << 1, FoxyConstMessages.gameCreatureFlagsMagic),
    FlagItem(1 << 2, FoxyConstMessages.gameCreatureFlagsCurse),
    FlagItem(1 << 3, FoxyConstMessages.gameCreatureFlagsDiseases),
    FlagItem(1 << 4, FoxyConstMessages.gameCreatureFlagsPoison),
    FlagItem(1 << 5, FoxyConstMessages.gameCreatureFlagsDive),
    FlagItem(1 << 6, FoxyConstMessages.gameCreatureFlagsInvisible),
    FlagItem(1 << 7, FoxyConstMessages.gameCreatureFlagsAll),
    FlagItem(1 << 8, FoxyConstMessages.gameCreatureFlagsSpecialNpc),
    FlagItem(1 << 9, FoxyConstMessages.gameCreatureFlagsInfuriating),
    FlagItem(1 << 10, FoxyConstMessages.gameCreatureFlagsZgCoins),
    FlagItem(1 << 11, FoxyConstMessages.gameCreatureFlagsOldVersionNotUsed),
  ];

  /// GroupAIFlags in AzerothCore's CreatureGroups.h.
  static const formationOptions = [
    FlagItem(0x001, FoxyConstMessages.gameCreatureFlagsFormationOptionsValue1),
    FlagItem(0x002, FoxyConstMessages.gameCreatureFlagsFormationOptionsValue2),
    FlagItem(0x004, FoxyConstMessages.gameCreatureFlagsFormationOptionsValue4),
    FlagItem(0x008, FoxyConstMessages.gameCreatureFlagsFormationOptionsValue8),
    FlagItem(0x010, FoxyConstMessages.gameCreatureFlagsFormationOptionsValue16),
    FlagItem(0x020, FoxyConstMessages.gameCreatureFlagsFormationOptionsValue32),
    FlagItem(
      0x200,
      FoxyConstMessages.gameCreatureFlagsFormationOptionsValue512,
    ),
  ];

  /// Unit-flag options
  static const unitFlagOptions = [
    FlagItem(
      0x00000001,
      FoxyConstMessages.gameCreatureFlagsUnitFlagOptionsValue1,
    ), // Server Controlled
    FlagItem(
      0x00000002,
      FoxyConstMessages.gameCreatureFlagsUnitFlagOptionsValue2,
    ), // Non Attackable
    FlagItem(
      0x00000004,
      FoxyConstMessages.gameCreatureFlagsUnitFlagOptionsValue4,
    ), // Disable Move
    FlagItem(
      0x00000008,
      FoxyConstMessages.gameCreatureFlagsUnitFlagOptionsValue8,
    ), // Player Controlled
    FlagItem(
      0x00000010,
      FoxyConstMessages.gameCreatureFlagsUnitFlagOptionsValue16,
    ), // Rename
    FlagItem(
      0x00000020,
      FoxyConstMessages.gameCreatureFlagsUnitFlagOptionsValue32,
    ), // Preparation
    FlagItem(0x00000040, FoxyMessage.literal('UNK_6')),
    FlagItem(
      0x00000080,
      FoxyConstMessages.gameCreatureFlagsUnitFlagOptionsValue128,
    ), // Not Attackable 1
    FlagItem(
      0x00000100,
      FoxyConstMessages.gameCreatureFlagsUnitFlagOptionsValue256,
    ), // Immune To PC
    FlagItem(
      0x00000200,
      FoxyConstMessages.gameCreatureFlagsUnitFlagOptionsValue512,
    ), // Immune To NPC
    FlagItem(
      0x00000400,
      FoxyConstMessages.gameCreatureFlagsUnitFlagOptionsValue1024,
    ), // Looting
    FlagItem(
      0x00000800,
      FoxyConstMessages.gameCreatureFlagsUnitFlagOptionsValue2048,
    ), // Pet In Combat
    FlagItem(0x00001000, FoxyMessage.literal('PVP')),
    FlagItem(
      0x00002000,
      FoxyConstMessages.gameCreatureFlagsUnitFlagOptionsValue8192,
    ), // Silenced
    FlagItem(
      0x00004000,
      FoxyConstMessages.gameCreatureFlagsUnitFlagOptionsValue16384,
    ), // Cannot Swim
    FlagItem(
      0x00008000,
      FoxyConstMessages.gameCreatureFlagsUnitFlagOptionsValue32768,
    ), // Swimming
    FlagItem(
      0x00010000,
      FoxyConstMessages.gameCreatureFlagsUnitFlagOptionsValue65536,
    ), // Not Attackable 2
    FlagItem(
      0x00020000,
      FoxyConstMessages.gameCreatureFlagsUnitFlagOptionsValue131072,
    ), // Pacified
    FlagItem(
      0x00040000,
      FoxyConstMessages.gameCreatureFlagsConditionUnitStateFlagsValue8,
    ), // Stunned
    FlagItem(
      0x00080000,
      FoxyConstMessages.gameCreatureFlagsUnitFlagOptionsValue524288,
    ), // In Combat
    FlagItem(
      0x00100000,
      FoxyConstMessages.gameCreatureFlagsUnitFlagOptionsValue1048576,
    ), // Taxi Flight
    FlagItem(
      0x00200000,
      FoxyConstMessages.gameCreatureFlagsUnitFlagOptionsValue2097152,
    ), // Disarmed
    FlagItem(
      0x00400000,
      FoxyConstMessages.gameCreatureFlagsUnitFlagOptionsValue4194304,
    ), // Confused
    FlagItem(
      0x00800000,
      FoxyConstMessages.gameCreatureFlagsUnitFlagOptionsValue8388608,
    ), // Fleeing
    FlagItem(
      0x01000000,
      FoxyConstMessages.gameCreatureFlagsUnitFlagOptionsValue16777216,
    ), // Possessed
    FlagItem(
      0x02000000,
      FoxyConstMessages.gameCreatureFlagsUnitFlagOptionsValue33554432,
    ), // Not Selectable
    FlagItem(
      0x04000000,
      FoxyConstMessages.gameCreatureFlagsUnitFlagOptionsValue67108864,
    ), // Skinnable
    FlagItem(
      0x08000000,
      FoxyConstMessages.gameCreatureFlagsUnitFlagOptionsValue134217728,
    ), // Mount
    FlagItem(0x10000000, FoxyMessage.literal('UNK_28')),
    FlagItem(
      0x20000000,
      FoxyConstMessages.gameCreatureFlagsUnitFlagOptionsValue536870912,
    ), // Prevent Emotes From Chat Text
    FlagItem(
      0x40000000,
      FoxyConstMessages.gameCreatureFlagsUnitFlagOptionsValue1073741824,
    ), // Sheathe
    FlagItem(
      0x80000000,
      FoxyConstMessages.gameCreatureFlagsUnitFlagOptionsValue2147483648,
    ), // Immune
  ];

  /// Unit-flag2 options
  static const unitFlag2Options = [
    FlagItem(
      0x00000001,
      FoxyConstMessages.gameCreatureFlagsUnitFlag2OptionsValue1,
    ), // Feign Death
    FlagItem(
      0x00000002,
      FoxyConstMessages.gameCreatureFlagsUnitFlag2OptionsValue2,
    ), // Hide Body
    FlagItem(
      0x00000004,
      FoxyConstMessages.gameCreatureFlagsUnitFlag2OptionsValue4,
    ), // Ignore Reputation
    FlagItem(
      0x00000008,
      FoxyConstMessages.gameCreatureFlagsUnitFlag2OptionsValue8,
    ), // Comprehend Lang
    FlagItem(
      0x00000010,
      FoxyConstMessages.gameCreatureFlagsUnitFlag2OptionsValue16,
    ), // Mirror Image
    FlagItem(
      0x00000020,
      FoxyConstMessages.gameCreatureFlagsUnitFlag2OptionsValue32,
    ), // Do Not Fade In
    FlagItem(
      0x00000040,
      FoxyConstMessages.gameCreatureFlagsUnitFlag2OptionsValue64,
    ), // Force Movement
    FlagItem(
      0x00000080,
      FoxyConstMessages.gameCreatureFlagsUnitFlag2OptionsValue128,
    ), // Disarm Offhand
    FlagItem(
      0x00000100,
      FoxyConstMessages.gameCreatureFlagsUnitFlag2OptionsValue256,
    ), // Disable Pred Stats
    FlagItem(
      0x00000400,
      FoxyConstMessages.gameCreatureFlagsUnitFlag2OptionsValue1024,
    ), // Disarm Ranged
    FlagItem(
      0x00000800,
      FoxyConstMessages.gameCreatureFlagsUnitFlag2OptionsValue2048,
    ), // Regenerate Power
    FlagItem(
      0x00001000,
      FoxyConstMessages.gameCreatureFlagsUnitFlag2OptionsValue4096,
    ), // Restrict Party Interaction
    FlagItem(
      0x00002000,
      FoxyConstMessages.gameCreatureFlagsUnitFlag2OptionsValue8192,
    ), // Prevent Spell Click
    FlagItem(
      0x00004000,
      FoxyConstMessages.gameCreatureFlagsUnitFlag2OptionsValue16384,
    ), // Allow Enemy Interact
    FlagItem(
      0x00008000,
      FoxyConstMessages.gameCreatureFlagsUnitFlag2OptionsValue32768,
    ), // Cannot Turn
    FlagItem(0x00010000, FoxyMessage.literal('UNK2')),
    FlagItem(
      0x00020000,
      FoxyConstMessages.gameCreatureFlagsUnitFlag2OptionsValue131072,
    ), // Play Death Anim
    FlagItem(
      0x00040000,
      FoxyConstMessages.gameCreatureFlagsUnitFlag2OptionsValue262144,
    ), // Allow Cheat Spells
    FlagItem(
      0x01000000,
      FoxyConstMessages.gameCreatureFlagsUnitFlag2OptionsValue16777216,
    ), // Unused 6
  ];

  /// Immunity-spell-type options
  static const spellSchoolImmuneMaskOptions = [
    FlagItem(
      0x01,
      FoxyConstMessages.gameCreatureFlagsDamageSchoolOptionsValue0,
    ), // Physical
    FlagItem(
      0x02,
      FoxyConstMessages.gameCreatureFlagsResistanceSchoolOptionsValue1,
    ), // Holy
    FlagItem(
      0x04,
      FoxyConstMessages.gameCreatureFlagsResistanceSchoolOptionsValue2,
    ), // Fire
    FlagItem(
      0x08,
      FoxyConstMessages.gameCreatureFlagsResistanceSchoolOptionsValue3,
    ), // Nature
    FlagItem(
      0x10,
      FoxyConstMessages.gameCreatureFlagsResistanceSchoolOptionsValue4,
    ), // Frost
    FlagItem(
      0x20,
      FoxyConstMessages.gameCreatureFlagsResistanceSchoolOptionsValue5,
    ), // Shadow
    FlagItem(
      0x40,
      FoxyConstMessages.gameCreatureFlagsResistanceSchoolOptionsValue6,
    ), // Arcane
  ];

  /// NPC-flag options
  static const npcFlagOptions = [
    FlagItem(
      0x00000001,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue1,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue12,
    ), // Gossip
    FlagItem(
      0x00000002,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue2,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue12,
    ), // Quest Giver
    FlagItem(0x00000004, FoxyMessage.literal('UNK1')),
    FlagItem(0x00000008, FoxyMessage.literal('UNK2')),
    FlagItem(
      0x00000010,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue16,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue16,
    ), // Trainer
    FlagItem(
      0x00000020,
      FoxyConstMessages.gameCreatureFlagsTrainerTypeOptionsValue0,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue16,
    ), // Class Trainer
    FlagItem(
      0x00000040,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue64,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue16,
    ), // Profession Trainer
    FlagItem(
      0x00000080,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue128,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue128,
    ), // Vendor
    FlagItem(
      0x00000100,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue256,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue128,
    ), // Vendor Ammo
    FlagItem(
      0x00000200,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue512,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue128,
    ), // Vendor Food
    FlagItem(
      0x00000400,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue1024,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue128,
    ), // Vendor Poison
    FlagItem(
      0x00000800,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue2048,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue128,
    ), // Vendor Reagent
    FlagItem(
      0x00001000,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue4096,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue40962,
    ), // Repair
    FlagItem(
      0x00002000,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue8192,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue40962,
    ), // Flight Master
    FlagItem(
      0x00004000,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue16384,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue40962,
    ), // Spirit Healer
    FlagItem(
      0x00008000,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue32768,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue40962,
    ), // Spirit Guide
    FlagItem(
      0x00010000,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue65536,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue40962,
    ), // Innkeeper
    FlagItem(
      0x00020000,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue131072,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue40962,
    ), // Banker
    FlagItem(
      0x00040000,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue262144,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue40962,
    ), // Petitioner
    FlagItem(
      0x00080000,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue524288,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue40962,
    ), // Tabard Designer
    FlagItem(
      0x00100000,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue1048576,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue40962,
    ), // Battlemaster
    FlagItem(
      0x00200000,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue2097152,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue40962,
    ), // Auctioneer
    FlagItem(
      0x00400000,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue4194304,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue40962,
    ), // Stable Master
    FlagItem(
      0x00800000,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue8388608,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue40962,
    ), // Guild Banker
    FlagItem(
      0x01000000,
      FoxyConstMessages.gameCreatureFlagsConditionSourceTypeOptionsValue18,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue16777216,
    ), // Spellclick
    FlagItem(
      0x02000000,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue33554432,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue16777216,
    ), // Player Vehicle
    FlagItem(
      0x04000000,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue67108864,
      FoxyConstMessages.gameCreatureFlagsNpcFlagOptionsValue40962,
    ), // Mailbox
  ];

  /// Immunity-mechanic mask options for `creature_immunities.MechanicsMask`
  /// (`1 << mechanic` from SharedDefines.h `enum Mechanics`, 1..36).
  static const mechanicImmuneMaskOptions = [
    FlagItem(
      0x0000000002,
      FoxyConstMessages.gameCreatureFlagsMechanicImmuneMaskOptionsValue2,
    ), // MECHANIC_CHARM = 1
    FlagItem(
      0x0000000004,
      FoxyConstMessages.gameCreatureFlagsMechanicImmuneMaskOptionsValue4,
    ), // MECHANIC_DISORIENTED = 2
    FlagItem(
      0x0000000008,
      FoxyConstMessages.gameCreatureFlagsUnitFlagOptionsValue2097152,
    ), // MECHANIC_DISARM = 3
    FlagItem(
      0x0000000010,
      FoxyConstMessages.gameCreatureFlagsMechanicImmuneMaskOptionsValue16,
    ), // MECHANIC_DISTRACT = 4
    FlagItem(
      0x0000000020,
      FoxyConstMessages.gameCreatureFlagsUnitFlagOptionsValue8388608,
    ), // MECHANIC_FEAR = 5
    FlagItem(
      0x0000000040,
      FoxyConstMessages.gameCreatureFlagsMechanicImmuneMaskOptionsValue64,
    ), // MECHANIC_GRIP = 6
    FlagItem(
      0x0000000080,
      FoxyConstMessages.gameCreatureFlagsConditionUnitStateFlagsValue1024,
    ), // MECHANIC_ROOT = 7
    FlagItem(
      0x0000000100,
      FoxyConstMessages.gameCreatureFlagsMechanicImmuneMaskOptionsValue256,
    ), // MECHANIC_SLOW_ATTACK = 8
    FlagItem(
      0x0000000200,
      FoxyConstMessages.gameCreatureFlagsUnitFlagOptionsValue8192,
    ), // MECHANIC_SILENCE = 9
    FlagItem(
      0x0000000400,
      FoxyConstMessages.gameCreatureFlagsSleep,
    ), // MECHANIC_SLEEP = 10
    FlagItem(
      0x0000000800,
      FoxyConstMessages.gameCreatureFlagsMechanicImmuneMaskOptionsValue2048,
    ), // MECHANIC_SNARE = 11
    FlagItem(
      0x0000001000,
      FoxyConstMessages.gameCreatureFlagsConditionUnitStateFlagsValue8,
    ), // MECHANIC_STUN = 12
    FlagItem(
      0x0000002000,
      FoxyConstMessages.gameCreatureFlagsMechanicImmuneMaskOptionsValue8192,
    ), // MECHANIC_FREEZE = 13
    FlagItem(
      0x0000004000,
      FoxyConstMessages.gameCreatureFlagsMechanicImmuneMaskOptionsValue16384,
    ), // MECHANIC_KNOCKOUT = 14
    FlagItem(
      0x0000008000,
      FoxyConstMessages.gameCreatureFlagsMechanicImmuneMaskOptionsValue32768,
    ), // MECHANIC_BLEED = 15
    FlagItem(
      0x0000010000,
      FoxyConstMessages.gameCreatureFlagsMechanicImmuneMaskOptionsValue65536,
    ), // MECHANIC_BANDAGE = 16
    FlagItem(
      0x0000020000,
      FoxyConstMessages.gameCreatureFlagsMechanicImmuneMaskOptionsValue131072,
    ), // MECHANIC_POLYMORPH = 17
    FlagItem(
      0x0000040000,
      FoxyConstMessages.gameCreatureFlagsMechanicImmuneMaskOptionsValue262144,
    ), // MECHANIC_BANISH = 18
    FlagItem(
      0x0000080000,
      FoxyConstMessages.gameCreatureFlagsMechanicImmuneMaskOptionsValue524288,
    ), // MECHANIC_SHIELD = 19
    FlagItem(
      0x0000100000,
      FoxyConstMessages.gameCreatureFlagsMechanicImmuneMaskOptionsValue1048576,
    ), // MECHANIC_SHACKLE = 20
    FlagItem(
      0x0000200000,
      FoxyConstMessages.gameCreatureFlagsUnitFlagOptionsValue134217728,
    ), // MECHANIC_MOUNT = 21
    FlagItem(
      0x0000400000,
      FoxyConstMessages.gameCreatureFlagsMechanicImmuneMaskOptionsValue4194304,
    ), // MECHANIC_INFECTED = 22
    FlagItem(
      0x0000800000,
      FoxyConstMessages.gameCreatureFlagsMechanicImmuneMaskOptionsValue8388608,
    ), // MECHANIC_TURN = 23
    FlagItem(
      0x0001000000,
      FoxyConstMessages.gameCreatureFlagsMechanicImmuneMaskOptionsValue16777216,
    ), // MECHANIC_HORROR = 24
    FlagItem(
      0x0002000000,
      FoxyConstMessages.gameCreatureFlagsMechanicImmuneMaskOptionsValue33554432,
    ), // MECHANIC_INVULNERABILITY = 25
    FlagItem(
      0x0004000000,
      FoxyConstMessages.gameCreatureFlagsMechanicImmuneMaskOptionsValue67108864,
    ), // MECHANIC_INTERRUPT = 26
    FlagItem(
      0x0008000000,
      FoxyConstMessages
          .gameCreatureFlagsMechanicImmuneMaskOptionsValue134217728,
    ), // MECHANIC_DAZE = 27
    FlagItem(
      0x0010000000,
      FoxyConstMessages
          .gameCreatureFlagsMechanicImmuneMaskOptionsValue268435456,
    ), // MECHANIC_DISCOVERY = 28
    FlagItem(
      0x0020000000,
      FoxyConstMessages
          .gameCreatureFlagsMechanicImmuneMaskOptionsValue536870912,
    ), // MECHANIC_IMMUNE_SHIELD = 29
    FlagItem(
      0x0040000000,
      FoxyConstMessages
          .gameCreatureFlagsMechanicImmuneMaskOptionsValue1073741824,
    ), // MECHANIC_SAPPED = 30
    FlagItem(
      0x0080000000,
      FoxyConstMessages
          .gameCreatureFlagsMechanicImmuneMaskOptionsValue2147483648,
    ), // MECHANIC_ENRAGED = 31
    FlagItem(
      0x0100000000,
      FoxyConstMessages
          .gameCreatureFlagsMechanicImmuneMaskOptionsValue4294967296,
    ), // MECHANIC_WOUNDED = 32
    FlagItem(
      0x0200000000,
      FoxyConstMessages
          .gameCreatureFlagsMechanicImmuneMaskOptionsValue8589934592,
    ), // MECHANIC_INFECTED_2 = 33
    FlagItem(
      0x0400000000,
      FoxyConstMessages
          .gameCreatureFlagsMechanicImmuneMaskOptionsValue17179869184,
    ), // MECHANIC_INFECTED_3 = 34
    FlagItem(
      0x0800000000,
      FoxyConstMessages
          .gameCreatureFlagsMechanicImmuneMaskOptionsValue34359738368,
    ), // MECHANIC_INFECTED_4 = 35
    FlagItem(
      0x1000000000,
      FoxyConstMessages
          .gameCreatureFlagsMechanicImmuneMaskOptionsValue68719476736,
    ), // MECHANIC_TAUNTED = 36
  ];

  static const lootModeFlagOptions = [
    FlagItem(
      0x0001,
      FoxyConstMessages.gameCreatureFlagsLootModeFlagOptionsValue1,
    ),
    FlagItem(
      0x0002,
      FoxyConstMessages.gameCreatureFlagsLootModeFlagOptionsValue2,
    ),
    FlagItem(
      0x0004,
      FoxyConstMessages.gameCreatureFlagsLootModeFlagOptionsValue4,
    ),
    FlagItem(
      0x0008,
      FoxyConstMessages.gameCreatureFlagsLootModeFlagOptionsValue8,
    ),
    FlagItem(
      0x0010,
      FoxyConstMessages.gameCreatureFlagsLootModeFlagOptionsValue16,
    ),
    // Not named in SharedDefines.h, but core base uses it for the 5th tier of
    // Gordok tribute.
    FlagItem(
      0x0020,
      FoxyConstMessages.gameCreatureFlagsLootModeFlagOptionsValue32,
    ),
    FlagItem(
      0x8000,
      FoxyConstMessages.gameCreatureFlagsLootModeFlagOptionsValue32768,
    ),
  ];

  /// Inhabit-type options
  static const inhabitTypeOptions = [
    FlagItem(
      0x01,
      FoxyConstMessages.gameCreatureFlagsInhabitTypeOptionsValue1,
    ), // Ground
    FlagItem(
      0x02,
      FoxyConstMessages.gameCreatureFlagsInhabitTypeOptionsValue2,
    ), // Water
    FlagItem(
      0x04,
      FoxyConstMessages.gameCreatureFlagsConditionTypeOptionsValue46,
    ), // Flying
    FlagItem(
      0x08,
      FoxyConstMessages.gameCreatureFlagsConditionUnitStateFlagsValue1024,
    ), // Root
  ];

  /// Extra-flag options
  static const flagsExtraOptions = [
    FlagItem(
      0x00000001,
      FoxyConstMessages.gameCreatureFlagsFlagsExtraOptionsValue1,
    ), // Instance Bind
    FlagItem(
      0x00000002,
      FoxyConstMessages.gameCreatureFlagsFlagsExtraOptionsValue2,
    ), // Civilian
    FlagItem(
      0x00000004,
      FoxyConstMessages.gameCreatureFlagsFlagsExtraOptionsValue4,
    ), // No Parry
    FlagItem(
      0x00000008,
      FoxyConstMessages.gameCreatureFlagsFlagsExtraOptionsValue8,
    ), // No Parry Hasten
    FlagItem(
      0x00000010,
      FoxyConstMessages.gameCreatureFlagsFlagsExtraOptionsValue16,
    ), // No Block
    FlagItem(
      0x00000020,
      FoxyConstMessages.gameCreatureFlagsFlagsExtraOptionsValue32,
    ), // No Crushing Blows
    FlagItem(
      0x00000040,
      FoxyConstMessages.gameCreatureFlagsFlagsExtraOptionsValue64,
    ), // No XP
    FlagItem(
      0x00000080,
      FoxyConstMessages.gameCreatureFlagsFlagsExtraOptionsValue128,
    ), // Trigger
    FlagItem(
      0x00000100,
      FoxyConstMessages.gameCreatureFlagsFlagsExtraOptionsValue256,
    ), // No Taunt
    FlagItem(
      0x00000200,
      FoxyConstMessages.gameCreatureFlagsFlagsExtraOptionsValue512,
    ), // No Move Flags Update
    FlagItem(
      0x00000400,
      FoxyConstMessages.gameCreatureFlagsFlagsExtraOptionsValue1024,
    ), // Ghost Visibility
    FlagItem(
      0x00000800,
      FoxyConstMessages.gameCreatureFlagsFlagsExtraOptionsValue2048,
    ), // Use Offhand Attack
    FlagItem(
      0x00001000,
      FoxyConstMessages.gameCreatureFlagsFlagsExtraOptionsValue4096,
    ), // No Sell Vendor
    FlagItem(
      0x00002000,
      FoxyConstMessages.gameCreatureFlagsFlagsExtraOptionsValue8192,
    ), // Cannot Enter Combat
    FlagItem(
      0x00004000,
      FoxyConstMessages.gameCreatureFlagsFlagsExtraOptionsValue16384,
    ), // World Event
    FlagItem(
      0x00008000,
      FoxyConstMessages.gameCreatureFlagsFlagsExtraOptionsValue32768,
    ), // Guard
    FlagItem(
      0x00010000,
      FoxyConstMessages.gameCreatureFlagsFlagsExtraOptionsValue65536,
    ), // Ignore Feign Death
    FlagItem(
      0x00020000,
      FoxyConstMessages.gameCreatureFlagsFlagsExtraOptionsValue131072,
    ), // No Crit
    FlagItem(
      0x00040000,
      FoxyConstMessages.gameCreatureFlagsFlagsExtraOptionsValue262144,
    ), // No Skill Gains
    FlagItem(
      0x00080000,
      FoxyConstMessages.gameCreatureFlagsFlagsExtraOptionsValue524288,
    ), // Taunt Diminishing Returns
    FlagItem(
      0x00100000,
      FoxyConstMessages.gameCreatureFlagsFlagsExtraOptionsValue1048576,
    ), // All Diminish
    FlagItem(
      0x00200000,
      FoxyConstMessages.gameCreatureFlagsFlagsExtraOptionsValue2097152,
    ), // No Player Damage Requirement
    FlagItem(
      0x00400000,
      FoxyConstMessages.gameCreatureFlagsFlagsExtraOptionsValue4194304,
    ), // Avoid AoE
    FlagItem(
      0x00800000,
      FoxyConstMessages.gameCreatureFlagsFlagsExtraOptionsValue8388608,
    ), // No Dodge
    FlagItem(
      0x01000000,
      FoxyConstMessages.gameCreatureFlagsFlagsExtraOptionsValue16777216,
    ), // Module
    FlagItem(
      0x02000000,
      FoxyConstMessages.gameCreatureFlagsFlagsExtraOptionsValue33554432,
    ), // Don't Call Assistance
    FlagItem(
      0x04000000,
      FoxyConstMessages.gameCreatureFlagsFlagsExtraOptionsValue67108864,
    ), // Ignore All Assistance Calls
    FlagItem(
      0x08000000,
      FoxyConstMessages.gameCreatureFlagsFlagsExtraOptionsValue134217728,
    ), // Don't Override Entry SAI
    // 0x10000000 is set dynamically by the server; never write it to the
    // database.
    FlagItem(
      0x20000000,
      FoxyConstMessages.gameCreatureFlagsConditionUnitStateFlagsValue268435456,
    ), // Ignore Pathfinding
    FlagItem(
      0x40000000,
      FoxyConstMessages.gameCreatureFlagsFlagsExtraOptionsValue1073741824,
    ), // Immunity Knockback
    FlagItem(
      0x80000000,
      FoxyConstMessages.gameCreatureFlagsFlagsExtraOptionsValue2147483648,
    ), // Hard Reset
  ];

  /// Dynamic-flag options
  static const dynamicFlagOptions = [
    FlagItem(
      0x00000001,
      FoxyConstMessages.gameCreatureFlagsDynamicFlagOptionsValue1,
    ), // Lootable
    FlagItem(
      0x00000002,
      FoxyConstMessages.gameCreatureFlagsDynamicFlagOptionsValue2,
    ), // Track Unit
    FlagItem(
      0x00000004,
      FoxyConstMessages.gameCreatureFlagsDynamicFlagOptionsValue4,
    ), // Tapped
    FlagItem(
      0x00000008,
      FoxyConstMessages.gameCreatureFlagsDynamicFlagOptionsValue8,
    ), // Tapped By Player
    FlagItem(
      0x00000010,
      FoxyConstMessages.gameCreatureFlagsDynamicFlagOptionsValue16,
    ), // Special Info
    FlagItem(
      0x00000020,
      FoxyConstMessages.gameCreatureFlagsAchievementCriteriaTypeOptionsValue17,
    ), // Dead
    FlagItem(
      0x00000040,
      FoxyConstMessages.gameCreatureFlagsDynamicFlagOptionsValue64,
    ), // Refer A Friend
    FlagItem(
      0x00000080,
      FoxyConstMessages.gameCreatureFlagsDynamicFlagOptionsValue128,
    ), // Tapped By All Threat List
  ];

  /// Type-flag options
  static const creatureTypeFlagOptions = [
    FlagItem(
      0x00000001,
      FoxyConstMessages.gameCreatureFlagsCreatureTypeFlagOptionsValue1,
    ), // Tameable
    FlagItem(
      0x00000002,
      FoxyConstMessages.gameCreatureFlagsCreatureTypeFlagOptionsValue2,
    ), // Visible To Ghosts
    FlagItem(
      0x00000004,
      FoxyConstMessages.gameCreatureFlagsCreatureTypeFlagOptionsValue4,
    ), // Boss Mob
    FlagItem(
      0x00000008,
      FoxyConstMessages.gameCreatureFlagsCreatureTypeFlagOptionsValue8,
    ), // No Wound Anim
    FlagItem(
      0x00000010,
      FoxyConstMessages.gameCreatureFlagsCreatureTypeFlagOptionsValue16,
    ), // No Faction Tooltip
    FlagItem(
      0x00000020,
      FoxyConstMessages.gameCreatureFlagsCreatureTypeFlagOptionsValue32,
    ), // More Audible
    FlagItem(
      0x00000040,
      FoxyConstMessages.gameCreatureFlagsCreatureTypeFlagOptionsValue64,
    ), // Spell Attackable
    FlagItem(
      0x00000080,
      FoxyConstMessages.gameCreatureFlagsCreatureTypeFlagOptionsValue128,
    ), // Interact While Dead
    FlagItem(
      0x00000100,
      FoxyConstMessages.gameCreatureFlagsCreatureTypeFlagOptionsValue256,
    ), // Skin With Herbalism
    FlagItem(
      0x00000200,
      FoxyConstMessages.gameCreatureFlagsCreatureTypeFlagOptionsValue512,
    ), // Skin With Mining
    FlagItem(
      0x00000400,
      FoxyConstMessages.gameCreatureFlagsCreatureTypeFlagOptionsValue1024,
    ), // No Death Message
    FlagItem(
      0x00000800,
      FoxyConstMessages.gameCreatureFlagsCreatureTypeFlagOptionsValue2048,
    ), // Allow Mounted Combat
    FlagItem(
      0x00001000,
      FoxyConstMessages.gameCreatureFlagsCreatureTypeFlagOptionsValue4096,
    ), // Can Assist
    FlagItem(
      0x00002000,
      FoxyConstMessages.gameCreatureFlagsCreatureTypeFlagOptionsValue8192,
    ), // No Pet Bar
    FlagItem(
      0x00004000,
      FoxyConstMessages.gameCreatureFlagsCreatureTypeFlagOptionsValue16384,
    ), // Mask UID
    FlagItem(
      0x00008000,
      FoxyConstMessages.gameCreatureFlagsCreatureTypeFlagOptionsValue32768,
    ), // Skin With Engineering
    FlagItem(
      0x00010000,
      FoxyConstMessages.gameCreatureFlagsCreatureTypeFlagOptionsValue65536,
    ), // Tameable Exotic
    FlagItem(
      0x00020000,
      FoxyConstMessages.gameCreatureFlagsCreatureTypeFlagOptionsValue131072,
    ), // Use Model Collision Size
    FlagItem(
      0x00040000,
      FoxyConstMessages.gameCreatureFlagsCreatureTypeFlagOptionsValue262144,
    ), // Allow Interaction While In Combat
    FlagItem(
      0x00080000,
      FoxyConstMessages.gameCreatureFlagsCreatureTypeFlagOptionsValue524288,
    ), // Collide With Missiles
    FlagItem(
      0x00100000,
      FoxyConstMessages.gameCreatureFlagsCreatureTypeFlagOptionsValue1048576,
    ), // No Name Plate
    FlagItem(
      0x00200000,
      FoxyConstMessages.gameCreatureFlagsCreatureTypeFlagOptionsValue2097152,
    ), // Do Not Play Mounted Animations
    FlagItem(
      0x00400000,
      FoxyConstMessages.gameCreatureFlagsCreatureTypeFlagOptionsValue4194304,
    ), // Link All
    FlagItem(
      0x00800000,
      FoxyConstMessages.gameCreatureFlagsCreatureTypeFlagOptionsValue8388608,
    ), // Interact Only With Creator
    FlagItem(
      0x01000000,
      FoxyConstMessages.gameCreatureFlagsCreatureTypeFlagOptionsValue16777216,
    ), // Do Not Play Unit Event Sounds
    FlagItem(
      0x02000000,
      FoxyConstMessages.gameCreatureFlagsCreatureTypeFlagOptionsValue33554432,
    ), // Has No Shadow Blob
    FlagItem(
      0x04000000,
      FoxyConstMessages.gameCreatureFlagsCreatureTypeFlagOptionsValue67108864,
    ), // Treat As Raid Unit
    FlagItem(
      0x08000000,
      FoxyConstMessages.gameCreatureFlagsCreatureTypeFlagOptionsValue134217728,
    ), // Force Gossip
    FlagItem(
      0x10000000,
      FoxyConstMessages.gameCreatureFlagsCreatureTypeFlagOptionsValue268435456,
    ), // Do Not Sheathe
    FlagItem(
      0x20000000,
      FoxyConstMessages.gameCreatureFlagsCreatureTypeFlagOptionsValue536870912,
    ), // Do Not Target On Interaction
    FlagItem(
      0x40000000,
      FoxyConstMessages.gameCreatureFlagsCreatureTypeFlagOptionsValue1073741824,
    ), // Do Not Render Object Name
    FlagItem(
      0x80000000,
      FoxyConstMessages.gameCreatureFlagsCreatureTypeFlagOptionsValue2147483648,
    ), // Quest Boss
  ];
}
