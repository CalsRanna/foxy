// Faction and FactionTemplate DBC bitmask definitions.
//
// Source: AzerothCore `SharedDefines.h` and `DBCEnums.h`.

import 'package:foxy_game/game_defaults.dart';
import 'package:foxy_game/src/definition/flag_item.dart';

abstract final class FactionConstants {
  /// Bitmask flags for `Faction.dbc` (`ReputationFlags0..3`).
  static const reputationFlags = <FlagItem>[
    FlagItem(
      0x01,
      GameDefaults.definitionsFactionConstantsReputationFlagsValue1,
    ),
    FlagItem(
      0x02,
      GameDefaults.definitionsFactionConstantsReputationFlagsValue2,
    ),
    FlagItem(
      0x04,
      GameDefaults.definitionsAchievementConstantsAchievementFlagOptionsValue2,
    ),
    FlagItem(
      0x08,
      GameDefaults.definitionsFactionConstantsReputationFlagsValue8,
    ),
    FlagItem(
      0x10,
      GameDefaults.definitionsFactionConstantsReputationFlagsValue16,
    ),
    FlagItem(
      0x20,
      GameDefaults.definitionsFactionConstantsReputationFlagsValue32,
    ),
    FlagItem(
      0x40,
      GameDefaults.definitionsFactionConstantsReputationFlagsValue64,
    ),
    FlagItem(
      0x80,
      GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue16777216,
    ),
  ];

  /// Group bitmask for `FactionTemplate.dbc` (`FactionGroup`, `FriendGroup`,
  /// `EnemyGroup`).
  static const factionMasks = <FlagItem>[
    FlagItem(
      0x01,
      GameDefaults
          .definitionsConditionValueConfigConditionObjectTypeMaskFlagsValue16,
    ),
    FlagItem(
      0x02,
      GameDefaults
          .definitionsAchievementConstantsAchievementFactionOptionsValue1,
    ),
    FlagItem(
      0x04,
      GameDefaults
          .definitionsAchievementConstantsAchievementFactionOptionsValue0,
    ),
    FlagItem(0x08, GameDefaults.definitionsFactionConstantsFactionMasksValue8),
  ];

  /// Behavior flags for `FactionTemplate.dbc` (`Flags`).
  static const factionTemplateFlags = <FlagItem>[
    FlagItem(
      0x0001,
      GameDefaults.definitionsFactionConstantsFactionTemplateFlagsValue1,
    ),
    FlagItem(
      0x0002,
      GameDefaults.definitionsFactionConstantsFactionTemplateFlagsValue2,
    ),
    FlagItem(
      0x0004,
      GameDefaults.definitionsFactionConstantsFactionTemplateFlagsValue4,
    ),
    FlagItem(
      0x0008,
      GameDefaults.definitionsFactionConstantsFactionTemplateFlagsValue8,
    ),
    FlagItem(
      0x0010,
      GameDefaults.definitionsFactionConstantsFactionTemplateFlagsValue16,
    ),
    FlagItem(
      0x0020,
      GameDefaults.definitionsFactionConstantsFactionTemplateFlagsValue32,
    ),
    FlagItem(
      0x0040,
      GameDefaults.definitionsFactionConstantsFactionTemplateFlagsValue64,
    ),
    FlagItem(
      0x0080,
      GameDefaults.definitionsFactionConstantsFactionTemplateFlagsValue128,
    ),
    FlagItem(
      0x0100,
      GameDefaults.definitionsFactionConstantsFactionTemplateFlagsValue256,
    ),
    FlagItem(
      0x0200,
      GameDefaults.definitionsFactionConstantsFactionTemplateFlagsValue512,
    ),
    FlagItem(
      0x0400,
      GameDefaults.definitionsFactionConstantsFactionTemplateFlagsValue1024,
    ),
    FlagItem(
      0x0800,
      GameDefaults.definitionsFactionConstantsFactionTemplateFlagsValue2048,
    ),
    FlagItem(
      0x1000,
      GameDefaults.definitionsFactionConstantsFactionTemplateFlagsValue4096,
    ),
    FlagItem(
      0x2000,
      GameDefaults.definitionsFactionConstantsFactionTemplateFlagsValue8192,
    ),
  ];
}
