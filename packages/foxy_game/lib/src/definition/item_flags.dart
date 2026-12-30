// Item Template flag constant definitions
// Source: AzerothCore SharedDefines.h, ItemDefines.h

import 'package:foxy_game/src/definition/flag_item.dart';
import 'package:foxy_i18n/message.dart';

abstract final class ItemFlags {
  /// SocketColor is a bitmask; the server allows any combination of the four
  /// colors.
  static const itemSocketColorFlagOptions = [
    FlagItem(1, FoxyConstMessages.gameItemFlagsGemPropertyColorOptionsValue1),
    FlagItem(2, FoxyConstMessages.gameItemFlagsGemPropertyColorOptionsValue2),
    FlagItem(4, FoxyConstMessages.gameItemFlagsGemPropertyColorOptionsValue4),
    FlagItem(8, FoxyConstMessages.gameItemFlagsGemPropertyColorOptionsValue8),
  ];

  /// ScalingStatValue scaling-stat-mask options
  static const itemScalingStatValueOptions = [
    FlagItem(
      0x00000001,
      FoxyConstMessages.gameItemFlagsItemScalingStatValueOptionsValue1,
    ),
    FlagItem(
      0x00000002,
      FoxyConstMessages.gameItemFlagsItemScalingStatValueOptionsValue2,
    ),
    FlagItem(
      0x00000004,
      FoxyConstMessages.gameItemFlagsItemScalingStatValueOptionsValue4,
    ),
    FlagItem(
      0x00000008,
      FoxyConstMessages.gameItemFlagsItemScalingStatValueOptionsValue8,
    ),
    FlagItem(
      0x00000010,
      FoxyConstMessages.gameItemFlagsItemScalingStatValueOptionsValue16,
    ),
    FlagItem(
      0x00000020,
      FoxyConstMessages.gameItemFlagsItemScalingStatValueOptionsValue32,
    ),
    FlagItem(
      0x00000040,
      FoxyConstMessages.gameItemFlagsItemScalingStatValueOptionsValue64,
    ),
    FlagItem(
      0x00000080,
      FoxyConstMessages.gameItemFlagsItemScalingStatValueOptionsValue128,
    ),
    FlagItem(
      0x00000100,
      FoxyConstMessages.gameItemFlagsItemScalingStatValueOptionsValue256,
    ),
    FlagItem(
      0x00000200,
      FoxyConstMessages.gameItemFlagsItemScalingStatValueOptionsValue512,
    ),
    FlagItem(
      0x00000400,
      FoxyConstMessages.gameItemFlagsItemScalingStatValueOptionsValue1024,
    ),
    FlagItem(
      0x00000800,
      FoxyConstMessages.gameItemFlagsItemScalingStatValueOptionsValue2048,
    ),
    FlagItem(
      0x00001000,
      FoxyConstMessages.gameItemFlagsItemScalingStatValueOptionsValue4096,
    ),
    FlagItem(
      0x00002000,
      FoxyConstMessages.gameItemFlagsItemScalingStatValueOptionsValue8192,
    ),
    FlagItem(
      0x00004000,
      FoxyConstMessages.gameItemFlagsItemScalingStatValueOptionsValue16384,
    ),
    FlagItem(
      0x00008000,
      FoxyConstMessages.gameItemFlagsItemStatTypeOptionsValue45,
    ),
    FlagItem(
      0x00040000,
      FoxyConstMessages.gameItemFlagsItemScalingStatValueOptionsValue262144,
    ),
    FlagItem(
      0x00080000,
      FoxyConstMessages.gameItemFlagsItemScalingStatValueOptionsValue524288,
    ),
    FlagItem(
      0x00100000,
      FoxyConstMessages.gameItemFlagsItemScalingStatValueOptionsValue1048576,
    ),
    FlagItem(
      0x00200000,
      FoxyConstMessages.gameItemFlagsItemScalingStatValueOptionsValue2097152,
    ),
    FlagItem(
      0x00400000,
      FoxyConstMessages.gameItemFlagsItemScalingStatValueOptionsValue4194304,
    ),
    FlagItem(
      0x00800000,
      FoxyConstMessages.gameItemFlagsItemScalingStatValueOptionsValue8388608,
    ),
  ];

