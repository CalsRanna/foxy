import 'package:foxy_game/src/definition/flag_item.dart';
import 'package:foxy_i18n/message.dart';

abstract final class PlayerCreateInfoConstants {
  /// `playercreateinfo_item.race` options (0 expands to all playable races).
  static const playerCreateItemRaceOptions = {
    0: FoxyGamePlayerCreateInfoMessages
        .optionsPlayerCreateItemRaceOptionsValue0,
    ...playerRaceOptions,
  };

  /// `playercreateinfo_item.class` options (0 expands to all playable classes).
  static const playerCreateItemClassOptions = {
    0: FoxyGamePlayerCreateInfoMessages
        .optionsPlayerCreateItemClassOptionsValue0,
    ...playerClassOptions,
  };

  /// `playercreateinfo.race` uses ChrRaces.dbc IDs accepted by ObjectMgr.
  static const playerRaceOptions = {
    1: FoxyGamePlayerCreateInfoMessages.optionsConditionRaceFlagsValue1,
    2: FoxyGamePlayerCreateInfoMessages.optionsConditionRaceFlagsValue2,
    3: FoxyGamePlayerCreateInfoMessages.optionsConditionRaceFlagsValue4,
    4: FoxyGamePlayerCreateInfoMessages.optionsConditionRaceFlagsValue8,
    5: FoxyGamePlayerCreateInfoMessages.optionsConditionRaceFlagsValue16,
    6: FoxyGamePlayerCreateInfoMessages.optionsConditionRaceFlagsValue32,
    7: FoxyGamePlayerCreateInfoMessages.optionsConditionRaceFlagsValue64,
    8: FoxyGamePlayerCreateInfoMessages.optionsConditionRaceFlagsValue128,
    10: FoxyGamePlayerCreateInfoMessages.optionsConditionRaceFlagsValue512,
    11: FoxyGamePlayerCreateInfoMessages.optionsConditionRaceFlagsValue1024,
  };

  /// Race masks shared by the three mask-based player-create tables and
  /// SkillLineAbility.dbc.
  static const playerCreateRaceMaskFlags = [
    FlagItem(
      1,
      FoxyGamePlayerCreateInfoMessages.optionsConditionRaceFlagsValue1,
    ),
    FlagItem(
      2,
      FoxyGamePlayerCreateInfoMessages.optionsConditionRaceFlagsValue2,
    ),
    FlagItem(
      4,
      FoxyGamePlayerCreateInfoMessages.optionsConditionRaceFlagsValue4,
    ),
    FlagItem(
      8,
      FoxyGamePlayerCreateInfoMessages.optionsConditionRaceFlagsValue8,
    ),
    FlagItem(
      16,
      FoxyGamePlayerCreateInfoMessages.optionsConditionRaceFlagsValue16,
    ),
    FlagItem(
      32,
      FoxyGamePlayerCreateInfoMessages.optionsConditionRaceFlagsValue32,
    ),
    FlagItem(
      64,
      FoxyGamePlayerCreateInfoMessages.optionsConditionRaceFlagsValue64,
    ),
    FlagItem(
      128,
      FoxyGamePlayerCreateInfoMessages.optionsConditionRaceFlagsValue128,
    ),
    FlagItem(
      512,
      FoxyGamePlayerCreateInfoMessages.optionsConditionRaceFlagsValue512,
    ),
    FlagItem(
      1024,
      FoxyGamePlayerCreateInfoMessages.optionsConditionRaceFlagsValue1024,
    ),
  ];
  static const playerCreatePlayableRaceMask = 1791;
  static const playerCreatePlayableClassMask = 1535;

  /// Class masks shared by the three mask-based player-create tables and
  /// SkillLineAbility.dbc.
  static const playerCreateClassMaskFlags = [
    FlagItem(
      1,
      FoxyGamePlayerCreateInfoMessages.optionsConditionClassFlagsValue1,
    ),
    FlagItem(
      2,
      FoxyGamePlayerCreateInfoMessages.optionsConditionClassFlagsValue2,
    ),
    FlagItem(
      4,
      FoxyGamePlayerCreateInfoMessages.optionsConditionClassFlagsValue4,
    ),
    FlagItem(
      8,
      FoxyGamePlayerCreateInfoMessages.optionsConditionClassFlagsValue8,
    ),
    FlagItem(
      16,
      FoxyGamePlayerCreateInfoMessages.optionsConditionClassFlagsValue16,
    ),
    FlagItem(
      32,
      FoxyGamePlayerCreateInfoMessages.optionsConditionClassFlagsValue32,
    ),
    FlagItem(
      64,
      FoxyGamePlayerCreateInfoMessages.optionsConditionClassFlagsValue64,
    ),
    FlagItem(
      128,
      FoxyGamePlayerCreateInfoMessages.optionsConditionClassFlagsValue128,
    ),
    FlagItem(
      256,
      FoxyGamePlayerCreateInfoMessages.optionsConditionClassFlagsValue256,
    ),
    FlagItem(
      1024,
      FoxyGamePlayerCreateInfoMessages.optionsConditionClassFlagsValue1024,
    ),
  ];

  /// `playercreateinfo.class` uses ChrClasses.dbc IDs accepted by ObjectMgr.
  static const playerClassOptions = {
    1: FoxyGamePlayerCreateInfoMessages.optionsConditionClassFlagsValue1,
    2: FoxyGamePlayerCreateInfoMessages.optionsConditionClassFlagsValue2,
    3: FoxyGamePlayerCreateInfoMessages.optionsConditionClassFlagsValue4,
    4: FoxyGamePlayerCreateInfoMessages.optionsConditionClassFlagsValue8,
    5: FoxyGamePlayerCreateInfoMessages.optionsConditionClassFlagsValue16,
    6: FoxyGamePlayerCreateInfoMessages.optionsConditionClassFlagsValue32,
    7: FoxyGamePlayerCreateInfoMessages.optionsConditionClassFlagsValue64,
    8: FoxyGamePlayerCreateInfoMessages.optionsConditionClassFlagsValue128,
    9: FoxyGamePlayerCreateInfoMessages.optionsConditionClassFlagsValue256,
    11: FoxyGamePlayerCreateInfoMessages.optionsConditionClassFlagsValue1024,
  };

  /// Player.h::ActionButtonType. This is not the pet ActiveStates enum.
  static const playerActionButtonTypeOptions = {
    0x00: FoxyGamePlayerCreateInfoMessages
        .optionsConditionSourceTypeOptionsValue17,
    0x01: FoxyGamePlayerCreateInfoMessages
        .optionsPlayerActionButtonTypeOptionsValue1,
    0x20: FoxyGamePlayerCreateInfoMessages
        .optionsPlayerActionButtonTypeOptionsValue32,
    0x40: FoxyGamePlayerCreateInfoMessages
        .optionsPlayerActionButtonTypeOptionsValue64,
    0x41: FoxyGamePlayerCreateInfoMessages
        .optionsPlayerActionButtonTypeOptionsValue65,
    0x80: FoxyGamePlayerCreateInfoMessages.optionsConditionTypeOptionsValue2,
  };

  static int classBit(int playerClass) => 1 << (playerClass - 1);

  static int raceBit(int race) => 1 << (race - 1);
}
