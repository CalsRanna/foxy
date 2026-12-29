// Waypoint movement enum definitions.
//
// Source: AzerothCore `WaypointMgr.h`.

import 'package:foxy_i18n/message.dart';

abstract final class WaypointConstants {
  /// Movement types for `waypoint_data.move_type`.
  static const moveTypes = <int, FoxyMessage>{
    0: FoxyMsg.gameWaypointOptionsMoveTypesValue0,
    1: FoxyMsg.gameWaypointOptionsCreatureGroundMovementOptionsValue1,
    2: FoxyMsg.gameWaypointOptionsMoveTypesValue2,
    3: FoxyMsg.gameWaypointOptionsMoveTypesValue3,
  };

  /// Smooth transition toggle for `waypoint_data.smoothTransition`.
  static const smoothTransitionOptions = <int, FoxyMessage>{
    0: FoxyMsg.gameWaypointOptionsConditionBooleanOptionsValue0,
    1: FoxyMsg.gameWaypointOptionsConditionBooleanOptionsValue1,
  };
}
