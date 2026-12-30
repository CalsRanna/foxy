// Item Template flag constant definitions
// Source: AzerothCore SharedDefines.h, ItemDefines.h

import 'package:foxy_game/src/definition/flag_item.dart';
import 'package:foxy_i18n/message.dart';

abstract final class ItemFlags {
  /// SocketColor is a bitmask; the server allows any combination of the four
  /// colors.
  static const itemSocketColorFlagOptions = [
    FlagItem(1, FoxyGameItemMessages.flagsGemPropertyColorOptionsValue1),
    FlagItem(2, FoxyGameItemMessages.flagsGemPropertyColorOptionsValue2),
    FlagItem(4, FoxyGameItemMessages.flagsGemPropertyColorOptionsValue4),
    FlagItem(8, FoxyGameItemMessages.flagsGemPropertyColorOptionsValue8),
  ];

  /// ScalingStatValue scaling-stat-mask options
  static const itemScalingStatValueOptions = [
    FlagItem(
      0x00000001,
      FoxyGameItemMessages.flagsItemScalingStatValueOptionsValue1,
    ),
    FlagItem(
      0x00000002,
      FoxyGameItemMessages.flagsItemScalingStatValueOptionsValue2,
    ),
    FlagItem(
      0x00000004,
      FoxyGameItemMessages.flagsItemScalingStatValueOptionsValue4,
    ),
    FlagItem(
      0x00000008,
      FoxyGameItemMessages.flagsItemScalingStatValueOptionsValue8,
    ),
    FlagItem(
      0x00000010,
      FoxyGameItemMessages.flagsItemScalingStatValueOptionsValue16,
    ),
    FlagItem(
      0x00000020,
      FoxyGameItemMessages.flagsItemScalingStatValueOptionsValue32,
    ),
    FlagItem(
      0x00000040,
      FoxyGameItemMessages.flagsItemScalingStatValueOptionsValue64,
    ),
    FlagItem(
      0x00000080,
      FoxyGameItemMessages.flagsItemScalingStatValueOptionsValue128,
    ),
    FlagItem(
      0x00000100,
      FoxyGameItemMessages.flagsItemScalingStatValueOptionsValue256,
    ),
    FlagItem(
      0x00000200,
      FoxyGameItemMessages.flagsItemScalingStatValueOptionsValue512,
    ),
    FlagItem(
      0x00000400,
      FoxyGameItemMessages.flagsItemScalingStatValueOptionsValue1024,
    ),
    FlagItem(
      0x00000800,
      FoxyGameItemMessages.flagsItemScalingStatValueOptionsValue2048,
    ),
    FlagItem(
      0x00001000,
      FoxyGameItemMessages.flagsItemScalingStatValueOptionsValue4096,
    ),
    FlagItem(
      0x00002000,
      FoxyGameItemMessages.flagsItemScalingStatValueOptionsValue8192,
    ),
    FlagItem(
      0x00004000,
      FoxyGameItemMessages.flagsItemScalingStatValueOptionsValue16384,
    ),
    FlagItem(0x00008000, FoxyGameItemMessages.flagsItemStatTypeOptionsValue45),
    FlagItem(
      0x00040000,
      FoxyGameItemMessages.flagsItemScalingStatValueOptionsValue262144,
    ),
    FlagItem(
      0x00080000,
      FoxyGameItemMessages.flagsItemScalingStatValueOptionsValue524288,
    ),
    FlagItem(
      0x00100000,
      FoxyGameItemMessages.flagsItemScalingStatValueOptionsValue1048576,
    ),
    FlagItem(
      0x00200000,
      FoxyGameItemMessages.flagsItemScalingStatValueOptionsValue2097152,
    ),
    FlagItem(
      0x00400000,
      FoxyGameItemMessages.flagsItemScalingStatValueOptionsValue4194304,
    ),
    FlagItem(
      0x00800000,
      FoxyGameItemMessages.flagsItemScalingStatValueOptionsValue8388608,
    ),
  ];

