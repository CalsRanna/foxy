import 'package:foxy_game/game_defaults.dart';
import 'package:foxy_game/src/definition/flag_item.dart';

abstract final class AreaTableConstants {
  /// AzerothCore DBCEnums.h::AreaTeams used by AreaTableEntry::team.
  static const areaTeamOptions = {
    0: GameDefaults.definitionsAreaTableConstantsAreaTeamOptionsValue0,
    2: GameDefaults
        .definitionsAchievementConstantsAchievementFactionOptionsValue1,
    4: GameDefaults
        .definitionsAchievementConstantsAchievementFactionOptionsValue0,
    6: GameDefaults
        .definitionsAchievementConstantsAchievementFactionOptionsMinus1,
  };

  static const areaTableMaxAreaBit = 4095;

  static const areaTableKnownFlagMask = 0x6FFFFFFF;

  /// AzerothCore DBCEnums.h::AreaFlags for the 3.3.5a AreaTable DBC.
  static const areaFlagOptions = [
    FlagItem(
      0x00000001,
      GameDefaults.definitionsAreaTableConstantsAreaFlagOptionsValue1,
    ),
    FlagItem(
      0x00000002,
      GameDefaults.definitionsAreaTableConstantsAreaFlagOptionsValue2,
    ),
    FlagItem(
      0x00000004,
      GameDefaults.definitionsAreaTableConstantsAreaFlagOptionsValue4,
    ),
    FlagItem(
      0x00000008,
      GameDefaults.definitionsAreaTableConstantsAreaFlagOptionsValue8,
    ),
    FlagItem(
      0x00000010,
      GameDefaults.definitionsAreaTableConstantsAreaFlagOptionsValue16,
    ),
    FlagItem(
      0x00000020,
      GameDefaults.definitionsAreaTableConstantsAreaFlagOptionsValue32,
    ),
    FlagItem(
      0x00000040,
      GameDefaults.definitionsAreaTableConstantsAreaFlagOptionsValue64,
    ),
    FlagItem(
      0x00000080,
      GameDefaults.definitionsAreaTableConstantsAreaFlagOptionsValue128,
    ),
    FlagItem(
      0x00000100,
      GameDefaults.definitionsAreaTableConstantsAreaFlagOptionsValue256,
    ),
    FlagItem(
      0x00000200,
      GameDefaults.definitionsAreaTableConstantsAreaFlagOptionsValue512,
    ),
    FlagItem(
      0x00000400,
      GameDefaults.definitionsAreaTableConstantsAreaFlagOptionsValue1024,
    ),
    FlagItem(
      0x00000800,
      GameDefaults.definitionsAreaTableConstantsAreaFlagOptionsValue2048,
    ),
    FlagItem(
      0x00001000,
      GameDefaults.definitionsAreaTableConstantsAreaFlagOptionsValue4096,
    ),
    FlagItem(
      0x00002000,
      GameDefaults.definitionsAreaTableConstantsAreaFlagOptionsValue8192,
    ),
    FlagItem(
      0x00004000,
      GameDefaults.definitionsAreaTableConstantsAreaFlagOptionsValue16384,
    ),
    FlagItem(
      0x00008000,
      GameDefaults.definitionsAreaTableConstantsAreaFlagOptionsValue32768,
    ),
    FlagItem(
      0x00010000,
      GameDefaults.definitionsAreaTableConstantsAreaFlagOptionsValue65536,
    ),
    FlagItem(
      0x00020000,
      GameDefaults.definitionsAreaTableConstantsAreaFlagOptionsValue131072,
    ),
    FlagItem(
      0x00040000,
      GameDefaults.definitionsAreaTableConstantsAreaFlagOptionsValue262144,
    ),
    FlagItem(
      0x00080000,
      GameDefaults.definitionsAreaTableConstantsAreaFlagOptionsValue524288,
    ),
    FlagItem(
      0x00100000,
      GameDefaults.definitionsAreaTableConstantsAreaFlagOptionsValue1048576,
    ),
    FlagItem(
      0x00200000,
      GameDefaults.definitionsAreaTableConstantsAreaFlagOptionsValue2097152,
    ),
    FlagItem(
      0x00400000,
      GameDefaults.definitionsAreaTableConstantsAreaFlagOptionsValue4194304,
    ),
    FlagItem(
      0x00800000,
      GameDefaults.definitionsAreaTableConstantsAreaFlagOptionsValue8388608,
    ),
    FlagItem(
      0x01000000,
      GameDefaults.definitionsAreaTableConstantsAreaFlagOptionsValue16777216,
    ),
    FlagItem(
      0x02000000,
      GameDefaults.definitionsAreaTableConstantsAreaFlagOptionsValue33554432,
    ),
    FlagItem(
      0x04000000,
      GameDefaults.definitionsAreaTableConstantsAreaFlagOptionsValue67108864,
    ),
    FlagItem(
      0x08000000,
      GameDefaults.definitionsAreaTableConstantsAreaFlagOptionsValue134217728,
    ),
    FlagItem(
      0x20000000,
      GameDefaults.definitionsAreaTableConstantsAreaFlagOptionsValue536870912,
    ),
    FlagItem(
      0x40000000,
      GameDefaults.definitionsAreaTableConstantsAreaFlagOptionsValue1073741824,
    ),
  ];
}
