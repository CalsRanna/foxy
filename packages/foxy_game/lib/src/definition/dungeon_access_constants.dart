import 'package:foxy_game/game_defaults.dart';

/// ObjectMgr::LoadAccessRequirements and TeamId in SharedDefines.h.
abstract final class DungeonAccessConstants {
  static const requirementTypes = {
    0: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue17,
    1: GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue2,
    2: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue2,
  };
  static const factions = {
    0: GameDefaults
        .definitionsAchievementConstantsAchievementFactionOptionsValue1,
    1: GameDefaults
        .definitionsAchievementConstantsAchievementFactionOptionsValue0,
    2: GameDefaults
        .definitionsAchievementConstantsAchievementFactionOptionsMinus1,
  };
}