  /// Item FlagsExtra options
  static const itemFlagsExtraOptions = [
    FlagItem(
      1,
      FoxyGameItemMessages.flagsAchievementFactionOptionsValue0,
    ), // Horde
    FlagItem(
      2,
      FoxyGameItemMessages.flagsAchievementFactionOptionsValue1,
    ), // Alliance
    FlagItem(4, FoxyGameItemMessages.flagsItemFlagsExtraOptionsValue4),
    FlagItem(8, FoxyGameItemMessages.flagsItemFlagsExtraOptionsValue8),
    FlagItem(16, FoxyGameItemMessages.flagsItemFlagsExtraOptionsValue16),
    FlagItem(32, FoxyGameItemMessages.flagsItemFlagsExtraOptionsValue32),
    FlagItem(64, FoxyGameItemMessages.flagsItemFlagsExtraOptionsValue64),
    FlagItem(128, FoxyGameItemMessages.flagsItemFlagsExtraOptionsValue128),
    FlagItem(256, FoxyGameItemMessages.flagsItemFlagsExtraOptionsValue256),
    FlagItem(512, FoxyGameItemMessages.flagsItemFlagsExtraOptionsValue512),
    FlagItem(1024, FoxyGameItemMessages.flagsItemFlagsExtraOptionsValue1024),
    FlagItem(2048, FoxyGameItemMessages.flagsItemFlagsExtraOptionsValue2048),
    FlagItem(4096, FoxyGameItemMessages.flagsItemFlagsExtraOptionsValue4096),
    FlagItem(8192, FoxyGameItemMessages.flagsItemFlagsExtraOptionsValue8192),
    FlagItem(16384, FoxyGameItemMessages.flagsItemFlagsExtraOptionsValue16384),
    FlagItem(32768, FoxyGameItemMessages.flagsItemFlagsExtraOptionsValue32768),
    FlagItem(65536, FoxyGameItemMessages.flagsItemFlagsExtraOptionsValue65536),
    FlagItem(
      131072,
      FoxyGameItemMessages.flagsItemFlagsExtraOptionsValue131072,
    ),
    FlagItem(
      262144,
      FoxyGameItemMessages.flagsItemFlagsExtraOptionsValue262144,
    ),
    FlagItem(
      524288,
      FoxyGameItemMessages.flagsItemFlagsExtraOptionsValue524288,
    ),
    FlagItem(
      1048576,
      FoxyGameItemMessages.flagsItemFlagsExtraOptionsValue1048576,
    ),
    FlagItem(
      2097152,
      FoxyGameItemMessages.flagsItemFlagsExtraOptionsValue2097152,
    ),
    FlagItem(
      4194304,
      FoxyGameItemMessages.flagsItemFlagsExtraOptionsValue4194304,
    ),
    FlagItem(
      8388608,
      FoxyGameItemMessages.flagsItemFlagsExtraOptionsValue8388608,
    ),
    FlagItem(
      16777216,
      FoxyGameItemMessages.flagsItemFlagsExtraOptionsValue16777216,
    ),
    FlagItem(
      33554432,
      FoxyGameItemMessages.flagsItemFlagsExtraOptionsValue33554432,
    ),
    FlagItem(
      67108864,
      FoxyGameItemMessages.flagsItemFlagsExtraOptionsValue67108864,
    ),
    FlagItem(
      134217728,
      FoxyGameItemMessages.flagsItemFlagsExtraOptionsValue134217728,
    ),
    FlagItem(
      268435456,
      FoxyGameItemMessages.flagsItemFlagsExtraOptionsValue268435456,
    ),
    FlagItem(
      536870912,
      FoxyGameItemMessages.flagsItemFlagsExtraOptionsValue536870912,
    ),
    FlagItem(
      1073741824,
      FoxyGameItemMessages.flagsItemFlagsExtraOptionsValue1073741824,
    ),
    FlagItem(
      2147483648,
      FoxyGameItemMessages.flagsItemFlagsExtraOptionsValue2147483648,
    ),
  ];

  /// Item flagsCustom options
  static const itemFlagsCustomOptions = [
    FlagItem(
      1,
      FoxyGameItemMessages.flagsItemFlagsCustomOptionsValue1,
    ), // Duration Real Time
    FlagItem(
      2,
      FoxyGameItemMessages.flagsItemFlagsCustomOptionsValue2,
    ), // Ignore Quest Status
    FlagItem(
      4,
      FoxyGameItemMessages.flagsItemFlagsCustomOptionsValue4,
    ), // ITEM_FLAGS_CU_FOLLOW_LOOT_RULES
  ];

