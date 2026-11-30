// Faction and FactionTemplate DBC bitmask definitions.
//
// Source: AzerothCore `SharedDefines.h` and `DBCEnums.h`.

import 'package:foxy_game_definition/src/flag_item.dart';

abstract final class FactionConstants {
  /// Bitmask flags for `Faction.dbc` (`ReputationFlags0..3`).
  static const reputationFlags = <FlagItem>[
    FlagItem(0x01, '可见'),
    FlagItem(0x02, '处于交战'),
    FlagItem(0x04, '隐藏'),
    FlagItem(0x08, '强制不可见'),
    FlagItem(0x10, '强制和平'),
    FlagItem(0x20, '停用'),
    FlagItem(0x40, '敌对竞争'),
    FlagItem(0x80, '特殊'),
  ];

  /// Group bitmask for `FactionTemplate.dbc` (`FactionGroup`, `FriendGroup`,
  /// `EnemyGroup`).
  static const factionMasks = <FlagItem>[
    FlagItem(0x01, '玩家'),
    FlagItem(0x02, '联盟'),
    FlagItem(0x04, '部落'),
    FlagItem(0x08, '怪物'),
  ];

  /// Behavior flags for `FactionTemplate.dbc` (`Flags`).
  static const factionTemplateFlags = <FlagItem>[
    FlagItem(0x0001, '响应呼救'),
    FlagItem(0x0002, '低优先级敌对广播'),
    FlagItem(0x0004, '中优先级敌对广播'),
    FlagItem(0x0008, '高优先级敌对广播'),
    FlagItem(0x0010, '低优先级搜敌'),
    FlagItem(0x0020, '中优先级搜敌'),
    FlagItem(0x0040, '高优先级搜敌'),
    FlagItem(0x0080, '低优先级搜友'),
    FlagItem(0x0100, '中优先级搜友'),
    FlagItem(0x0200, '高优先级搜友'),
    FlagItem(0x0400, '逃离呼救'),
    FlagItem(0x0800, 'PvP / 协助玩家'),
    FlagItem(0x1000, '争夺区卫兵'),
    FlagItem(0x2000, '默认敌对'),
  ];
}
