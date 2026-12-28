import 'package:foxy_game/game_defaults.dart';
import 'package:foxy_game/src/definition/player_create_info_constants.dart';

/// AzerothCore 3.3.5a trainer type and requirement definitions.
abstract final class TrainerConstants {
  /// `trainer.Type` enum values (`enum TrainerType` in AzerothCore).
  static const trainerTypeOptions = <int, String>{
    0: GameDefaults.definitionsCreatureEnumsTrainerTypeOptionsValue0,
    1: GameDefaults.definitionsCreatureEnumsTrainerTypeOptionsValue1,
    2: GameDefaults.definitionsTrainerConstantsTrainerTypeOptionsValue2,
    3: GameDefaults.definitionsCreatureEnumsTrainerTypeOptionsValue3,
  };

  /// Options for `trainer.Requirement` when `Type` requires a player class.
  static const trainerClassRequirementOptions = <int, String>{
    0: GameDefaults
        .definitionsConditionErrorTypesConditionErrorTypeOptionsValue0,
    ...PlayerCreateInfoConstants.playerClassOptions,
  };

  /// Options for `trainer.Requirement` when `Type` requires a player race.
  static const trainerRaceRequirementOptions = <int, String>{
    0: GameDefaults
        .definitionsConditionErrorTypesConditionErrorTypeOptionsValue0,
    ...PlayerCreateInfoConstants.playerRaceOptions,
  };

  /// Human-readable label for `trainer.Requirement` given `trainer.Type`.
  static String requirementLabel(int type) => switch (type) {
    0 || 3 => GameDefaults.definitionsTrainerConstantsProfessionalRequirements,
    1 => GameDefaults.definitionsTrainerConstantsEthnicRequirements,
    2 => GameDefaults.definitionsTrainerConstantsPremeditation,
    _ => GameDefaults.definitionsTrainerConstantsLearningRequirements,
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
