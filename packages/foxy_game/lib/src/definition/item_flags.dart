// Item Template flag constant definitions
// Source: AzerothCore SharedDefines.h, ItemDefines.h

import 'package:foxy_game/game_defaults.dart';
import 'package:foxy_game/src/definition/flag_item.dart';

abstract final class ItemFlags {
  /// SocketColor is a bitmask; the server allows any combination of the four
  /// colors.
  static const itemSocketColorFlagOptions = [
    FlagItem(
      1,
      GameDefaults.definitionsGemPropertyConstantsGemPropertyColorOptionsValue1,
    ),
    FlagItem(
      2,
      GameDefaults.definitionsGemPropertyConstantsGemPropertyColorOptionsValue2,
    ),
    FlagItem(
      4,
      GameDefaults.definitionsGemPropertyConstantsGemPropertyColorOptionsValue4,
    ),
    FlagItem(
      8,
      GameDefaults.definitionsGemPropertyConstantsGemPropertyColorOptionsValue8,
    ),
  ];

  /// ScalingStatValue scaling-stat-mask options
  static const itemScalingStatValueOptions = [
    FlagItem(
      0x00000001,
      GameDefaults.definitionsItemFlagsItemScalingStatValueOptionsValue1,
    ),
    FlagItem(
      0x00000002,
      GameDefaults.definitionsItemFlagsItemScalingStatValueOptionsValue2,
    ),
    FlagItem(
      0x00000004,
      GameDefaults.definitionsItemFlagsItemScalingStatValueOptionsValue4,
    ),
    FlagItem(
      0x00000008,
      GameDefaults.definitionsItemFlagsItemScalingStatValueOptionsValue8,
    ),
    FlagItem(
      0x00000010,
      GameDefaults.definitionsItemFlagsItemScalingStatValueOptionsValue16,
    ),
    FlagItem(
      0x00000020,
      GameDefaults.definitionsItemFlagsItemScalingStatValueOptionsValue32,
    ),
    FlagItem(
      0x00000040,
      GameDefaults.definitionsItemFlagsItemScalingStatValueOptionsValue64,
    ),
    FlagItem(
      0x00000080,
      GameDefaults.definitionsItemFlagsItemScalingStatValueOptionsValue128,
    ),
    FlagItem(
      0x00000100,
      GameDefaults.definitionsItemFlagsItemScalingStatValueOptionsValue256,
    ),
    FlagItem(
      0x00000200,
      GameDefaults.definitionsItemFlagsItemScalingStatValueOptionsValue512,
    ),
    FlagItem(
      0x00000400,
      GameDefaults.definitionsItemFlagsItemScalingStatValueOptionsValue1024,
    ),
    FlagItem(
      0x00000800,
      GameDefaults.definitionsItemFlagsItemScalingStatValueOptionsValue2048,
    ),
    FlagItem(
      0x00001000,
      GameDefaults.definitionsItemFlagsItemScalingStatValueOptionsValue4096,
    ),
    FlagItem(
      0x00002000,
      GameDefaults.definitionsItemFlagsItemScalingStatValueOptionsValue8192,
    ),
    FlagItem(
      0x00004000,
      GameDefaults.definitionsItemFlagsItemScalingStatValueOptionsValue16384,
    ),
    FlagItem(
      0x00008000,
      GameDefaults.definitionsItemEnumsItemStatTypeOptionsValue45,
    ),
    FlagItem(
      0x00040000,
      GameDefaults.definitionsItemFlagsItemScalingStatValueOptionsValue262144,
    ),
    FlagItem(
      0x00080000,
      GameDefaults.definitionsItemFlagsItemScalingStatValueOptionsValue524288,
    ),
    FlagItem(
      0x00100000,
      GameDefaults.definitionsItemFlagsItemScalingStatValueOptionsValue1048576,
    ),
    FlagItem(
      0x00200000,
      GameDefaults.definitionsItemFlagsItemScalingStatValueOptionsValue2097152,
    ),
    FlagItem(
      0x00400000,
      GameDefaults.definitionsItemFlagsItemScalingStatValueOptionsValue4194304,
    ),
    FlagItem(
      0x00800000,
      GameDefaults.definitionsItemFlagsItemScalingStatValueOptionsValue8388608,
    ),
  ];