  /// Item FlagsExtra options
  static const itemFlagsExtraOptions = [
    FlagItem(
      1,
      FoxyConstMessages.gameItemFlagsAchievementFactionOptionsValue0,
    ), // Horde
    FlagItem(
      2,
      FoxyConstMessages.gameItemFlagsAchievementFactionOptionsValue1,
    ), // Alliance
    FlagItem(4, FoxyConstMessages.gameItemFlagsItemFlagsExtraOptionsValue4),
    FlagItem(8, FoxyConstMessages.gameItemFlagsItemFlagsExtraOptionsValue8),
    FlagItem(16, FoxyConstMessages.gameItemFlagsItemFlagsExtraOptionsValue16),
    FlagItem(32, FoxyConstMessages.gameItemFlagsItemFlagsExtraOptionsValue32),
    FlagItem(64, FoxyConstMessages.gameItemFlagsItemFlagsExtraOptionsValue64),
    FlagItem(128, FoxyConstMessages.gameItemFlagsItemFlagsExtraOptionsValue128),
    FlagItem(256, FoxyConstMessages.gameItemFlagsItemFlagsExtraOptionsValue256),
    FlagItem(512, FoxyConstMessages.gameItemFlagsItemFlagsExtraOptionsValue512),
    FlagItem(
      1024,
      FoxyConstMessages.gameItemFlagsItemFlagsExtraOptionsValue1024,
    ),
    FlagItem(
      2048,
      FoxyConstMessages.gameItemFlagsItemFlagsExtraOptionsValue2048,
    ),
    FlagItem(
      4096,
      FoxyConstMessages.gameItemFlagsItemFlagsExtraOptionsValue4096,
    ),
    FlagItem(
      8192,
      FoxyConstMessages.gameItemFlagsItemFlagsExtraOptionsValue8192,
    ),
    FlagItem(
      16384,
      FoxyConstMessages.gameItemFlagsItemFlagsExtraOptionsValue16384,
    ),
    FlagItem(
      32768,
      FoxyConstMessages.gameItemFlagsItemFlagsExtraOptionsValue32768,
    ),
    FlagItem(
      65536,
      FoxyConstMessages.gameItemFlagsItemFlagsExtraOptionsValue65536,
    ),
    FlagItem(
      131072,
      FoxyConstMessages.gameItemFlagsItemFlagsExtraOptionsValue131072,
    ),
    FlagItem(
      262144,
      FoxyConstMessages.gameItemFlagsItemFlagsExtraOptionsValue262144,
    ),
    FlagItem(
      524288,
      FoxyConstMessages.gameItemFlagsItemFlagsExtraOptionsValue524288,
    ),
    FlagItem(
      1048576,
      FoxyConstMessages.gameItemFlagsItemFlagsExtraOptionsValue1048576,
    ),
    FlagItem(
      2097152,
      FoxyConstMessages.gameItemFlagsItemFlagsExtraOptionsValue2097152,
    ),
    FlagItem(
      4194304,
      FoxyConstMessages.gameItemFlagsItemFlagsExtraOptionsValue4194304,
    ),
    FlagItem(
      8388608,
      FoxyConstMessages.gameItemFlagsItemFlagsExtraOptionsValue8388608,
    ),
    FlagItem(
      16777216,
      FoxyConstMessages.gameItemFlagsItemFlagsExtraOptionsValue16777216,
    ),
    FlagItem(
      33554432,
      FoxyConstMessages.gameItemFlagsItemFlagsExtraOptionsValue33554432,
    ),
    FlagItem(
      67108864,
      FoxyConstMessages.gameItemFlagsItemFlagsExtraOptionsValue67108864,
    ),
    FlagItem(
      134217728,
      FoxyConstMessages.gameItemFlagsItemFlagsExtraOptionsValue134217728,
    ),
    FlagItem(
      268435456,
      FoxyConstMessages.gameItemFlagsItemFlagsExtraOptionsValue268435456,
    ),
    FlagItem(
      536870912,
      FoxyConstMessages.gameItemFlagsItemFlagsExtraOptionsValue536870912,
    ),
    FlagItem(
      1073741824,
      FoxyConstMessages.gameItemFlagsItemFlagsExtraOptionsValue1073741824,
    ),
    FlagItem(
      2147483648,
      FoxyConstMessages.gameItemFlagsItemFlagsExtraOptionsValue2147483648,
    ),
  ];

  /// Item flagsCustom options
  static const itemFlagsCustomOptions = [
    FlagItem(
      1,
      FoxyConstMessages.gameItemFlagsItemFlagsCustomOptionsValue1,
    ), // Duration Real Time
    FlagItem(
      2,
      FoxyConstMessages.gameItemFlagsItemFlagsCustomOptionsValue2,
    ), // Ignore Quest Status
    FlagItem(
      4,
      FoxyConstMessages.gameItemFlagsItemFlagsCustomOptionsValue4,
    ), // ITEM_FLAGS_CU_FOLLOW_LOOT_RULES
  ];

