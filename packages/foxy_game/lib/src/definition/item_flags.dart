// Item Template flag constant definitions
// Source: AzerothCore SharedDefines.h, ItemDefines.h

import 'package:foxy_game/src/definition/flag_item.dart';
import 'package:foxy_i18n/message.dart';

abstract final class ItemFlags {
  /// SocketColor is a bitmask; the server allows any combination of the four
  /// colors.
  static const itemSocketColorFlagOptions = [
    FlagItem(1, FoxyMsg.gameItemFlagsGemPropertyColorOptionsValue1),
    FlagItem(2, FoxyMsg.gameItemFlagsGemPropertyColorOptionsValue2),
    FlagItem(4, FoxyMsg.gameItemFlagsGemPropertyColorOptionsValue4),
    FlagItem(8, FoxyMsg.gameItemFlagsGemPropertyColorOptionsValue8),
  ];

  /// ScalingStatValue scaling-stat-mask options
  static const itemScalingStatValueOptions = [
    FlagItem(
      0x00000001,
      FoxyMsg.gameItemFlagsItemScalingStatValueOptionsValue1,
    ),
    FlagItem(
      0x00000002,
      FoxyMsg.gameItemFlagsItemScalingStatValueOptionsValue2,
    ),
    FlagItem(
      0x00000004,
      FoxyMsg.gameItemFlagsItemScalingStatValueOptionsValue4,
    ),
    FlagItem(
      0x00000008,
      FoxyMsg.gameItemFlagsItemScalingStatValueOptionsValue8,
    ),
    FlagItem(
      0x00000010,
      FoxyMsg.gameItemFlagsItemScalingStatValueOptionsValue16,
    ),
    FlagItem(
      0x00000020,
      FoxyMsg.gameItemFlagsItemScalingStatValueOptionsValue32,
    ),
    FlagItem(
      0x00000040,
      FoxyMsg.gameItemFlagsItemScalingStatValueOptionsValue64,
    ),
    FlagItem(
      0x00000080,
      FoxyMsg.gameItemFlagsItemScalingStatValueOptionsValue128,
    ),
    FlagItem(
      0x00000100,
      FoxyMsg.gameItemFlagsItemScalingStatValueOptionsValue256,
    ),
    FlagItem(
      0x00000200,
      FoxyMsg.gameItemFlagsItemScalingStatValueOptionsValue512,
    ),
    FlagItem(
      0x00000400,
      FoxyMsg.gameItemFlagsItemScalingStatValueOptionsValue1024,
    ),
    FlagItem(
      0x00000800,
      FoxyMsg.gameItemFlagsItemScalingStatValueOptionsValue2048,
    ),
    FlagItem(
      0x00001000,
      FoxyMsg.gameItemFlagsItemScalingStatValueOptionsValue4096,
    ),
    FlagItem(
      0x00002000,
      FoxyMsg.gameItemFlagsItemScalingStatValueOptionsValue8192,
    ),
    FlagItem(
      0x00004000,
      FoxyMsg.gameItemFlagsItemScalingStatValueOptionsValue16384,
    ),
    FlagItem(0x00008000, FoxyMsg.gameItemFlagsItemStatTypeOptionsValue45),
    FlagItem(
      0x00040000,
      FoxyMsg.gameItemFlagsItemScalingStatValueOptionsValue262144,
    ),
    FlagItem(
      0x00080000,
      FoxyMsg.gameItemFlagsItemScalingStatValueOptionsValue524288,
    ),
    FlagItem(
      0x00100000,
      FoxyMsg.gameItemFlagsItemScalingStatValueOptionsValue1048576,
    ),
    FlagItem(
      0x00200000,
      FoxyMsg.gameItemFlagsItemScalingStatValueOptionsValue2097152,
    ),
    FlagItem(
      0x00400000,
      FoxyMsg.gameItemFlagsItemScalingStatValueOptionsValue4194304,
    ),
    FlagItem(
      0x00800000,
      FoxyMsg.gameItemFlagsItemScalingStatValueOptionsValue8388608,
    ),
  ];

