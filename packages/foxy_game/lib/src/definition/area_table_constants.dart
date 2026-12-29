import 'package:foxy_game/src/definition/flag_item.dart';
import 'package:foxy_i18n/message.dart';

abstract final class AreaTableConstants {
  /// AzerothCore DBCEnums.h::AreaTeams used by AreaTableEntry::team.
  static const areaTeamOptions = {
    0: FoxyMsg.gameAreaTableOptionsAreaTeamOptionsValue0,
    2: FoxyMsg.gameAreaTableOptionsAchievementFactionOptionsValue1,
    4: FoxyMsg.gameAreaTableOptionsAchievementFactionOptionsValue0,
    6: FoxyMsg.gameAreaTableOptionsAchievementFactionOptionsMinus1,
  };

  static const areaTableMaxAreaBit = 4095;

  static const areaTableKnownFlagMask = 0x6FFFFFFF;

  /// AzerothCore DBCEnums.h::AreaFlags for the 3.3.5a AreaTable DBC.
  static const areaFlagOptions = [
    FlagItem(0x00000001, FoxyMsg.gameAreaTableOptionsAreaFlagOptionsValue1),
    FlagItem(0x00000002, FoxyMsg.gameAreaTableOptionsAreaFlagOptionsValue2),
    FlagItem(0x00000004, FoxyMsg.gameAreaTableOptionsAreaFlagOptionsValue4),
    FlagItem(0x00000008, FoxyMsg.gameAreaTableOptionsAreaFlagOptionsValue8),
    FlagItem(0x00000010, FoxyMsg.gameAreaTableOptionsAreaFlagOptionsValue16),
    FlagItem(0x00000020, FoxyMsg.gameAreaTableOptionsAreaFlagOptionsValue32),
    FlagItem(0x00000040, FoxyMsg.gameAreaTableOptionsAreaFlagOptionsValue64),
    FlagItem(0x00000080, FoxyMsg.gameAreaTableOptionsAreaFlagOptionsValue128),
    FlagItem(0x00000100, FoxyMsg.gameAreaTableOptionsAreaFlagOptionsValue256),
    FlagItem(0x00000200, FoxyMsg.gameAreaTableOptionsAreaFlagOptionsValue512),
    FlagItem(0x00000400, FoxyMsg.gameAreaTableOptionsAreaFlagOptionsValue1024),
    FlagItem(0x00000800, FoxyMsg.gameAreaTableOptionsAreaFlagOptionsValue2048),
    FlagItem(0x00001000, FoxyMsg.gameAreaTableOptionsAreaFlagOptionsValue4096),
    FlagItem(0x00002000, FoxyMsg.gameAreaTableOptionsAreaFlagOptionsValue8192),
    FlagItem(0x00004000, FoxyMsg.gameAreaTableOptionsAreaFlagOptionsValue16384),
    FlagItem(0x00008000, FoxyMsg.gameAreaTableOptionsAreaFlagOptionsValue32768),
    FlagItem(0x00010000, FoxyMsg.gameAreaTableOptionsAreaFlagOptionsValue65536),
    FlagItem(
      0x00020000,
      FoxyMsg.gameAreaTableOptionsAreaFlagOptionsValue131072,
    ),
    FlagItem(
      0x00040000,
      FoxyMsg.gameAreaTableOptionsAreaFlagOptionsValue262144,
    ),
    FlagItem(
      0x00080000,
      FoxyMsg.gameAreaTableOptionsAreaFlagOptionsValue524288,
    ),
    FlagItem(
      0x00100000,
      FoxyMsg.gameAreaTableOptionsAreaFlagOptionsValue1048576,
    ),
    FlagItem(
      0x00200000,
      FoxyMsg.gameAreaTableOptionsAreaFlagOptionsValue2097152,
    ),
    FlagItem(
      0x00400000,
      FoxyMsg.gameAreaTableOptionsAreaFlagOptionsValue4194304,
    ),
    FlagItem(
      0x00800000,
      FoxyMsg.gameAreaTableOptionsAreaFlagOptionsValue8388608,
    ),
    FlagItem(
      0x01000000,
      FoxyMsg.gameAreaTableOptionsAreaFlagOptionsValue16777216,
    ),
    FlagItem(
      0x02000000,
      FoxyMsg.gameAreaTableOptionsAreaFlagOptionsValue33554432,
    ),
    FlagItem(
      0x04000000,
      FoxyMsg.gameAreaTableOptionsAreaFlagOptionsValue67108864,
    ),
    FlagItem(
      0x08000000,
      FoxyMsg.gameAreaTableOptionsAreaFlagOptionsValue134217728,
    ),
    FlagItem(
      0x20000000,
      FoxyMsg.gameAreaTableOptionsAreaFlagOptionsValue536870912,
    ),
    FlagItem(
      0x40000000,
      FoxyMsg.gameAreaTableOptionsAreaFlagOptionsValue1073741824,
    ),
  ];
}