  /// Item FlagsExtra options
  static const itemFlagsExtraOptions = [
    FlagItem(
      1,
      GameDefaults
          .definitionsAchievementConstantsAchievementFactionOptionsValue0,
    ), // Horde
    FlagItem(
      2,
      GameDefaults
          .definitionsAchievementConstantsAchievementFactionOptionsValue1,
    ), // Alliance
    FlagItem(4, GameDefaults.definitionsItemFlagsItemFlagsExtraOptionsValue4),
    FlagItem(8, GameDefaults.definitionsItemFlagsItemFlagsExtraOptionsValue8),
    FlagItem(16, GameDefaults.definitionsItemFlagsItemFlagsExtraOptionsValue16),
    FlagItem(32, GameDefaults.definitionsItemFlagsItemFlagsExtraOptionsValue32),
    FlagItem(64, GameDefaults.definitionsItemFlagsItemFlagsExtraOptionsValue64),
    FlagItem(
      128,
      GameDefaults.definitionsItemFlagsItemFlagsExtraOptionsValue128,
    ),
    FlagItem(
      256,
      GameDefaults.definitionsItemFlagsItemFlagsExtraOptionsValue256,
    ),
    FlagItem(
      512,
      GameDefaults.definitionsItemFlagsItemFlagsExtraOptionsValue512,
    ),
    FlagItem(
      1024,
      GameDefaults.definitionsItemFlagsItemFlagsExtraOptionsValue1024,
    ),
    FlagItem(
      2048,
      GameDefaults.definitionsItemFlagsItemFlagsExtraOptionsValue2048,
    ),
    FlagItem(
      4096,
      GameDefaults.definitionsItemFlagsItemFlagsExtraOptionsValue4096,
    ),
    FlagItem(
      8192,
      GameDefaults.definitionsItemFlagsItemFlagsExtraOptionsValue8192,
    ),
    FlagItem(
      16384,
      GameDefaults.definitionsItemFlagsItemFlagsExtraOptionsValue16384,
    ),
    FlagItem(
      32768,
      GameDefaults.definitionsItemFlagsItemFlagsExtraOptionsValue32768,
    ),
    FlagItem(
      65536,
      GameDefaults.definitionsItemFlagsItemFlagsExtraOptionsValue65536,
    ),
    FlagItem(
      131072,
      GameDefaults.definitionsItemFlagsItemFlagsExtraOptionsValue131072,
    ),
    FlagItem(
      262144,
      GameDefaults.definitionsItemFlagsItemFlagsExtraOptionsValue262144,
    ),
    FlagItem(
      524288,
      GameDefaults.definitionsItemFlagsItemFlagsExtraOptionsValue524288,
    ),
    FlagItem(
      1048576,
      GameDefaults.definitionsItemFlagsItemFlagsExtraOptionsValue1048576,
    ),
    FlagItem(
      2097152,
      GameDefaults.definitionsItemFlagsItemFlagsExtraOptionsValue2097152,
    ),
    FlagItem(
      4194304,
      GameDefaults.definitionsItemFlagsItemFlagsExtraOptionsValue4194304,
    ),
    FlagItem(
      8388608,
      GameDefaults.definitionsItemFlagsItemFlagsExtraOptionsValue8388608,
    ),
    FlagItem(
      16777216,
      GameDefaults.definitionsItemFlagsItemFlagsExtraOptionsValue16777216,
    ),
    FlagItem(
      33554432,
      GameDefaults.definitionsItemFlagsItemFlagsExtraOptionsValue33554432,
    ),
    FlagItem(
      67108864,
      GameDefaults.definitionsItemFlagsItemFlagsExtraOptionsValue67108864,
    ),
    FlagItem(
      134217728,
      GameDefaults.definitionsItemFlagsItemFlagsExtraOptionsValue134217728,
    ),
    FlagItem(
      268435456,
      GameDefaults.definitionsItemFlagsItemFlagsExtraOptionsValue268435456,
    ),
    FlagItem(
      536870912,
      GameDefaults.definitionsItemFlagsItemFlagsExtraOptionsValue536870912,
    ),
    FlagItem(
      1073741824,
      GameDefaults.definitionsItemFlagsItemFlagsExtraOptionsValue1073741824,
    ),
    FlagItem(
      2147483648,
      GameDefaults.definitionsItemFlagsItemFlagsExtraOptionsValue2147483648,
    ),
  ];

  /// Item flagsCustom options
  static const itemFlagsCustomOptions = [
    FlagItem(
      1,
      GameDefaults.definitionsItemFlagsItemFlagsCustomOptionsValue1,
    ), // Duration Real Time
    FlagItem(
      2,
      GameDefaults.definitionsItemFlagsItemFlagsCustomOptionsValue2,
    ), // Ignore Quest Status
    FlagItem(
      4,
      GameDefaults.definitionsItemFlagsItemFlagsCustomOptionsValue4,
    ), // ITEM_FLAGS_CU_FOLLOW_LOOT_RULES
  ];

