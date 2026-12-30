// Waypoint movement enum definitions.
//
// Source: AzerothCore `WaypointMgr.h`.

import 'package:foxy_i18n/message.dart';

abstract final class WaypointConstants {
  /// Movement types for `waypoint_data.move_type`.
  static const moveTypes = <int, FoxyMessage>{
    0: FoxyConstMessages.gameWaypointOptionsMoveTypesValue0,
    1: FoxyConstMessages.gameWaypointOptionsCreatureGroundMovementOptionsValue1,
    2: FoxyConstMessages.gameWaypointOptionsMoveTypesValue2,
    3: FoxyConstMessages.gameWaypointOptionsMoveTypesValue3,
  };

  /// Smooth transition toggle for `waypoint_data.smoothTransition`.
  static const smoothTransitionOptions = <int, FoxyMessage>{
    0: FoxyConstMessages.gameWaypointOptionsConditionBooleanOptionsValue0,
    1: FoxyConstMessages.gameWaypointOptionsConditionBooleanOptionsValue1,
  };
}
