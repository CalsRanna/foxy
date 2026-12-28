// World game_event enum definitions.
//
// Source: AzerothCore `GameEventMgr.h` and `game_event` schema.

import 'package:foxy_game/game_defaults.dart';

abstract final class GameEventConstants {
  /// Event state in `game_event.world_event` (`GameEventMgr.h::GameEventState`).
  static const worldEventTypes = <int, String>{
    0: GameDefaults.definitionsGameEventConstantsWorldEventTypesValue0,
    1: GameDefaults.definitionsGameEventConstantsWorldEventTypesValue1,
    2: GameDefaults.definitionsGameEventConstantsWorldEventTypesValue2,
    3: GameDefaults.definitionsGameEventConstantsWorldEventTypesValue3,
    4: GameDefaults.definitionsGameEventConstantsWorldEventTypesValue4,
    5: GameDefaults
        .definitionsAchievementConstantsAchievementCriteriaTimedTypeOptionsValue1,
  };

  /// Broadcast announcement setting in `game_event.announce`.
  static const announceModes = <int, String>{
    0: GameDefaults.definitionsGameEventConstantsAnnounceModesValue0,
    1: GameDefaults.definitionsGameEventConstantsAnnounceModesValue1,
    2: GameDefaults.definitionsGameEventConstantsAnnounceModesValue2,
  };
}
