import 'package:foxy_game/src/definition/flag_item.dart';
import 'package:foxy_i18n/message.dart';

abstract final class AreaTableConstants {
  /// AzerothCore DBCEnums.h::AreaTeams used by AreaTableEntry::team.
  static const areaTeamOptions = {
    0: FoxyGameAreaTableMessages.optionsAreaTeamOptionsValue0,
    2: FoxyGameAreaTableMessages.optionsAchievementFactionOptionsValue1,
    4: FoxyGameAreaTableMessages.optionsAchievementFactionOptionsValue0,
    6: FoxyGameAreaTableMessages.optionsAchievementFactionOptionsMinus1,
  };

  static const areaTableMaxAreaBit = 4095;

  static const areaTableKnownFlagMask = 0x6FFFFFFF;

  /// AzerothCore DBCEnums.h::AreaFlags for the 3.3.5a AreaTable DBC.
  static const areaFlagOptions = [
    FlagItem(
      0x00000001,
      FoxyGameAreaTableMessages.optionsAreaFlagOptionsValue1,
    ),
    FlagItem(
      0x00000002,
      FoxyGameAreaTableMessages.optionsAreaFlagOptionsValue2,
    ),
    FlagItem(
      0x00000004,
      FoxyGameAreaTableMessages.optionsAreaFlagOptionsValue4,
    ),
    FlagItem(
      0x00000008,
      FoxyGameAreaTableMessages.optionsAreaFlagOptionsValue8,
    ),
    FlagItem(
      0x00000010,
      FoxyGameAreaTableMessages.optionsAreaFlagOptionsValue16,
    ),
    FlagItem(
      0x00000020,
      FoxyGameAreaTableMessages.optionsAreaFlagOptionsValue32,
    ),
    FlagItem(
      0x00000040,
      FoxyGameAreaTableMessages.optionsAreaFlagOptionsValue64,
    ),
    FlagItem(
      0x00000080,
      FoxyGameAreaTableMessages.optionsAreaFlagOptionsValue128,
    ),
    FlagItem(
      0x00000100,
      FoxyGameAreaTableMessages.optionsAreaFlagOptionsValue256,
    ),
    FlagItem(
      0x00000200,
      FoxyGameAreaTableMessages.optionsAreaFlagOptionsValue512,
    ),
    FlagItem(
      0x00000400,
      FoxyGameAreaTableMessages.optionsAreaFlagOptionsValue1024,
    ),
    FlagItem(
      0x00000800,
      FoxyGameAreaTableMessages.optionsAreaFlagOptionsValue2048,
    ),
    FlagItem(
      0x00001000,
      FoxyGameAreaTableMessages.optionsAreaFlagOptionsValue4096,
    ),
    FlagItem(
      0x00002000,
      FoxyGameAreaTableMessages.optionsAreaFlagOptionsValue8192,
    ),
    FlagItem(
      0x00004000,
      FoxyGameAreaTableMessages.optionsAreaFlagOptionsValue16384,
    ),
    FlagItem(
      0x00008000,
      FoxyGameAreaTableMessages.optionsAreaFlagOptionsValue32768,
    ),
    FlagItem(
      0x00010000,
      FoxyGameAreaTableMessages.optionsAreaFlagOptionsValue65536,
    ),
    FlagItem(
      0x00020000,
      FoxyGameAreaTableMessages.optionsAreaFlagOptionsValue131072,
    ),
    FlagItem(
      0x00040000,
      FoxyGameAreaTableMessages.optionsAreaFlagOptionsValue262144,
    ),
    FlagItem(
      0x00080000,
      FoxyGameAreaTableMessages.optionsAreaFlagOptionsValue524288,
    ),
    FlagItem(
      0x00100000,
      FoxyGameAreaTableMessages.optionsAreaFlagOptionsValue1048576,
    ),
    FlagItem(
      0x00200000,
      FoxyGameAreaTableMessages.optionsAreaFlagOptionsValue2097152,
    ),
    FlagItem(
      0x00400000,
      FoxyGameAreaTableMessages.optionsAreaFlagOptionsValue4194304,
    ),
    FlagItem(
      0x00800000,
      FoxyGameAreaTableMessages.optionsAreaFlagOptionsValue8388608,
    ),
    FlagItem(
      0x01000000,
      FoxyGameAreaTableMessages.optionsAreaFlagOptionsValue16777216,
    ),
    FlagItem(
      0x02000000,
      FoxyGameAreaTableMessages.optionsAreaFlagOptionsValue33554432,
    ),
    FlagItem(
      0x04000000,
      FoxyGameAreaTableMessages.optionsAreaFlagOptionsValue67108864,
    ),
    FlagItem(
      0x08000000,
      FoxyGameAreaTableMessages.optionsAreaFlagOptionsValue134217728,
    ),
    FlagItem(
      0x20000000,
      FoxyGameAreaTableMessages.optionsAreaFlagOptionsValue536870912,
    ),
    FlagItem(
      0x40000000,
      FoxyGameAreaTableMessages.optionsAreaFlagOptionsValue1073741824,
    ),
  ];
}