  /// Item Flags options
  static const itemFlagOptions = [
    FlagItem(1, FoxyGameItemMessages.flagsItemFlagOptionsValue1),
    FlagItem(2, FoxyGameItemMessages.flagsItemFlagOptionsValue2), // Conjured
    FlagItem(4, FoxyGameItemMessages.flagsItemFlagOptionsValue4),
    FlagItem(8, FoxyGameItemMessages.flagsItemFlagOptionsValue8),
    FlagItem(
      16,
      FoxyGameItemMessages.flagsItemFlagOptionsValue16,
    ), // Deprecated
    FlagItem(
      32,
      FoxyGameItemMessages.flagsItemFlagOptionsValue32,
    ), // Indestructible
    FlagItem(64, FoxyGameItemMessages.flagsItemFlagOptionsValue64),
    FlagItem(128, FoxyGameItemMessages.flagsItemFlagOptionsValue128),
    FlagItem(256, FoxyGameItemMessages.flagsItemFlagOptionsValue256),
    FlagItem(512, FoxyGameItemMessages.flagsItemFlagOptionsValue512), // Wrapper
    FlagItem(1024, FoxyGameItemMessages.flagsItemFlagOptionsValue1024),
    FlagItem(2048, FoxyGameItemMessages.flagsItemFlagOptionsValue2048),
    FlagItem(4096, FoxyGameItemMessages.flagsItemFlagOptionsValue4096),
    FlagItem(8192, FoxyGameItemMessages.flagsItemFlagOptionsValue8192),
    FlagItem(16384, FoxyGameItemMessages.flagsItemFlagOptionsValue16384),
    FlagItem(32768, FoxyGameItemMessages.flagsItemFlagOptionsValue32768),
    FlagItem(65536, FoxyGameItemMessages.flagsItemFlagOptionsValue65536),
    FlagItem(131072, FoxyGameItemMessages.flagsItemFlagOptionsValue131072),
    FlagItem(
      262144,
      FoxyGameItemMessages.flagsItemFlagOptionsValue262144,
    ), // Prospectable
    FlagItem(
      524288,
      FoxyGameItemMessages.flagsItemFlagOptionsValue524288,
    ), // Unique Equip
    FlagItem(1048576, FoxyGameItemMessages.flagsItemFlagOptionsValue1048576),
    FlagItem(
      2097152,
      FoxyGameItemMessages.flagsItemFlagOptionsValue2097152,
    ), // Arena
    FlagItem(4194304, FoxyGameItemMessages.flagsItemFlagOptionsValue4194304),
    FlagItem(
      8388608,
      FoxyGameItemMessages.flagsItemFlagOptionsValue8388608,
    ), // Shapeshift
    FlagItem(16777216, FoxyGameItemMessages.flagsItemFlagOptionsValue16777216),
    FlagItem(33554432, FoxyGameItemMessages.flagsItemFlagOptionsValue33554432),
    FlagItem(
      67108864,
      FoxyGameItemMessages.flagsItemFlagOptionsValue67108864,
    ), // Not in Arena
    FlagItem(
      134217728,
      FoxyGameItemMessages.flagsItemFlagOptionsValue134217728,
    ), // Account Bound
    FlagItem(
      268435456,
      FoxyGameItemMessages.flagsItemFlagOptionsValue268435456,
    ),
    FlagItem(
      536870912,
      FoxyGameItemMessages.flagsConditionSourceTypeOptionsValue7,
    ), // Millable
    FlagItem(
      1073741824,
      FoxyGameItemMessages.flagsItemFlagOptionsValue1073741824,
    ),
    FlagItem(
      2147483648,
      FoxyGameItemMessages.flagsItemFlagOptionsValue2147483648,
    ),
  ];

