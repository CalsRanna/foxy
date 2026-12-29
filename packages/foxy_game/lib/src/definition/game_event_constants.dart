// World game_event enum definitions.
//
// Source: AzerothCore `GameEventMgr.h` and `game_event` schema.

import 'package:foxy_i18n/message.dart';

abstract final class GameEventConstants {
  /// Event state in `game_event.world_event` (`GameEventMgr.h::GameEventState`).
  static const worldEventTypes = <int, FoxyMessage>{
    0: FoxyMsg.gameGameEventOptionsWorldEventTypesValue0,
    1: FoxyMsg.gameGameEventOptionsWorldEventTypesValue1,
    2: FoxyMsg.gameGameEventOptionsWorldEventTypesValue2,
    3: FoxyMsg.gameGameEventOptionsWorldEventTypesValue3,
    4: FoxyMsg.gameGameEventOptionsWorldEventTypesValue4,
    5: FoxyMsg.gameGameEventOptionsAchievementCriteriaTimedTypeOptionsValue1,
  };

  /// Broadcast announcement setting in `game_event.announce`.
  static const announceModes = <int, FoxyMessage>{
    0: FoxyMsg.gameGameEventOptionsAnnounceModesValue0,
    1: FoxyMsg.gameGameEventOptionsAnnounceModesValue1,
    2: FoxyMsg.gameGameEventOptionsAnnounceModesValue2,
  };
}
