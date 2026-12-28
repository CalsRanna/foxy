import 'package:foxy_game/game_defaults.dart';
import 'package:foxy_game/src/definition/flag_item.dart';

abstract final class PlayerCreateInfoConstants {
  /// `playercreateinfo_item.race` options (0 expands to all playable races).
  static const playerCreateItemRaceOptions = {
    0: GameDefaults
        .definitionsPlayerCreateInfoConstantsPlayerCreateItemRaceOptionsValue0,
    ...playerRaceOptions,
  };

  /// `playercreateinfo_item.class` options (0 expands to all playable classes).
  static const playerCreateItemClassOptions = {
    0: GameDefaults
        .definitionsPlayerCreateInfoConstantsPlayerCreateItemClassOptionsValue0,
    ...playerClassOptions,
  };

  /// `playercreateinfo.race` uses ChrRaces.dbc IDs accepted by ObjectMgr.
  static const playerRaceOptions = {
    1: GameDefaults.definitionsConditionValueConfigConditionRaceFlagsValue1,
    2: GameDefaults.definitionsConditionValueConfigConditionRaceFlagsValue2,
    3: GameDefaults.definitionsConditionValueConfigConditionRaceFlagsValue4,
    4: GameDefaults.definitionsConditionValueConfigConditionRaceFlagsValue8,
    5: GameDefaults.definitionsConditionValueConfigConditionRaceFlagsValue16,
    6: GameDefaults.definitionsConditionValueConfigConditionRaceFlagsValue32,
    7: GameDefaults.definitionsConditionValueConfigConditionRaceFlagsValue64,
    8: GameDefaults.definitionsConditionValueConfigConditionRaceFlagsValue128,
    10: GameDefaults.definitionsConditionValueConfigConditionRaceFlagsValue512,
    11: GameDefaults.definitionsConditionValueConfigConditionRaceFlagsValue1024,
  };

  /// Race masks shared by the three mask-based player-create tables and
  /// SkillLineAbility.dbc.
  static const playerCreateRaceMaskFlags = [
    FlagItem(
      1,
      GameDefaults.definitionsConditionValueConfigConditionRaceFlagsValue1,
    ),
    FlagItem(
      2,
      GameDefaults.definitionsConditionValueConfigConditionRaceFlagsValue2,
    ),
    FlagItem(
      4,
      GameDefaults.definitionsConditionValueConfigConditionRaceFlagsValue4,
    ),
    FlagItem(
      8,
      GameDefaults.definitionsConditionValueConfigConditionRaceFlagsValue8,
    ),
    FlagItem(
      16,
      GameDefaults.definitionsConditionValueConfigConditionRaceFlagsValue16,
    ),
    FlagItem(
      32,
      GameDefaults.definitionsConditionValueConfigConditionRaceFlagsValue32,
    ),
    FlagItem(
      64,
      GameDefaults.definitionsConditionValueConfigConditionRaceFlagsValue64,
    ),
    FlagItem(
      128,
      GameDefaults.definitionsConditionValueConfigConditionRaceFlagsValue128,
    ),
    FlagItem(
      512,
      GameDefaults.definitionsConditionValueConfigConditionRaceFlagsValue512,
    ),
    FlagItem(
      1024,
      GameDefaults.definitionsConditionValueConfigConditionRaceFlagsValue1024,
    ),
  ];
  static const playerCreatePlayableRaceMask = 1791;
  static const playerCreatePlayableClassMask = 1535;

  /// Class masks shared by the three mask-based player-create tables and
  /// SkillLineAbility.dbc.
  static const playerCreateClassMaskFlags = [
    FlagItem(
      1,
      GameDefaults.definitionsConditionValueConfigConditionClassFlagsValue1,
    ),
    FlagItem(
      2,
      GameDefaults.definitionsConditionValueConfigConditionClassFlagsValue2,
    ),
    FlagItem(
      4,
      GameDefaults.definitionsConditionValueConfigConditionClassFlagsValue4,
    ),
    FlagItem(
      8,
      GameDefaults.definitionsConditionValueConfigConditionClassFlagsValue8,
    ),
    FlagItem(
      16,
      GameDefaults.definitionsConditionValueConfigConditionClassFlagsValue16,
    ),
    FlagItem(
      32,
      GameDefaults.definitionsConditionValueConfigConditionClassFlagsValue32,
    ),
    FlagItem(
      64,
      GameDefaults.definitionsConditionValueConfigConditionClassFlagsValue64,
    ),
    FlagItem(
      128,
      GameDefaults.definitionsConditionValueConfigConditionClassFlagsValue128,
    ),
    FlagItem(
      256,
      GameDefaults.definitionsConditionValueConfigConditionClassFlagsValue256,
    ),
    FlagItem(
      1024,
      GameDefaults.definitionsConditionValueConfigConditionClassFlagsValue1024,
    ),
  ];

  /// `playercreateinfo.class` uses ChrClasses.dbc IDs accepted by ObjectMgr.
  static const playerClassOptions = {
    1: GameDefaults.definitionsConditionValueConfigConditionClassFlagsValue1,
    2: GameDefaults.definitionsConditionValueConfigConditionClassFlagsValue2,
    3: GameDefaults.definitionsConditionValueConfigConditionClassFlagsValue4,
    4: GameDefaults.definitionsConditionValueConfigConditionClassFlagsValue8,
    5: GameDefaults.definitionsConditionValueConfigConditionClassFlagsValue16,
    6: GameDefaults.definitionsConditionValueConfigConditionClassFlagsValue32,
    7: GameDefaults.definitionsConditionValueConfigConditionClassFlagsValue64,
    8: GameDefaults.definitionsConditionValueConfigConditionClassFlagsValue128,
    9: GameDefaults.definitionsConditionValueConfigConditionClassFlagsValue256,
    11: GameDefaults
        .definitionsConditionValueConfigConditionClassFlagsValue1024,
  };

  /// Player.h::ActionButtonType. This is not the pet ActiveStates enum.
  static const playerActionButtonTypeOptions = {
    0x00: GameDefaults
        .definitionsConditionSourceTypesConditionSourceTypeOptionsValue17,
    0x01: GameDefaults
        .definitionsPlayerCreateInfoConstantsPlayerActionButtonTypeOptionsValue1,
    0x20: GameDefaults
        .definitionsPlayerCreateInfoConstantsPlayerActionButtonTypeOptionsValue32,
    0x40: GameDefaults
        .definitionsPlayerCreateInfoConstantsPlayerActionButtonTypeOptionsValue64,
    0x41: GameDefaults
        .definitionsPlayerCreateInfoConstantsPlayerActionButtonTypeOptionsValue65,
    0x80: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue2,
  };

  static int classBit(int playerClass) => 1 << (playerClass - 1);

  static int raceBit(int race) => 1 << (race - 1);
}
