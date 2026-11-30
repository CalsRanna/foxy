// Waypoint movement enum definitions.
//
// Source: AzerothCore `WaypointMgr.h`.

abstract final class WaypointConstants {
  /// Movement types for `waypoint_data.move_type`.
  static const moveTypes = <int, String>{0: '行走', 1: '奔跑', 2: '降落', 3: '起飞'};

  /// Smooth transition toggle for `waypoint_data.smoothTransition`.
  static const smoothTransitionOptions = <int, String>{0: '否', 1: '是'};
}
