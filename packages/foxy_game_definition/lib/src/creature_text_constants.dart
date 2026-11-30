// Creature text enum constant definitions.
//
// Source: AzerothCore `SharedDefines.h` (`ChatMsg`) and
// `CreatureTextMgr.h` (`TextRange`).

abstract final class CreatureTextConstants {
  /// Monster and raid boss chat types used in `creature_text.Type`.
  static const chatTypes = <int, String>{
    12: '说话（生物）',
    13: '小队（生物）',
    14: '喊叫（生物）',
    15: '悄悄话（生物）',
    16: '表情（生物）',
    41: '团队首领表情',
    42: '团队首领悄悄话',
  };

  /// Broadcast distance range used in `creature_text.TextRange`.
  static const textRanges = <int, String>{
    0: '普通范围',
    1: '当前子区域',
    2: '当前区域',
    3: '整个地图',
    4: '整个世界',
  };
}
