import 'package:foxy_game/src/definition/player_create_info_constants.dart';

/// AzerothCore 3.3.5a trainer type and requirement definitions.
abstract final class TrainerConstants {
  /// `trainer.Type` enum values (`enum TrainerType` in AzerothCore).
  static const trainerTypeOptions = <int, String>{
    0: '职业训练师',
    1: '坐骑训练师',
    2: '专业技能训练师',
    3: '宠物训练师',
  };

  /// Options for `trainer.Requirement` when `Type` requires a player class.
  static const trainerClassRequirementOptions = <int, String>{
    0: '无',
    ...PlayerCreateInfoConstants.playerClassOptions,
  };

  /// Options for `trainer.Requirement` when `Type` requires a player race.
  static const trainerRaceRequirementOptions = <int, String>{
    0: '无',
    ...PlayerCreateInfoConstants.playerRaceOptions,
  };

  /// Human-readable label for `trainer.Requirement` given `trainer.Type`.
  static String requirementLabel(int type) => switch (type) {
    0 || 3 => '职业要求',
    1 => '种族要求',
    2 => '前置法术',
    _ => '学习要求',
  };

  /// Formats `trainer.Requirement` when it maps to a known enum value.
  static String requirementValueLabel(int type, int requirement) {
    if (requirement <= 0) return '-';
    return switch (type) {
      0 || 3 =>
        PlayerCreateInfoConstants.playerClassOptions[requirement] ??
            requirement.toString(),
      1 =>
        PlayerCreateInfoConstants.playerRaceOptions[requirement] ??
            requirement.toString(),
      _ => requirement.toString(),
    };
  }
}