  /// Item Flags options
  static const itemFlagOptions = [
    FlagItem(1, FoxyConstMessages.gameItemFlagsItemFlagOptionsValue1),
    FlagItem(
      2,
      FoxyConstMessages.gameItemFlagsItemFlagOptionsValue2,
    ), // Conjured
    FlagItem(4, FoxyConstMessages.gameItemFlagsItemFlagOptionsValue4),
    FlagItem(8, FoxyConstMessages.gameItemFlagsItemFlagOptionsValue8),
    FlagItem(
      16,
      FoxyConstMessages.gameItemFlagsItemFlagOptionsValue16,
    ), // Deprecated
    FlagItem(
      32,
      FoxyConstMessages.gameItemFlagsItemFlagOptionsValue32,
    ), // Indestructible
    FlagItem(64, FoxyConstMessages.gameItemFlagsItemFlagOptionsValue64),
    FlagItem(128, FoxyConstMessages.gameItemFlagsItemFlagOptionsValue128),
    FlagItem(256, FoxyConstMessages.gameItemFlagsItemFlagOptionsValue256),
    FlagItem(
      512,
      FoxyConstMessages.gameItemFlagsItemFlagOptionsValue512,
    ), // Wrapper
    FlagItem(1024, FoxyConstMessages.gameItemFlagsItemFlagOptionsValue1024),
    FlagItem(2048, FoxyConstMessages.gameItemFlagsItemFlagOptionsValue2048),
    FlagItem(4096, FoxyConstMessages.gameItemFlagsItemFlagOptionsValue4096),
    FlagItem(8192, FoxyConstMessages.gameItemFlagsItemFlagOptionsValue8192),
    FlagItem(16384, FoxyConstMessages.gameItemFlagsItemFlagOptionsValue16384),
    FlagItem(32768, FoxyConstMessages.gameItemFlagsItemFlagOptionsValue32768),
    FlagItem(65536, FoxyConstMessages.gameItemFlagsItemFlagOptionsValue65536),
    FlagItem(131072, FoxyConstMessages.gameItemFlagsItemFlagOptionsValue131072),
    FlagItem(
      262144,
      FoxyConstMessages.gameItemFlagsItemFlagOptionsValue262144,
    ), // Prospectable
    FlagItem(
      524288,
      FoxyConstMessages.gameItemFlagsItemFlagOptionsValue524288,
    ), // Unique Equip
    FlagItem(
      1048576,
      FoxyConstMessages.gameItemFlagsItemFlagOptionsValue1048576,
    ),
    FlagItem(
      2097152,
      FoxyConstMessages.gameItemFlagsItemFlagOptionsValue2097152,
    ), // Arena
    FlagItem(
      4194304,
      FoxyConstMessages.gameItemFlagsItemFlagOptionsValue4194304,
    ),
    FlagItem(
      8388608,
      FoxyConstMessages.gameItemFlagsItemFlagOptionsValue8388608,
    ), // Shapeshift
    FlagItem(
      16777216,
      FoxyConstMessages.gameItemFlagsItemFlagOptionsValue16777216,
    ),
    FlagItem(
      33554432,
      FoxyConstMessages.gameItemFlagsItemFlagOptionsValue33554432,
    ),
    FlagItem(
      67108864,
      FoxyConstMessages.gameItemFlagsItemFlagOptionsValue67108864,
    ), // Not in Arena
    FlagItem(
      134217728,
      FoxyConstMessages.gameItemFlagsItemFlagOptionsValue134217728,
    ), // Account Bound
    FlagItem(
      268435456,
      FoxyConstMessages.gameItemFlagsItemFlagOptionsValue268435456,
    ),
    FlagItem(
      536870912,
      FoxyConstMessages.gameItemFlagsConditionSourceTypeOptionsValue7,
    ), // Millable
    FlagItem(
      1073741824,
      FoxyConstMessages.gameItemFlagsItemFlagOptionsValue1073741824,
    ),
    FlagItem(
      2147483648,
      FoxyConstMessages.gameItemFlagsItemFlagOptionsValue2147483648,
    ),
  ];

