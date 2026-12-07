// DisableMgr enum and bitmask definitions.
//
// Source: AzerothCore `DisableMgr.h`.

import 'package:foxy_game/src/definition/flag_item.dart';

abstract final class DisableConstants {
  /// Target domain of a row in `disables.sourceType`.
  static const sourceTypes = <int, String>{
    0: '法术',
    1: '任务',
    2: '地图',
    3: '战场',
    4: '成就条件',
    5: '户外 PVP',
    6: 'VMAP',
    7: '游戏对象视线（GO_LOS）',
    8: '随机副本（LFG 地图）',
    9: '游戏事件',
    10: '掉落物品',
  };

  /// Bitmask options for `disables.flags` when `sourceType == 0` (Spell).
  static const spellFlagOptions = <FlagItem>[
    FlagItem(0x01, '禁用玩家施放'),
    FlagItem(0x02, '禁用生物施放'),
    FlagItem(0x04, '禁用宠物施放'),
    FlagItem(0x08, '彻底禁用（废弃法术）'),
    FlagItem(0x10, '指定地图禁用'),
    FlagItem(0x20, '指定区域禁用'),
    FlagItem(0x40, '禁用视线检测（LOS）'),
  ];

  /// Bitmask options for `disables.flags` when `sourceType == 2` (Map).
  static const mapFlagOptions = <FlagItem>[
    FlagItem(0x01, '普通难度（5人/10人）'),
    FlagItem(0x02, '英雄5人 / 普通25人'),
    FlagItem(0x04, '英雄10人'),
    FlagItem(0x08, '英雄25人'),
  ];

  /// Bitmask options for `disables.flags` when `sourceType == 6` (VMAP).
  static const vmapFlagOptions = <FlagItem>[
    FlagItem(0x01, '禁用区域标志'),
    FlagItem(0x02, '禁用高度计算'),
    FlagItem(0x04, '禁用视线检测（LOS）'),
    FlagItem(0x08, '禁用液体状态'),
  ];

  /// Returns flag definitions for [sourceType], or an empty list when flags
  /// have no bitmask semantics for that source type.
  static List<FlagItem> flagsForSourceType(int sourceType) =>
      switch (sourceType) {
        0 => spellFlagOptions,
        2 || 8 => mapFlagOptions,
        6 => vmapFlagOptions,
        _ => const [],
      };
}
