// World game_event enum definitions.
//
// Source: AzerothCore `GameEventMgr.h` and `game_event` schema.

import 'package:foxy_i18n/message.dart';

abstract final class GameEventConstants {
  /// Event state in `game_event.world_event` (`GameEventMgr.h::GameEventState`).
  static const worldEventTypes = <int, FoxyMessage>{
    0: FoxyGameGameEventMessages.optionsWorldEventTypesValue0,
    1: FoxyGameGameEventMessages.optionsWorldEventTypesValue1,
    2: FoxyGameGameEventMessages.optionsWorldEventTypesValue2,
    3: FoxyGameGameEventMessages.optionsWorldEventTypesValue3,
    4: FoxyGameGameEventMessages.optionsWorldEventTypesValue4,
    5: FoxyGameGameEventMessages
        .optionsAchievementCriteriaTimedTypeOptionsValue1,
  };

  /// Broadcast announcement setting in `game_event.announce`.
  static const announceModes = <int, FoxyMessage>{
    0: FoxyGameGameEventMessages.optionsAnnounceModesValue0,
    1: FoxyGameGameEventMessages.optionsAnnounceModesValue1,
    2: FoxyGameGameEventMessages.optionsAnnounceModesValue2,
  };
}
