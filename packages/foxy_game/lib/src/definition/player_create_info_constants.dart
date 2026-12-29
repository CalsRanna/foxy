import 'package:foxy_game/src/definition/flag_item.dart';
import 'package:foxy_i18n/message.dart';

abstract final class PlayerCreateInfoConstants {
  /// `playercreateinfo_item.race` options (0 expands to all playable races).
  static const playerCreateItemRaceOptions = {
    0: FoxyMsg.gamePlayerCreateInfoOptionsPlayerCreateItemRaceOptionsValue0,
    ...playerRaceOptions,
  };

  /// `playercreateinfo_item.class` options (0 expands to all playable classes).
  static const playerCreateItemClassOptions = {
    0: FoxyMsg.gamePlayerCreateInfoOptionsPlayerCreateItemClassOptionsValue0,
    ...playerClassOptions,
  };

  /// `playercreateinfo.race` uses ChrRaces.dbc IDs accepted by ObjectMgr.
  static const playerRaceOptions = {
    1: FoxyMsg.gamePlayerCreateInfoOptionsConditionRaceFlagsValue1,
    2: FoxyMsg.gamePlayerCreateInfoOptionsConditionRaceFlagsValue2,
    3: FoxyMsg.gamePlayerCreateInfoOptionsConditionRaceFlagsValue4,
    4: FoxyMsg.gamePlayerCreateInfoOptionsConditionRaceFlagsValue8,
    5: FoxyMsg.gamePlayerCreateInfoOptionsConditionRaceFlagsValue16,
    6: FoxyMsg.gamePlayerCreateInfoOptionsConditionRaceFlagsValue32,
    7: FoxyMsg.gamePlayerCreateInfoOptionsConditionRaceFlagsValue64,
    8: FoxyMsg.gamePlayerCreateInfoOptionsConditionRaceFlagsValue128,
    10: FoxyMsg.gamePlayerCreateInfoOptionsConditionRaceFlagsValue512,
    11: FoxyMsg.gamePlayerCreateInfoOptionsConditionRaceFlagsValue1024,
  };

  /// Race masks shared by the three mask-based player-create tables and
  /// SkillLineAbility.dbc.
  static const playerCreateRaceMaskFlags = [
    FlagItem(1, FoxyMsg.gamePlayerCreateInfoOptionsConditionRaceFlagsValue1),
    FlagItem(2, FoxyMsg.gamePlayerCreateInfoOptionsConditionRaceFlagsValue2),
    FlagItem(4, FoxyMsg.gamePlayerCreateInfoOptionsConditionRaceFlagsValue4),
    FlagItem(8, FoxyMsg.gamePlayerCreateInfoOptionsConditionRaceFlagsValue8),
    FlagItem(16, FoxyMsg.gamePlayerCreateInfoOptionsConditionRaceFlagsValue16),
    FlagItem(32, FoxyMsg.gamePlayerCreateInfoOptionsConditionRaceFlagsValue32),
    FlagItem(64, FoxyMsg.gamePlayerCreateInfoOptionsConditionRaceFlagsValue64),
    FlagItem(
      128,
      FoxyMsg.gamePlayerCreateInfoOptionsConditionRaceFlagsValue128,
    ),
    FlagItem(
      512,
      FoxyMsg.gamePlayerCreateInfoOptionsConditionRaceFlagsValue512,
    ),
    FlagItem(
      1024,
      FoxyMsg.gamePlayerCreateInfoOptionsConditionRaceFlagsValue1024,
    ),
  ];
  static const playerCreatePlayableRaceMask = 1791;
  static const playerCreatePlayableClassMask = 1535;

  /// Class masks shared by the three mask-based player-create tables and
  /// SkillLineAbility.dbc.
  static const playerCreateClassMaskFlags = [
    FlagItem(1, FoxyMsg.gamePlayerCreateInfoOptionsConditionClassFlagsValue1),
    FlagItem(2, FoxyMsg.gamePlayerCreateInfoOptionsConditionClassFlagsValue2),
    FlagItem(4, FoxyMsg.gamePlayerCreateInfoOptionsConditionClassFlagsValue4),
    FlagItem(8, FoxyMsg.gamePlayerCreateInfoOptionsConditionClassFlagsValue8),
    FlagItem(16, FoxyMsg.gamePlayerCreateInfoOptionsConditionClassFlagsValue16),
    FlagItem(32, FoxyMsg.gamePlayerCreateInfoOptionsConditionClassFlagsValue32),
    FlagItem(64, FoxyMsg.gamePlayerCreateInfoOptionsConditionClassFlagsValue64),
    FlagItem(
      128,
      FoxyMsg.gamePlayerCreateInfoOptionsConditionClassFlagsValue128,
    ),
    FlagItem(
      256,
      FoxyMsg.gamePlayerCreateInfoOptionsConditionClassFlagsValue256,
    ),
    FlagItem(
      1024,
      FoxyMsg.gamePlayerCreateInfoOptionsConditionClassFlagsValue1024,
    ),
  ];

  /// `playercreateinfo.class` uses ChrClasses.dbc IDs accepted by ObjectMgr.
  static const playerClassOptions = {
    1: FoxyMsg.gamePlayerCreateInfoOptionsConditionClassFlagsValue1,
    2: FoxyMsg.gamePlayerCreateInfoOptionsConditionClassFlagsValue2,
    3: FoxyMsg.gamePlayerCreateInfoOptionsConditionClassFlagsValue4,
    4: FoxyMsg.gamePlayerCreateInfoOptionsConditionClassFlagsValue8,
    5: FoxyMsg.gamePlayerCreateInfoOptionsConditionClassFlagsValue16,
    6: FoxyMsg.gamePlayerCreateInfoOptionsConditionClassFlagsValue32,
    7: FoxyMsg.gamePlayerCreateInfoOptionsConditionClassFlagsValue64,
    8: FoxyMsg.gamePlayerCreateInfoOptionsConditionClassFlagsValue128,
    9: FoxyMsg.gamePlayerCreateInfoOptionsConditionClassFlagsValue256,
    11: FoxyMsg.gamePlayerCreateInfoOptionsConditionClassFlagsValue1024,
  };

  /// Player.h::ActionButtonType. This is not the pet ActiveStates enum.
  static const playerActionButtonTypeOptions = {
    0x00: FoxyMsg.gamePlayerCreateInfoOptionsConditionSourceTypeOptionsValue17,
    0x01:
        FoxyMsg.gamePlayerCreateInfoOptionsPlayerActionButtonTypeOptionsValue1,
    0x20:
        FoxyMsg.gamePlayerCreateInfoOptionsPlayerActionButtonTypeOptionsValue32,
    0x40:
        FoxyMsg.gamePlayerCreateInfoOptionsPlayerActionButtonTypeOptionsValue64,
    0x41:
        FoxyMsg.gamePlayerCreateInfoOptionsPlayerActionButtonTypeOptionsValue65,
    0x80: FoxyMsg.gamePlayerCreateInfoOptionsConditionTypeOptionsValue2,
  };

  static int classBit(int playerClass) => 1 << (playerClass - 1);

  static int raceBit(int race) => 1 << (race - 1);
}