  /// Item FlagsExtra options
  static const itemFlagsExtraOptions = [
    FlagItem(1, FoxyMsg.gameItemFlagsAchievementFactionOptionsValue0), // Horde
    FlagItem(
      2,
      FoxyMsg.gameItemFlagsAchievementFactionOptionsValue1,
    ), // Alliance
    FlagItem(4, FoxyMsg.gameItemFlagsItemFlagsExtraOptionsValue4),
    FlagItem(8, FoxyMsg.gameItemFlagsItemFlagsExtraOptionsValue8),
    FlagItem(16, FoxyMsg.gameItemFlagsItemFlagsExtraOptionsValue16),
    FlagItem(32, FoxyMsg.gameItemFlagsItemFlagsExtraOptionsValue32),
    FlagItem(64, FoxyMsg.gameItemFlagsItemFlagsExtraOptionsValue64),
    FlagItem(128, FoxyMsg.gameItemFlagsItemFlagsExtraOptionsValue128),
    FlagItem(256, FoxyMsg.gameItemFlagsItemFlagsExtraOptionsValue256),
    FlagItem(512, FoxyMsg.gameItemFlagsItemFlagsExtraOptionsValue512),
    FlagItem(1024, FoxyMsg.gameItemFlagsItemFlagsExtraOptionsValue1024),
    FlagItem(2048, FoxyMsg.gameItemFlagsItemFlagsExtraOptionsValue2048),
    FlagItem(4096, FoxyMsg.gameItemFlagsItemFlagsExtraOptionsValue4096),
    FlagItem(8192, FoxyMsg.gameItemFlagsItemFlagsExtraOptionsValue8192),
    FlagItem(16384, FoxyMsg.gameItemFlagsItemFlagsExtraOptionsValue16384),
    FlagItem(32768, FoxyMsg.gameItemFlagsItemFlagsExtraOptionsValue32768),
    FlagItem(65536, FoxyMsg.gameItemFlagsItemFlagsExtraOptionsValue65536),
    FlagItem(131072, FoxyMsg.gameItemFlagsItemFlagsExtraOptionsValue131072),
    FlagItem(262144, FoxyMsg.gameItemFlagsItemFlagsExtraOptionsValue262144),
    FlagItem(524288, FoxyMsg.gameItemFlagsItemFlagsExtraOptionsValue524288),
    FlagItem(1048576, FoxyMsg.gameItemFlagsItemFlagsExtraOptionsValue1048576),
    FlagItem(2097152, FoxyMsg.gameItemFlagsItemFlagsExtraOptionsValue2097152),
    FlagItem(4194304, FoxyMsg.gameItemFlagsItemFlagsExtraOptionsValue4194304),
    FlagItem(8388608, FoxyMsg.gameItemFlagsItemFlagsExtraOptionsValue8388608),
    FlagItem(16777216, FoxyMsg.gameItemFlagsItemFlagsExtraOptionsValue16777216),
    FlagItem(33554432, FoxyMsg.gameItemFlagsItemFlagsExtraOptionsValue33554432),
    FlagItem(67108864, FoxyMsg.gameItemFlagsItemFlagsExtraOptionsValue67108864),
    FlagItem(
      134217728,
      FoxyMsg.gameItemFlagsItemFlagsExtraOptionsValue134217728,
    ),
    FlagItem(
      268435456,
      FoxyMsg.gameItemFlagsItemFlagsExtraOptionsValue268435456,
    ),
    FlagItem(
      536870912,
      FoxyMsg.gameItemFlagsItemFlagsExtraOptionsValue536870912,
    ),
    FlagItem(
      1073741824,
      FoxyMsg.gameItemFlagsItemFlagsExtraOptionsValue1073741824,
    ),
    FlagItem(
      2147483648,
      FoxyMsg.gameItemFlagsItemFlagsExtraOptionsValue2147483648,
    ),
  ];

  /// Item flagsCustom options
  static const itemFlagsCustomOptions = [
    FlagItem(
      1,
      FoxyMsg.gameItemFlagsItemFlagsCustomOptionsValue1,
    ), // Duration Real Time
    FlagItem(
      2,
      FoxyMsg.gameItemFlagsItemFlagsCustomOptionsValue2,
    ), // Ignore Quest Status
    FlagItem(
      4,
      FoxyMsg.gameItemFlagsItemFlagsCustomOptionsValue4,
    ), // ITEM_FLAGS_CU_FOLLOW_LOOT_RULES
  ];

