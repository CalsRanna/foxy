import 'package:foxy_i18n/message.dart';

/// ObjectMgr::LoadAccessRequirements and TeamId in SharedDefines.h.
abstract final class DungeonAccessConstants {
  static const requirementTypes = {
    0: FoxyMsg.gameDungeonAccessOptionsConditionTypeOptionsValue17,
    1: FoxyMsg.gameDungeonAccessOptionsNpcFlagOptionsValue2,
    2: FoxyMsg.gameDungeonAccessOptionsConditionTypeOptionsValue2,
  };
  static const factions = {
    0: FoxyMsg.gameDungeonAccessOptionsAchievementFactionOptionsValue1,
    1: FoxyMsg.gameDungeonAccessOptionsAchievementFactionOptionsValue0,
    2: FoxyMsg.gameDungeonAccessOptionsAchievementFactionOptionsMinus1,
  };
}