  /// Item Flags options
  static const itemFlagOptions = [
    FlagItem(1, GameDefaults.definitionsItemFlagsItemFlagOptionsValue1),
    FlagItem(
      2,
      GameDefaults.definitionsItemFlagsItemFlagOptionsValue2,
    ), // Conjured
    FlagItem(4, GameDefaults.definitionsItemFlagsItemFlagOptionsValue4),
    FlagItem(8, GameDefaults.definitionsItemFlagsItemFlagOptionsValue8),
    FlagItem(
      16,
      GameDefaults.definitionsItemFlagsItemFlagOptionsValue16,
    ), // Deprecated
    FlagItem(
      32,
      GameDefaults.definitionsItemFlagsItemFlagOptionsValue32,
    ), // Indestructible
    FlagItem(64, GameDefaults.definitionsItemFlagsItemFlagOptionsValue64),
    FlagItem(128, GameDefaults.definitionsItemFlagsItemFlagOptionsValue128),
    FlagItem(256, GameDefaults.definitionsItemFlagsItemFlagOptionsValue256),
    FlagItem(
      512,
      GameDefaults.definitionsItemFlagsItemFlagOptionsValue512,
    ), // Wrapper
    FlagItem(1024, GameDefaults.definitionsItemFlagsItemFlagOptionsValue1024),
    FlagItem(2048, GameDefaults.definitionsItemFlagsItemFlagOptionsValue2048),
    FlagItem(4096, GameDefaults.definitionsItemFlagsItemFlagOptionsValue4096),
    FlagItem(8192, GameDefaults.definitionsItemFlagsItemFlagOptionsValue8192),
    FlagItem(16384, GameDefaults.definitionsItemFlagsItemFlagOptionsValue16384),
    FlagItem(32768, GameDefaults.definitionsItemFlagsItemFlagOptionsValue32768),
    FlagItem(65536, GameDefaults.definitionsItemFlagsItemFlagOptionsValue65536),
    FlagItem(
      131072,
      GameDefaults.definitionsItemFlagsItemFlagOptionsValue131072,
    ),
    FlagItem(
      262144,
      GameDefaults.definitionsItemFlagsItemFlagOptionsValue262144,
    ), // Prospectable
    FlagItem(
      524288,
      GameDefaults.definitionsItemFlagsItemFlagOptionsValue524288,
    ), // Unique Equip
    FlagItem(
      1048576,
      GameDefaults.definitionsItemFlagsItemFlagOptionsValue1048576,
    ),
    FlagItem(
      2097152,
      GameDefaults.definitionsItemFlagsItemFlagOptionsValue2097152,
    ), // Arena
    FlagItem(
      4194304,
      GameDefaults.definitionsItemFlagsItemFlagOptionsValue4194304,
    ),
    FlagItem(
      8388608,
      GameDefaults.definitionsItemFlagsItemFlagOptionsValue8388608,
    ), // Shapeshift
    FlagItem(
      16777216,
      GameDefaults.definitionsItemFlagsItemFlagOptionsValue16777216,
    ),
    FlagItem(
      33554432,
      GameDefaults.definitionsItemFlagsItemFlagOptionsValue33554432,
    ),
    FlagItem(
      67108864,
      GameDefaults.definitionsItemFlagsItemFlagOptionsValue67108864,
    ), // Not in Arena
    FlagItem(
      134217728,
      GameDefaults.definitionsItemFlagsItemFlagOptionsValue134217728,
    ), // Account Bound
    FlagItem(
      268435456,
      GameDefaults.definitionsItemFlagsItemFlagOptionsValue268435456,
    ),
    FlagItem(
      536870912,
      GameDefaults
          .definitionsConditionSourceTypesConditionSourceTypeOptionsValue7,
    ), // Millable
    FlagItem(
      1073741824,
      GameDefaults.definitionsItemFlagsItemFlagOptionsValue1073741824,
    ),
    FlagItem(
      2147483648,
      GameDefaults.definitionsItemFlagsItemFlagOptionsValue2147483648,
    ),
  ];

