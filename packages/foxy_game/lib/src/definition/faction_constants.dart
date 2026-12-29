// Faction and FactionTemplate DBC bitmask definitions.
//
// Source: AzerothCore `SharedDefines.h` and `DBCEnums.h`.

import 'package:foxy_game/src/definition/flag_item.dart';
import 'package:foxy_i18n/message.dart';

abstract final class FactionConstants {
  /// Bitmask flags for `Faction.dbc` (`ReputationFlags0..3`).
  static const reputationFlags = <FlagItem>[
    FlagItem(0x01, FoxyMsg.gameFactionOptionsReputationFlagsValue1),
    FlagItem(0x02, FoxyMsg.gameFactionOptionsReputationFlagsValue2),
    FlagItem(0x04, FoxyMsg.gameFactionOptionsAchievementFlagOptionsValue2),
    FlagItem(0x08, FoxyMsg.gameFactionOptionsReputationFlagsValue8),
    FlagItem(0x10, FoxyMsg.gameFactionOptionsReputationFlagsValue16),
    FlagItem(0x20, FoxyMsg.gameFactionOptionsReputationFlagsValue32),
    FlagItem(0x40, FoxyMsg.gameFactionOptionsReputationFlagsValue64),
    FlagItem(0x80, FoxyMsg.gameFactionOptionsNpcFlagOptionsValue16777216),
  ];

  /// Group bitmask for `FactionTemplate.dbc` (`FactionGroup`, `FriendGroup`,
  /// `EnemyGroup`).
  static const factionMasks = <FlagItem>[
    FlagItem(
      0x01,
      FoxyMsg.gameFactionOptionsConditionObjectTypeMaskFlagsValue16,
    ),
    FlagItem(0x02, FoxyMsg.gameFactionOptionsAchievementFactionOptionsValue1),
    FlagItem(0x04, FoxyMsg.gameFactionOptionsAchievementFactionOptionsValue0),
    FlagItem(0x08, FoxyMsg.gameFactionOptionsFactionMasksValue8),
  ];

  /// Behavior flags for `FactionTemplate.dbc` (`Flags`).
  static const factionTemplateFlags = <FlagItem>[
    FlagItem(0x0001, FoxyMsg.gameFactionOptionsFactionTemplateFlagsValue1),
    FlagItem(0x0002, FoxyMsg.gameFactionOptionsFactionTemplateFlagsValue2),
    FlagItem(0x0004, FoxyMsg.gameFactionOptionsFactionTemplateFlagsValue4),
    FlagItem(0x0008, FoxyMsg.gameFactionOptionsFactionTemplateFlagsValue8),
    FlagItem(0x0010, FoxyMsg.gameFactionOptionsFactionTemplateFlagsValue16),
    FlagItem(0x0020, FoxyMsg.gameFactionOptionsFactionTemplateFlagsValue32),
    FlagItem(0x0040, FoxyMsg.gameFactionOptionsFactionTemplateFlagsValue64),
    FlagItem(0x0080, FoxyMsg.gameFactionOptionsFactionTemplateFlagsValue128),
    FlagItem(0x0100, FoxyMsg.gameFactionOptionsFactionTemplateFlagsValue256),
    FlagItem(0x0200, FoxyMsg.gameFactionOptionsFactionTemplateFlagsValue512),
    FlagItem(0x0400, FoxyMsg.gameFactionOptionsFactionTemplateFlagsValue1024),
    FlagItem(0x0800, FoxyMsg.gameFactionOptionsFactionTemplateFlagsValue2048),
    FlagItem(0x1000, FoxyMsg.gameFactionOptionsFactionTemplateFlagsValue4096),
    FlagItem(0x2000, FoxyMsg.gameFactionOptionsFactionTemplateFlagsValue8192),
  ];
}
