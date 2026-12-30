import 'package:foxy_game/src/definition/player_create_info_constants.dart';
import 'package:foxy_i18n/message.dart';

/// AzerothCore 3.3.5a trainer type and requirement definitions.
abstract final class TrainerConstants {
  /// `trainer.Type` enum values (`enum TrainerType` in AzerothCore).
  static const trainerTypeOptions = <int, FoxyMessage>{
    0: FoxyGameTrainerMessages.optionsTrainerTypeOptionsValue0,
    1: FoxyGameTrainerMessages.optionsTrainerTypeOptionsValue1,
    2: FoxyGameTrainerMessages.optionsTrainerTypeOptionsValue2,
    3: FoxyGameTrainerMessages.optionsTrainerTypeOptionsValue3,
  };

  /// Options for `trainer.Requirement` when `Type` requires a player class.
  static const trainerClassRequirementOptions = <int, FoxyMessage>{
    0: FoxyGameTrainerMessages.optionsConditionErrorTypeOptionsValue0,
    ...PlayerCreateInfoConstants.playerClassOptions,
  };

  /// Options for `trainer.Requirement` when `Type` requires a player race.
  static const trainerRaceRequirementOptions = <int, FoxyMessage>{
    0: FoxyGameTrainerMessages.optionsConditionErrorTypeOptionsValue0,
    ...PlayerCreateInfoConstants.playerRaceOptions,
  };

  /// Human-readable label for `trainer.Requirement` given `trainer.Type`.
  static FoxyMessage requirementLabel(int type) => switch (type) {
    0 || 3 => FoxyGameTrainerMessages.fieldsProfessionalRequirements,
    1 => FoxyGameTrainerMessages.fieldsEthnicRequirements,
    2 => FoxyGameTrainerMessages.fieldsPremeditation,
    _ => FoxyGameTrainerMessages.fieldsLearningRequirements,
  };

  /// Formats `trainer.Requirement` when it maps to a known enum value.
  static FoxyMessage requirementValueLabel(int type, int requirement) {
    if (requirement <= 0) return const FoxyMessage.literal('-');
    return switch (type) {
      0 || 3 =>
        PlayerCreateInfoConstants.playerClassOptions[requirement] ??
            FoxyMessage.literal(requirement.toString()),
      1 =>
        PlayerCreateInfoConstants.playerRaceOptions[requirement] ??
            FoxyMessage.literal(requirement.toString()),
      _ => FoxyMessage.literal(requirement.toString()),
    };
  }
}
