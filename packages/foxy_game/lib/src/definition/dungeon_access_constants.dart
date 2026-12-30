import 'package:foxy_i18n/message.dart';

/// ObjectMgr::LoadAccessRequirements and TeamId in SharedDefines.h.
abstract final class DungeonAccessConstants {
  static const requirementTypes = {
    0: FoxyGameDungeonAccessMessages.optionsConditionTypeOptionsValue17,
    1: FoxyGameDungeonAccessMessages.optionsRequirementTypesValue1,
    2: FoxyGameDungeonAccessMessages.optionsConditionTypeOptionsValue2,
  };
  static const factions = {
    0: FoxyGameDungeonAccessMessages.optionsAchievementFactionOptionsValue1,
    1: FoxyGameDungeonAccessMessages.optionsAchievementFactionOptionsValue0,
    2: FoxyGameDungeonAccessMessages.optionsAchievementFactionOptionsMinus1,
  };
}
