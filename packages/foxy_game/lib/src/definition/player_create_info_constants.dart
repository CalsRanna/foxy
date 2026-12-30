import 'package:foxy_game/src/definition/flag_item.dart';
import 'package:foxy_i18n/message.dart';

abstract final class PlayerCreateInfoConstants {
  /// `playercreateinfo_item.race` options (0 expands to all playable races).
  static const playerCreateItemRaceOptions = {
    0: FoxyConstMessages
        .gamePlayerCreateInfoOptionsPlayerCreateItemRaceOptionsValue0,
    ...playerRaceOptions,
  };

  /// `playercreateinfo_item.class` options (0 expands to all playable classes).
  static const playerCreateItemClassOptions = {
    0: FoxyConstMessages
        .gamePlayerCreateInfoOptionsPlayerCreateItemClassOptionsValue0,
    ...playerClassOptions,
  };

  /// `playercreateinfo.race` uses ChrRaces.dbc IDs accepted by ObjectMgr.
  static const playerRaceOptions = {
    1: FoxyConstMessages.gamePlayerCreateInfoOptionsConditionRaceFlagsValue1,
    2: FoxyConstMessages.gamePlayerCreateInfoOptionsConditionRaceFlagsValue2,
    3: FoxyConstMessages.gamePlayerCreateInfoOptionsConditionRaceFlagsValue4,
    4: FoxyConstMessages.gamePlayerCreateInfoOptionsConditionRaceFlagsValue8,
    5: FoxyConstMessages.gamePlayerCreateInfoOptionsConditionRaceFlagsValue16,
    6: FoxyConstMessages.gamePlayerCreateInfoOptionsConditionRaceFlagsValue32,
    7: FoxyConstMessages.gamePlayerCreateInfoOptionsConditionRaceFlagsValue64,
    8: FoxyConstMessages.gamePlayerCreateInfoOptionsConditionRaceFlagsValue128,
    10: FoxyConstMessages.gamePlayerCreateInfoOptionsConditionRaceFlagsValue512,
    11: FoxyConstMessages
        .gamePlayerCreateInfoOptionsConditionRaceFlagsValue1024,
  };

  /// Race masks shared by the three mask-based player-create tables and
  /// SkillLineAbility.dbc.
  static const playerCreateRaceMaskFlags = [
    FlagItem(
      1,
      FoxyConstMessages.gamePlayerCreateInfoOptionsConditionRaceFlagsValue1,
    ),
    FlagItem(
      2,
      FoxyConstMessages.gamePlayerCreateInfoOptionsConditionRaceFlagsValue2,
    ),
    FlagItem(
      4,
      FoxyConstMessages.gamePlayerCreateInfoOptionsConditionRaceFlagsValue4,
    ),
    FlagItem(
      8,
      FoxyConstMessages.gamePlayerCreateInfoOptionsConditionRaceFlagsValue8,
    ),
    FlagItem(
      16,
      FoxyConstMessages.gamePlayerCreateInfoOptionsConditionRaceFlagsValue16,
    ),
    FlagItem(
      32,
      FoxyConstMessages.gamePlayerCreateInfoOptionsConditionRaceFlagsValue32,
    ),
    FlagItem(
      64,
      FoxyConstMessages.gamePlayerCreateInfoOptionsConditionRaceFlagsValue64,
    ),
    FlagItem(
      128,
      FoxyConstMessages.gamePlayerCreateInfoOptionsConditionRaceFlagsValue128,
    ),
    FlagItem(
      512,
      FoxyConstMessages.gamePlayerCreateInfoOptionsConditionRaceFlagsValue512,
    ),
    FlagItem(
      1024,
      FoxyConstMessages.gamePlayerCreateInfoOptionsConditionRaceFlagsValue1024,
    ),
  ];
  static const playerCreatePlayableRaceMask = 1791;
  static const playerCreatePlayableClassMask = 1535;