  /// BagFamily bag-type-mask options
  static const itemBagFamilyOptions = [
    FlagItem(1, GameDefaults.definitionsItemConstantsQuiver), // Quiver
    FlagItem(2, GameDefaults.definitionsItemConstantsAmmoPouch), // Ammo Pouch
    FlagItem(
      4,
      GameDefaults.definitionsItemFlagsItemBagFamilyOptionsValue4,
    ), // Soul Shard
    FlagItem(
      8,
      GameDefaults.definitionsItemFlagsItemBagFamilyOptionsValue8,
    ), // Leatherworking
    FlagItem(
      16,
      GameDefaults.definitionsItemFlagsItemBagFamilyOptionsValue16,
    ), // Inscription
    FlagItem(
      32,
      GameDefaults.definitionsItemFlagsItemBagFamilyOptionsValue32,
    ), // Herb
    FlagItem(
      64,
      GameDefaults.definitionsItemFlagsItemBagFamilyOptionsValue64,
    ), // Enchanting
    FlagItem(
      128,
      GameDefaults.definitionsItemFlagsItemBagFamilyOptionsValue128,
    ), // Engineering
    FlagItem(
      256,
      GameDefaults.definitionsItemFlagsItemBagFamilyOptionsValue256,
    ), // Key
    FlagItem(
      512,
      GameDefaults.definitionsItemFlagsItemBagFamilyOptionsValue512,
    ), // Jewelcrafting
    FlagItem(
      1024,
      GameDefaults.definitionsItemFlagsItemBagFamilyOptionsValue1024,
    ), // Mining
    FlagItem(
      2048,
      GameDefaults.definitionsItemFlagsItemBagFamilyOptionsValue2048,
    ), // Soulbound
    FlagItem(
      4096,
      GameDefaults.definitionsItemFlagsItemBagFamilyOptionsValue4096,
    ), // Pet
    FlagItem(
      8192,
      GameDefaults.definitionsItemFlagsItemBagFamilyOptionsValue8192,
    ), // Money
    FlagItem(
      16384,
      GameDefaults.definitionsItemEnumsItemBondingOptionsValue4,
    ), // Quest
  ];

  /// AllowableRace race-mask options (`1 << (race - 1)` from SharedDefines.h)
  static const allowableRaceOptions = [
    FlagItem(
      1,
      GameDefaults.definitionsConditionValueConfigConditionRaceFlagsValue1,
    ), // RACE_HUMAN = 1
    FlagItem(
      2,
      GameDefaults.definitionsConditionValueConfigConditionRaceFlagsValue2,
    ), // RACE_ORC = 2
    FlagItem(
      4,
      GameDefaults.definitionsConditionValueConfigConditionRaceFlagsValue4,
    ), // RACE_DWARF = 3
    FlagItem(
      8,
      GameDefaults.definitionsConditionValueConfigConditionRaceFlagsValue8,
    ), // RACE_NIGHTELF = 4
    FlagItem(
      16,
      GameDefaults.definitionsConditionValueConfigConditionRaceFlagsValue16,
    ), // RACE_UNDEAD_PLAYER = 5
    FlagItem(
      32,
      GameDefaults.definitionsConditionValueConfigConditionRaceFlagsValue32,
    ), // RACE_TAUREN = 6
    FlagItem(
      64,
      GameDefaults.definitionsConditionValueConfigConditionRaceFlagsValue64,
    ), // RACE_GNOME = 7
    FlagItem(
      128,
      GameDefaults.definitionsConditionValueConfigConditionRaceFlagsValue128,
    ), // RACE_TROLL = 8
    FlagItem(
      512,
      GameDefaults.definitionsConditionValueConfigConditionRaceFlagsValue512,
    ), // RACE_BLOODELF = 10
    FlagItem(
      1024,
      GameDefaults.definitionsConditionValueConfigConditionRaceFlagsValue1024,
    ), // RACE_DRAENEI = 11
  ];

  /// AllowableClass class-mask options
  static const allowableClassOptions = [
    FlagItem(
      1,
      GameDefaults.definitionsConditionValueConfigConditionClassFlagsValue1,
    ), // Warrior
    FlagItem(
      2,
      GameDefaults.definitionsConditionValueConfigConditionClassFlagsValue2,
    ), // Paladin
    FlagItem(
      4,
      GameDefaults.definitionsConditionValueConfigConditionClassFlagsValue4,
    ), // Hunter
    FlagItem(
      8,
      GameDefaults.definitionsConditionValueConfigConditionClassFlagsValue8,
    ), // Rogue
    FlagItem(
      16,
      GameDefaults.definitionsConditionValueConfigConditionClassFlagsValue16,
    ), // Priest
    FlagItem(
      32,
      GameDefaults.definitionsConditionValueConfigConditionClassFlagsValue32,
    ), // Death Knight
    FlagItem(
      64,
      GameDefaults.definitionsConditionValueConfigConditionClassFlagsValue64,
    ), // Shaman
    FlagItem(
      128,
      GameDefaults.definitionsConditionValueConfigConditionClassFlagsValue128,
    ), // Mage
    FlagItem(
      256,
      GameDefaults.definitionsConditionValueConfigConditionClassFlagsValue256,
    ), // Warlock
    FlagItem(
      1024,
      GameDefaults.definitionsConditionValueConfigConditionClassFlagsValue1024,
    ), // Druid
  ];
}
