// Waypoint movement enum definitions.
//
// Source: AzerothCore `WaypointMgr.h`.

import 'package:foxy_game/game_defaults.dart';

abstract final class WaypointConstants {
  /// Movement types for `waypoint_data.move_type`.
  static const moveTypes = <int, String>{
    0: GameDefaults.definitionsWaypointConstantsMoveTypesValue0,
    1: GameDefaults.definitionsCreatureEnumsCreatureGroundMovementOptionsValue1,
    2: GameDefaults.definitionsWaypointConstantsMoveTypesValue2,
    3: GameDefaults.definitionsWaypointConstantsMoveTypesValue3,
  };

  /// Smooth transition toggle for `waypoint_data.smoothTransition`.
  static const smoothTransitionOptions = <int, String>{
    0: GameDefaults
        .definitionsConditionValueConfigConditionBooleanOptionsValue0,
    1: GameDefaults
        .definitionsConditionValueConfigConditionBooleanOptionsValue1,
  };
}