  /// BagFamily bag-type-mask options
  static const itemBagFamilyOptions = [
    FlagItem(1, FoxyGameItemMessages.flagsQuiver), // Quiver
    FlagItem(2, FoxyGameItemMessages.flagsAmmoPouch), // Ammo Pouch
    FlagItem(
      4,
      FoxyGameItemMessages.flagsItemBagFamilyOptionsValue4,
    ), // Soul Shard
    FlagItem(
      8,
      FoxyGameItemMessages.flagsItemBagFamilyOptionsValue8,
    ), // Leatherworking
    FlagItem(
      16,
      FoxyGameItemMessages.flagsItemBagFamilyOptionsValue16,
    ), // Inscription
    FlagItem(32, FoxyGameItemMessages.flagsItemBagFamilyOptionsValue32), // Herb
    FlagItem(
      64,
      FoxyGameItemMessages.flagsItemBagFamilyOptionsValue64,
    ), // Enchanting
    FlagItem(
      128,
      FoxyGameItemMessages.flagsItemBagFamilyOptionsValue128,
    ), // Engineering
    FlagItem(
      256,
      FoxyGameItemMessages.flagsItemBagFamilyOptionsValue256,
    ), // Key
    FlagItem(
      512,
      FoxyGameItemMessages.flagsItemBagFamilyOptionsValue512,
    ), // Jewelcrafting
    FlagItem(
      1024,
      FoxyGameItemMessages.flagsItemBagFamilyOptionsValue1024,
    ), // Mining
    FlagItem(
      2048,
      FoxyGameItemMessages.flagsItemBagFamilyOptionsValue2048,
    ), // Soulbound
    FlagItem(
      4096,
      FoxyGameItemMessages.flagsItemBagFamilyOptionsValue4096,
    ), // Pet
    FlagItem(
      8192,
      FoxyGameItemMessages.flagsItemBagFamilyOptionsValue8192,
    ), // Money
    FlagItem(
      16384,
      FoxyGameItemMessages.flagsItemBondingOptionsValue4,
    ), // Quest
  ];

  /// AllowableRace race-mask options (`1 << (race - 1)` from SharedDefines.h)
  static const allowableRaceOptions = [
    FlagItem(
      1,
      FoxyGameItemMessages.flagsConditionRaceFlagsValue1,
    ), // RACE_HUMAN = 1
    FlagItem(
      2,
      FoxyGameItemMessages.flagsConditionRaceFlagsValue2,
    ), // RACE_ORC = 2
    FlagItem(
      4,
      FoxyGameItemMessages.flagsConditionRaceFlagsValue4,
    ), // RACE_DWARF = 3
    FlagItem(
      8,
      FoxyGameItemMessages.flagsConditionRaceFlagsValue8,
    ), // RACE_NIGHTELF = 4
    FlagItem(
      16,
      FoxyGameItemMessages.flagsConditionRaceFlagsValue16,
    ), // RACE_UNDEAD_PLAYER = 5
    FlagItem(
      32,
      FoxyGameItemMessages.flagsConditionRaceFlagsValue32,
    ), // RACE_TAUREN = 6
    FlagItem(
      64,
      FoxyGameItemMessages.flagsConditionRaceFlagsValue64,
    ), // RACE_GNOME = 7
    FlagItem(
      128,
      FoxyGameItemMessages.flagsConditionRaceFlagsValue128,
    ), // RACE_TROLL = 8
    FlagItem(
      512,
      FoxyGameItemMessages.flagsConditionRaceFlagsValue512,
    ), // RACE_BLOODELF = 10
    FlagItem(
      1024,
      FoxyGameItemMessages.flagsConditionRaceFlagsValue1024,
    ), // RACE_DRAENEI = 11
  ];

  /// AllowableClass class-mask options
  static const allowableClassOptions = [
    FlagItem(1, FoxyGameItemMessages.flagsConditionClassFlagsValue1), // Warrior
    FlagItem(2, FoxyGameItemMessages.flagsConditionClassFlagsValue2), // Paladin
    FlagItem(4, FoxyGameItemMessages.flagsConditionClassFlagsValue4), // Hunter
    FlagItem(8, FoxyGameItemMessages.flagsConditionClassFlagsValue8), // Rogue
    FlagItem(
      16,
      FoxyGameItemMessages.flagsConditionClassFlagsValue16,
    ), // Priest
    FlagItem(
      32,
      FoxyGameItemMessages.flagsConditionClassFlagsValue32,
    ), // Death Knight
    FlagItem(
      64,
      FoxyGameItemMessages.flagsConditionClassFlagsValue64,
    ), // Shaman
    FlagItem(
      128,
      FoxyGameItemMessages.flagsConditionClassFlagsValue128,
    ), // Mage
    FlagItem(
      256,
      FoxyGameItemMessages.flagsConditionClassFlagsValue256,
    ), // Warlock
    FlagItem(
      1024,
      FoxyGameItemMessages.flagsConditionClassFlagsValue1024,
    ), // Druid
  ];
}