  /// BagFamily bag-type-mask options
  static const itemBagFamilyOptions = [
    FlagItem(1, FoxyConstMessages.gameItemFlagsQuiver), // Quiver
    FlagItem(2, FoxyConstMessages.gameItemFlagsAmmoPouch), // Ammo Pouch
    FlagItem(
      4,
      FoxyConstMessages.gameItemFlagsItemBagFamilyOptionsValue4,
    ), // Soul Shard
    FlagItem(
      8,
      FoxyConstMessages.gameItemFlagsItemBagFamilyOptionsValue8,
    ), // Leatherworking
    FlagItem(
      16,
      FoxyConstMessages.gameItemFlagsItemBagFamilyOptionsValue16,
    ), // Inscription
    FlagItem(
      32,
      FoxyConstMessages.gameItemFlagsItemBagFamilyOptionsValue32,
    ), // Herb
    FlagItem(
      64,
      FoxyConstMessages.gameItemFlagsItemBagFamilyOptionsValue64,
    ), // Enchanting
    FlagItem(
      128,
      FoxyConstMessages.gameItemFlagsItemBagFamilyOptionsValue128,
    ), // Engineering
    FlagItem(
      256,
      FoxyConstMessages.gameItemFlagsItemBagFamilyOptionsValue256,
    ), // Key
    FlagItem(
      512,
      FoxyConstMessages.gameItemFlagsItemBagFamilyOptionsValue512,
    ), // Jewelcrafting
    FlagItem(
      1024,
      FoxyConstMessages.gameItemFlagsItemBagFamilyOptionsValue1024,
    ), // Mining
    FlagItem(
      2048,
      FoxyConstMessages.gameItemFlagsItemBagFamilyOptionsValue2048,
    ), // Soulbound
    FlagItem(
      4096,
      FoxyConstMessages.gameItemFlagsItemBagFamilyOptionsValue4096,
    ), // Pet
    FlagItem(
      8192,
      FoxyConstMessages.gameItemFlagsItemBagFamilyOptionsValue8192,
    ), // Money
    FlagItem(
      16384,
      FoxyConstMessages.gameItemFlagsItemBondingOptionsValue4,
    ), // Quest
  ];

  /// AllowableRace race-mask options (`1 << (race - 1)` from SharedDefines.h)
  static const allowableRaceOptions = [
    FlagItem(
      1,
      FoxyConstMessages.gameItemFlagsConditionRaceFlagsValue1,
    ), // RACE_HUMAN = 1
    FlagItem(
      2,
      FoxyConstMessages.gameItemFlagsConditionRaceFlagsValue2,
    ), // RACE_ORC = 2
    FlagItem(
      4,
      FoxyConstMessages.gameItemFlagsConditionRaceFlagsValue4,
    ), // RACE_DWARF = 3
    FlagItem(
      8,
      FoxyConstMessages.gameItemFlagsConditionRaceFlagsValue8,
    ), // RACE_NIGHTELF = 4
    FlagItem(
      16,
      FoxyConstMessages.gameItemFlagsConditionRaceFlagsValue16,
    ), // RACE_UNDEAD_PLAYER = 5
    FlagItem(
      32,
      FoxyConstMessages.gameItemFlagsConditionRaceFlagsValue32,
    ), // RACE_TAUREN = 6
    FlagItem(
      64,
      FoxyConstMessages.gameItemFlagsConditionRaceFlagsValue64,
    ), // RACE_GNOME = 7
    FlagItem(
      128,
      FoxyConstMessages.gameItemFlagsConditionRaceFlagsValue128,
    ), // RACE_TROLL = 8
    FlagItem(
      512,
      FoxyConstMessages.gameItemFlagsConditionRaceFlagsValue512,
    ), // RACE_BLOODELF = 10
    FlagItem(
      1024,
      FoxyConstMessages.gameItemFlagsConditionRaceFlagsValue1024,
    ), // RACE_DRAENEI = 11
  ];

  /// AllowableClass class-mask options
  static const allowableClassOptions = [
    FlagItem(
      1,
      FoxyConstMessages.gameItemFlagsConditionClassFlagsValue1,
    ), // Warrior
    FlagItem(
      2,
      FoxyConstMessages.gameItemFlagsConditionClassFlagsValue2,
    ), // Paladin
    FlagItem(
      4,
      FoxyConstMessages.gameItemFlagsConditionClassFlagsValue4,
    ), // Hunter
    FlagItem(
      8,
      FoxyConstMessages.gameItemFlagsConditionClassFlagsValue8,
    ), // Rogue
    FlagItem(
      16,
      FoxyConstMessages.gameItemFlagsConditionClassFlagsValue16,
    ), // Priest
    FlagItem(
      32,
      FoxyConstMessages.gameItemFlagsConditionClassFlagsValue32,
    ), // Death Knight
    FlagItem(
      64,
      FoxyConstMessages.gameItemFlagsConditionClassFlagsValue64,
    ), // Shaman
    FlagItem(
      128,
      FoxyConstMessages.gameItemFlagsConditionClassFlagsValue128,
    ), // Mage
    FlagItem(
      256,
      FoxyConstMessages.gameItemFlagsConditionClassFlagsValue256,
    ), // Warlock
    FlagItem(
      1024,
      FoxyConstMessages.gameItemFlagsConditionClassFlagsValue1024,
    ), // Druid
  ];
}