  /// Item Flags options
  static const itemFlagOptions = [
    FlagItem(1, FoxyMsg.gameItemFlagsItemFlagOptionsValue1),
    FlagItem(2, FoxyMsg.gameItemFlagsItemFlagOptionsValue2), // Conjured
    FlagItem(4, FoxyMsg.gameItemFlagsItemFlagOptionsValue4),
    FlagItem(8, FoxyMsg.gameItemFlagsItemFlagOptionsValue8),
    FlagItem(16, FoxyMsg.gameItemFlagsItemFlagOptionsValue16), // Deprecated
    FlagItem(32, FoxyMsg.gameItemFlagsItemFlagOptionsValue32), // Indestructible
    FlagItem(64, FoxyMsg.gameItemFlagsItemFlagOptionsValue64),
    FlagItem(128, FoxyMsg.gameItemFlagsItemFlagOptionsValue128),
    FlagItem(256, FoxyMsg.gameItemFlagsItemFlagOptionsValue256),
    FlagItem(512, FoxyMsg.gameItemFlagsItemFlagOptionsValue512), // Wrapper
    FlagItem(1024, FoxyMsg.gameItemFlagsItemFlagOptionsValue1024),
    FlagItem(2048, FoxyMsg.gameItemFlagsItemFlagOptionsValue2048),
    FlagItem(4096, FoxyMsg.gameItemFlagsItemFlagOptionsValue4096),
    FlagItem(8192, FoxyMsg.gameItemFlagsItemFlagOptionsValue8192),
    FlagItem(16384, FoxyMsg.gameItemFlagsItemFlagOptionsValue16384),
    FlagItem(32768, FoxyMsg.gameItemFlagsItemFlagOptionsValue32768),
    FlagItem(65536, FoxyMsg.gameItemFlagsItemFlagOptionsValue65536),
    FlagItem(131072, FoxyMsg.gameItemFlagsItemFlagOptionsValue131072),
    FlagItem(
      262144,
      FoxyMsg.gameItemFlagsItemFlagOptionsValue262144,
    ), // Prospectable
    FlagItem(
      524288,
      FoxyMsg.gameItemFlagsItemFlagOptionsValue524288,
    ), // Unique Equip
    FlagItem(1048576, FoxyMsg.gameItemFlagsItemFlagOptionsValue1048576),
    FlagItem(
      2097152,
      FoxyMsg.gameItemFlagsItemFlagOptionsValue2097152,
    ), // Arena
    FlagItem(4194304, FoxyMsg.gameItemFlagsItemFlagOptionsValue4194304),
    FlagItem(
      8388608,
      FoxyMsg.gameItemFlagsItemFlagOptionsValue8388608,
    ), // Shapeshift
    FlagItem(16777216, FoxyMsg.gameItemFlagsItemFlagOptionsValue16777216),
    FlagItem(33554432, FoxyMsg.gameItemFlagsItemFlagOptionsValue33554432),
    FlagItem(
      67108864,
      FoxyMsg.gameItemFlagsItemFlagOptionsValue67108864,
    ), // Not in Arena
    FlagItem(
      134217728,
      FoxyMsg.gameItemFlagsItemFlagOptionsValue134217728,
    ), // Account Bound
    FlagItem(268435456, FoxyMsg.gameItemFlagsItemFlagOptionsValue268435456),
    FlagItem(
      536870912,
      FoxyMsg.gameItemFlagsConditionSourceTypeOptionsValue7,
    ), // Millable
    FlagItem(1073741824, FoxyMsg.gameItemFlagsItemFlagOptionsValue1073741824),
    FlagItem(2147483648, FoxyMsg.gameItemFlagsItemFlagOptionsValue2147483648),
  ];

