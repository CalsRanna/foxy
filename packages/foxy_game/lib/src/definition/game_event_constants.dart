// World game_event enum definitions.
//
// Source: AzerothCore `GameEventMgr.h` and `game_event` schema.

abstract final class GameEventConstants {
  /// Event state in `game_event.world_event` (`GameEventMgr.h::GameEventState`).
  static const worldEventTypes = <int, String>{
    0: '普通事件',
    1: '世界事件（未激活）',
    2: '世界事件（条件进行中）',
    3: '世界事件（下一阶段）',
    4: '世界事件（已完成）',
    5: '内部事件',
  };

  /// Broadcast announcement setting in `game_event.announce`.
  static const announceModes = <int, String>{0: '不公告', 1: '启用公告', 2: '跟随服务端配置'};
}
