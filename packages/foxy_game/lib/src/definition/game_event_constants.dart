// World game_event enum definitions.
//
// Source: AzerothCore `GameEventMgr.h` and `game_event` schema.

import 'package:foxy_i18n/message.dart';

abstract final class GameEventConstants {
  /// Event state in `game_event.world_event` (`GameEventMgr.h::GameEventState`).
  static const worldEventTypes = <int, FoxyMessage>{
    0: FoxyConstMessages.gameGameEventOptionsWorldEventTypesValue0,
    1: FoxyConstMessages.gameGameEventOptionsWorldEventTypesValue1,
    2: FoxyConstMessages.gameGameEventOptionsWorldEventTypesValue2,
    3: FoxyConstMessages.gameGameEventOptionsWorldEventTypesValue3,
    4: FoxyConstMessages.gameGameEventOptionsWorldEventTypesValue4,
    5: FoxyConstMessages
        .gameGameEventOptionsAchievementCriteriaTimedTypeOptionsValue1,
  };

  /// Broadcast announcement setting in `game_event.announce`.
  static const announceModes = <int, FoxyMessage>{
    0: FoxyConstMessages.gameGameEventOptionsAnnounceModesValue0,
    1: FoxyConstMessages.gameGameEventOptionsAnnounceModesValue1,
    2: FoxyConstMessages.gameGameEventOptionsAnnounceModesValue2,
  };
}