  /// BagFamily bag-type-mask options
  static const itemBagFamilyOptions = [
    FlagItem(1, FoxyMsg.gameItemFlagsQuiver), // Quiver
    FlagItem(2, FoxyMsg.gameItemFlagsAmmoPouch), // Ammo Pouch
    FlagItem(4, FoxyMsg.gameItemFlagsItemBagFamilyOptionsValue4), // Soul Shard
    FlagItem(
      8,
      FoxyMsg.gameItemFlagsItemBagFamilyOptionsValue8,
    ), // Leatherworking
    FlagItem(
      16,
      FoxyMsg.gameItemFlagsItemBagFamilyOptionsValue16,
    ), // Inscription
    FlagItem(32, FoxyMsg.gameItemFlagsItemBagFamilyOptionsValue32), // Herb
    FlagItem(
      64,
      FoxyMsg.gameItemFlagsItemBagFamilyOptionsValue64,
    ), // Enchanting
    FlagItem(
      128,
      FoxyMsg.gameItemFlagsItemBagFamilyOptionsValue128,
    ), // Engineering
    FlagItem(256, FoxyMsg.gameItemFlagsItemBagFamilyOptionsValue256), // Key
    FlagItem(
      512,
      FoxyMsg.gameItemFlagsItemBagFamilyOptionsValue512,
    ), // Jewelcrafting
    FlagItem(
      1024,
      FoxyMsg.gameItemFlagsItemBagFamilyOptionsValue1024,
    ), // Mining
    FlagItem(
      2048,
      FoxyMsg.gameItemFlagsItemBagFamilyOptionsValue2048,
    ), // Soulbound
    FlagItem(4096, FoxyMsg.gameItemFlagsItemBagFamilyOptionsValue4096), // Pet
    FlagItem(8192, FoxyMsg.gameItemFlagsItemBagFamilyOptionsValue8192), // Money
    FlagItem(16384, FoxyMsg.gameItemFlagsItemBondingOptionsValue4), // Quest
  ];

  /// AllowableRace race-mask options (`1 << (race - 1)` from SharedDefines.h)
  static const allowableRaceOptions = [
    FlagItem(
      1,
      FoxyMsg.gameItemFlagsConditionRaceFlagsValue1,
    ), // RACE_HUMAN = 1
    FlagItem(2, FoxyMsg.gameItemFlagsConditionRaceFlagsValue2), // RACE_ORC = 2
    FlagItem(
      4,
      FoxyMsg.gameItemFlagsConditionRaceFlagsValue4,
    ), // RACE_DWARF = 3
    FlagItem(
      8,
      FoxyMsg.gameItemFlagsConditionRaceFlagsValue8,
    ), // RACE_NIGHTELF = 4
    FlagItem(
      16,
      FoxyMsg.gameItemFlagsConditionRaceFlagsValue16,
    ), // RACE_UNDEAD_PLAYER = 5
    FlagItem(
      32,
      FoxyMsg.gameItemFlagsConditionRaceFlagsValue32,
    ), // RACE_TAUREN = 6
    FlagItem(
      64,
      FoxyMsg.gameItemFlagsConditionRaceFlagsValue64,
    ), // RACE_GNOME = 7
    FlagItem(
      128,
      FoxyMsg.gameItemFlagsConditionRaceFlagsValue128,
    ), // RACE_TROLL = 8
    FlagItem(
      512,
      FoxyMsg.gameItemFlagsConditionRaceFlagsValue512,
    ), // RACE_BLOODELF = 10
    FlagItem(
      1024,
      FoxyMsg.gameItemFlagsConditionRaceFlagsValue1024,
    ), // RACE_DRAENEI = 11
  ];

  /// AllowableClass class-mask options
  static const allowableClassOptions = [
    FlagItem(1, FoxyMsg.gameItemFlagsConditionClassFlagsValue1), // Warrior
    FlagItem(2, FoxyMsg.gameItemFlagsConditionClassFlagsValue2), // Paladin
    FlagItem(4, FoxyMsg.gameItemFlagsConditionClassFlagsValue4), // Hunter
    FlagItem(8, FoxyMsg.gameItemFlagsConditionClassFlagsValue8), // Rogue
    FlagItem(16, FoxyMsg.gameItemFlagsConditionClassFlagsValue16), // Priest
    FlagItem(
      32,
      FoxyMsg.gameItemFlagsConditionClassFlagsValue32,
    ), // Death Knight
    FlagItem(64, FoxyMsg.gameItemFlagsConditionClassFlagsValue64), // Shaman
    FlagItem(128, FoxyMsg.gameItemFlagsConditionClassFlagsValue128), // Mage
    FlagItem(256, FoxyMsg.gameItemFlagsConditionClassFlagsValue256), // Warlock
    FlagItem(1024, FoxyMsg.gameItemFlagsConditionClassFlagsValue1024), // Druid
  ];
}