  /// Class masks shared by the three mask-based player-create tables and
  /// SkillLineAbility.dbc.
  static const playerCreateClassMaskFlags = [
    FlagItem(
      1,
      FoxyConstMessages.gamePlayerCreateInfoOptionsConditionClassFlagsValue1,
    ),
    FlagItem(
      2,
      FoxyConstMessages.gamePlayerCreateInfoOptionsConditionClassFlagsValue2,
    ),
    FlagItem(
      4,
      FoxyConstMessages.gamePlayerCreateInfoOptionsConditionClassFlagsValue4,
    ),
    FlagItem(
      8,
      FoxyConstMessages.gamePlayerCreateInfoOptionsConditionClassFlagsValue8,
    ),
    FlagItem(
      16,
      FoxyConstMessages.gamePlayerCreateInfoOptionsConditionClassFlagsValue16,
    ),
    FlagItem(
      32,
      FoxyConstMessages.gamePlayerCreateInfoOptionsConditionClassFlagsValue32,
    ),
    FlagItem(
      64,
      FoxyConstMessages.gamePlayerCreateInfoOptionsConditionClassFlagsValue64,
    ),
    FlagItem(
      128,
      FoxyConstMessages.gamePlayerCreateInfoOptionsConditionClassFlagsValue128,
    ),
    FlagItem(
      256,
      FoxyConstMessages.gamePlayerCreateInfoOptionsConditionClassFlagsValue256,
    ),
    FlagItem(
      1024,
      FoxyConstMessages.gamePlayerCreateInfoOptionsConditionClassFlagsValue1024,
    ),
  ];

  /// `playercreateinfo.class` uses ChrClasses.dbc IDs accepted by ObjectMgr.
  static const playerClassOptions = {
    1: FoxyConstMessages.gamePlayerCreateInfoOptionsConditionClassFlagsValue1,
    2: FoxyConstMessages.gamePlayerCreateInfoOptionsConditionClassFlagsValue2,
    3: FoxyConstMessages.gamePlayerCreateInfoOptionsConditionClassFlagsValue4,
    4: FoxyConstMessages.gamePlayerCreateInfoOptionsConditionClassFlagsValue8,
    5: FoxyConstMessages.gamePlayerCreateInfoOptionsConditionClassFlagsValue16,
    6: FoxyConstMessages.gamePlayerCreateInfoOptionsConditionClassFlagsValue32,
    7: FoxyConstMessages.gamePlayerCreateInfoOptionsConditionClassFlagsValue64,
    8: FoxyConstMessages.gamePlayerCreateInfoOptionsConditionClassFlagsValue128,
    9: FoxyConstMessages.gamePlayerCreateInfoOptionsConditionClassFlagsValue256,
    11: FoxyConstMessages
        .gamePlayerCreateInfoOptionsConditionClassFlagsValue1024,
  };

  /// Player.h::ActionButtonType. This is not the pet ActiveStates enum.
  static const playerActionButtonTypeOptions = {
    0x00: FoxyConstMessages
        .gamePlayerCreateInfoOptionsConditionSourceTypeOptionsValue17,
    0x01: FoxyConstMessages
        .gamePlayerCreateInfoOptionsPlayerActionButtonTypeOptionsValue1,
    0x20: FoxyConstMessages
        .gamePlayerCreateInfoOptionsPlayerActionButtonTypeOptionsValue32,
    0x40: FoxyConstMessages
        .gamePlayerCreateInfoOptionsPlayerActionButtonTypeOptionsValue64,
    0x41: FoxyConstMessages
        .gamePlayerCreateInfoOptionsPlayerActionButtonTypeOptionsValue65,
    0x80:
        FoxyConstMessages.gamePlayerCreateInfoOptionsConditionTypeOptionsValue2,
  };

  static int classBit(int playerClass) => 1 << (playerClass - 1);

  static int raceBit(int race) => 1 << (race - 1);
}
