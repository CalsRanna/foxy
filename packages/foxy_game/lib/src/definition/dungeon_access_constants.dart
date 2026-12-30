import 'package:foxy_i18n/message.dart';

/// ObjectMgr::LoadAccessRequirements and TeamId in SharedDefines.h.
abstract final class DungeonAccessConstants {
  static const requirementTypes = {
    0: FoxyConstMessages.gameDungeonAccessOptionsConditionTypeOptionsValue17,
    1: FoxyConstMessages.gameDungeonAccessOptionsNpcFlagOptionsValue2,
    2: FoxyConstMessages.gameDungeonAccessOptionsConditionTypeOptionsValue2,
  };
  static const factions = {
    0: FoxyConstMessages
        .gameDungeonAccessOptionsAchievementFactionOptionsValue1,
    1: FoxyConstMessages
        .gameDungeonAccessOptionsAchievementFactionOptionsValue0,
    2: FoxyConstMessages
        .gameDungeonAccessOptionsAchievementFactionOptionsMinus1,
  };
}
