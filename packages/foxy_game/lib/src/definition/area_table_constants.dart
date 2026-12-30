import 'package:foxy_game/src/definition/flag_item.dart';
import 'package:foxy_i18n/message.dart';

abstract final class AreaTableConstants {
  /// AzerothCore DBCEnums.h::AreaTeams used by AreaTableEntry::team.
  static const areaTeamOptions = {
    0: FoxyConstMessages.gameAreaTableOptionsAreaTeamOptionsValue0,
    2: FoxyConstMessages.gameAreaTableOptionsAchievementFactionOptionsValue1,
    4: FoxyConstMessages.gameAreaTableOptionsAchievementFactionOptionsValue0,
    6: FoxyConstMessages.gameAreaTableOptionsAchievementFactionOptionsMinus1,
  };

  static const areaTableMaxAreaBit = 4095;

  static const areaTableKnownFlagMask = 0x6FFFFFFF;

  /// AzerothCore DBCEnums.h::AreaFlags for the 3.3.5a AreaTable DBC.
  static const areaFlagOptions = [
    FlagItem(
      0x00000001,
      FoxyConstMessages.gameAreaTableOptionsAreaFlagOptionsValue1,
    ),
    FlagItem(
      0x00000002,
      FoxyConstMessages.gameAreaTableOptionsAreaFlagOptionsValue2,
    ),
    FlagItem(
      0x00000004,
      FoxyConstMessages.gameAreaTableOptionsAreaFlagOptionsValue4,
    ),
    FlagItem(
      0x00000008,
      FoxyConstMessages.gameAreaTableOptionsAreaFlagOptionsValue8,
    ),
    FlagItem(
      0x00000010,
      FoxyConstMessages.gameAreaTableOptionsAreaFlagOptionsValue16,
    ),
    FlagItem(
      0x00000020,
      FoxyConstMessages.gameAreaTableOptionsAreaFlagOptionsValue32,
    ),
    FlagItem(
      0x00000040,
      FoxyConstMessages.gameAreaTableOptionsAreaFlagOptionsValue64,
    ),
    FlagItem(
      0x00000080,
      FoxyConstMessages.gameAreaTableOptionsAreaFlagOptionsValue128,
    ),
    FlagItem(
      0x00000100,
      FoxyConstMessages.gameAreaTableOptionsAreaFlagOptionsValue256,
    ),
    FlagItem(
      0x00000200,
      FoxyConstMessages.gameAreaTableOptionsAreaFlagOptionsValue512,
    ),
    FlagItem(
      0x00000400,
      FoxyConstMessages.gameAreaTableOptionsAreaFlagOptionsValue1024,
    ),
    FlagItem(
      0x00000800,
      FoxyConstMessages.gameAreaTableOptionsAreaFlagOptionsValue2048,
    ),
    FlagItem(
      0x00001000,
      FoxyConstMessages.gameAreaTableOptionsAreaFlagOptionsValue4096,
    ),
    FlagItem(
      0x00002000,
      FoxyConstMessages.gameAreaTableOptionsAreaFlagOptionsValue8192,
    ),
    FlagItem(
      0x00004000,
      FoxyConstMessages.gameAreaTableOptionsAreaFlagOptionsValue16384,
    ),
    FlagItem(
      0x00008000,
      FoxyConstMessages.gameAreaTableOptionsAreaFlagOptionsValue32768,
    ),
    FlagItem(
      0x00010000,
      FoxyConstMessages.gameAreaTableOptionsAreaFlagOptionsValue65536,
    ),
    FlagItem(
      0x00020000,
      FoxyConstMessages.gameAreaTableOptionsAreaFlagOptionsValue131072,
    ),
    FlagItem(
      0x00040000,
      FoxyConstMessages.gameAreaTableOptionsAreaFlagOptionsValue262144,
    ),
    FlagItem(
      0x00080000,
      FoxyConstMessages.gameAreaTableOptionsAreaFlagOptionsValue524288,
    ),
    FlagItem(
      0x00100000,
      FoxyConstMessages.gameAreaTableOptionsAreaFlagOptionsValue1048576,
    ),
    FlagItem(
      0x00200000,
      FoxyConstMessages.gameAreaTableOptionsAreaFlagOptionsValue2097152,
    ),
    FlagItem(
      0x00400000,
      FoxyConstMessages.gameAreaTableOptionsAreaFlagOptionsValue4194304,
    ),
    FlagItem(
      0x00800000,
      FoxyConstMessages.gameAreaTableOptionsAreaFlagOptionsValue8388608,
    ),
    FlagItem(
      0x01000000,
      FoxyConstMessages.gameAreaTableOptionsAreaFlagOptionsValue16777216,
    ),
    FlagItem(
      0x02000000,
      FoxyConstMessages.gameAreaTableOptionsAreaFlagOptionsValue33554432,
    ),
    FlagItem(
      0x04000000,
      FoxyConstMessages.gameAreaTableOptionsAreaFlagOptionsValue67108864,
    ),
    FlagItem(
      0x08000000,
      FoxyConstMessages.gameAreaTableOptionsAreaFlagOptionsValue134217728,
    ),
    FlagItem(
      0x20000000,
      FoxyConstMessages.gameAreaTableOptionsAreaFlagOptionsValue536870912,
    ),
    FlagItem(
      0x40000000,
      FoxyConstMessages.gameAreaTableOptionsAreaFlagOptionsValue1073741824,
    ),
  ];
}
