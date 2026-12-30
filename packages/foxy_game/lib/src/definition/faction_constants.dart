// Faction and FactionTemplate DBC bitmask definitions.
//
// Source: AzerothCore `SharedDefines.h` and `DBCEnums.h`.

import 'package:foxy_game/src/definition/flag_item.dart';
import 'package:foxy_i18n/message.dart';

abstract final class FactionConstants {
  /// Bitmask flags for `Faction.dbc` (`ReputationFlags0..3`).
  static const reputationFlags = <FlagItem>[
    FlagItem(0x01, FoxyConstMessages.gameFactionOptionsReputationFlagsValue1),
    FlagItem(0x02, FoxyConstMessages.gameFactionOptionsReputationFlagsValue2),
    FlagItem(
      0x04,
      FoxyConstMessages.gameFactionOptionsAchievementFlagOptionsValue2,
    ),
    FlagItem(0x08, FoxyConstMessages.gameFactionOptionsReputationFlagsValue8),
    FlagItem(0x10, FoxyConstMessages.gameFactionOptionsReputationFlagsValue16),
    FlagItem(0x20, FoxyConstMessages.gameFactionOptionsReputationFlagsValue32),
    FlagItem(0x40, FoxyConstMessages.gameFactionOptionsReputationFlagsValue64),
    FlagItem(
      0x80,
      FoxyConstMessages.gameFactionOptionsNpcFlagOptionsValue16777216,
    ),
  ];

  /// Group bitmask for `FactionTemplate.dbc` (`FactionGroup`, `FriendGroup`,
  /// `EnemyGroup`).
  static const factionMasks = <FlagItem>[
    FlagItem(
      0x01,
      FoxyConstMessages.gameFactionOptionsConditionObjectTypeMaskFlagsValue16,
    ),
    FlagItem(
      0x02,
      FoxyConstMessages.gameFactionOptionsAchievementFactionOptionsValue1,
    ),
    FlagItem(
      0x04,
      FoxyConstMessages.gameFactionOptionsAchievementFactionOptionsValue0,
    ),
    FlagItem(0x08, FoxyConstMessages.gameFactionOptionsFactionMasksValue8),
  ];

  /// Behavior flags for `FactionTemplate.dbc` (`Flags`).
  static const factionTemplateFlags = <FlagItem>[
    FlagItem(
      0x0001,
      FoxyConstMessages.gameFactionOptionsFactionTemplateFlagsValue1,
    ),
    FlagItem(
      0x0002,
      FoxyConstMessages.gameFactionOptionsFactionTemplateFlagsValue2,
    ),
    FlagItem(
      0x0004,
      FoxyConstMessages.gameFactionOptionsFactionTemplateFlagsValue4,
    ),
    FlagItem(
      0x0008,
      FoxyConstMessages.gameFactionOptionsFactionTemplateFlagsValue8,
    ),
    FlagItem(
      0x0010,
      FoxyConstMessages.gameFactionOptionsFactionTemplateFlagsValue16,
    ),
    FlagItem(
      0x0020,
      FoxyConstMessages.gameFactionOptionsFactionTemplateFlagsValue32,
    ),
    FlagItem(
      0x0040,
      FoxyConstMessages.gameFactionOptionsFactionTemplateFlagsValue64,
    ),
    FlagItem(
      0x0080,
      FoxyConstMessages.gameFactionOptionsFactionTemplateFlagsValue128,
    ),
    FlagItem(
      0x0100,
      FoxyConstMessages.gameFactionOptionsFactionTemplateFlagsValue256,
    ),
    FlagItem(
      0x0200,
      FoxyConstMessages.gameFactionOptionsFactionTemplateFlagsValue512,
    ),
    FlagItem(
      0x0400,
      FoxyConstMessages.gameFactionOptionsFactionTemplateFlagsValue1024,
    ),
    FlagItem(
      0x0800,
      FoxyConstMessages.gameFactionOptionsFactionTemplateFlagsValue2048,
    ),
    FlagItem(
      0x1000,
      FoxyConstMessages.gameFactionOptionsFactionTemplateFlagsValue4096,
    ),
    FlagItem(
      0x2000,
      FoxyConstMessages.gameFactionOptionsFactionTemplateFlagsValue8192,
    ),
  ];
}
