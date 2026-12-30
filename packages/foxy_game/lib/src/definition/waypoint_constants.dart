// Waypoint movement enum definitions.
//
// Source: AzerothCore `WaypointMgr.h`.

import 'package:foxy_i18n/message.dart';

abstract final class WaypointConstants {
  /// Movement types for `waypoint_data.move_type`.
  static const moveTypes = <int, FoxyMessage>{
    0: FoxyGameWaypointMessages.optionsMoveTypesValue0,
    1: FoxyGameWaypointMessages.optionsCreatureGroundMovementOptionsValue1,
    2: FoxyGameWaypointMessages.optionsMoveTypesValue2,
    3: FoxyGameWaypointMessages.optionsMoveTypesValue3,
  };

  /// Smooth transition toggle for `waypoint_data.smoothTransition`.
  static const smoothTransitionOptions = <int, FoxyMessage>{
    0: FoxyGameWaypointMessages.optionsConditionBooleanOptionsValue0,
    1: FoxyGameWaypointMessages.optionsConditionBooleanOptionsValue1,
  };
}
