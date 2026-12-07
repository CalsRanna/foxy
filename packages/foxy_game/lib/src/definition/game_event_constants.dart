// World game_event enum definitions.
//
// Source: AzerothCore `GameEventMgr.h` and `game_event` schema.

abstract final class GameEventConstants {
  /// Event category in `game_event.world_event`.
  static const worldEventTypes = <int, String>{0: '普通事件', 1: '世界事件（条件推进）'};

  /// Broadcast announcement setting in `game_event.announce`.
  static const announceModes = <int, String>{0: '不公告', 1: '启用公告', 2: '跟随服务端配置'};
}
