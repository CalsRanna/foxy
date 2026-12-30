// Faction and FactionTemplate DBC bitmask definitions.
//
// Source: AzerothCore `SharedDefines.h` and `DBCEnums.h`.

import 'package:foxy_game/src/definition/flag_item.dart';
import 'package:foxy_i18n/message.dart';

abstract final class FactionConstants {
  /// Bitmask flags for `Faction.dbc` (`ReputationFlags0..3`).
  static const reputationFlags = <FlagItem>[
    FlagItem(0x01, FoxyGameFactionMessages.optionsReputationFlagsValue1),
    FlagItem(0x02, FoxyGameFactionMessages.optionsReputationFlagsValue2),
    FlagItem(0x04, FoxyGameFactionMessages.optionsAchievementFlagOptionsValue2),
    FlagItem(0x08, FoxyGameFactionMessages.optionsReputationFlagsValue8),
    FlagItem(0x10, FoxyGameFactionMessages.optionsReputationFlagsValue16),
    FlagItem(0x20, FoxyGameFactionMessages.optionsReputationFlagsValue32),
    FlagItem(0x40, FoxyGameFactionMessages.optionsReputationFlagsValue64),
    FlagItem(0x80, FoxyGameFactionMessages.optionsNpcFlagOptionsValue16777216),
  ];

  /// Group bitmask for `FactionTemplate.dbc` (`FactionGroup`, `FriendGroup`,
  /// `EnemyGroup`).
  static const factionMasks = <FlagItem>[
    FlagItem(
      0x01,
      FoxyGameFactionMessages.optionsConditionObjectTypeMaskFlagsValue16,
    ),
    FlagItem(
      0x02,
      FoxyGameFactionMessages.optionsAchievementFactionOptionsValue1,
    ),
    FlagItem(
      0x04,
      FoxyGameFactionMessages.optionsAchievementFactionOptionsValue0,
    ),
    FlagItem(0x08, FoxyGameFactionMessages.optionsFactionMasksValue8),
  ];

  /// Behavior flags for `FactionTemplate.dbc` (`Flags`).
  static const factionTemplateFlags = <FlagItem>[
    FlagItem(0x0001, FoxyGameFactionMessages.optionsFactionTemplateFlagsValue1),
    FlagItem(0x0002, FoxyGameFactionMessages.optionsFactionTemplateFlagsValue2),
    FlagItem(0x0004, FoxyGameFactionMessages.optionsFactionTemplateFlagsValue4),
    FlagItem(0x0008, FoxyGameFactionMessages.optionsFactionTemplateFlagsValue8),
    FlagItem(
      0x0010,
      FoxyGameFactionMessages.optionsFactionTemplateFlagsValue16,
    ),
    FlagItem(
      0x0020,
      FoxyGameFactionMessages.optionsFactionTemplateFlagsValue32,
    ),
    FlagItem(
      0x0040,
      FoxyGameFactionMessages.optionsFactionTemplateFlagsValue64,
    ),
    FlagItem(
      0x0080,
      FoxyGameFactionMessages.optionsFactionTemplateFlagsValue128,
    ),
    FlagItem(
      0x0100,
      FoxyGameFactionMessages.optionsFactionTemplateFlagsValue256,
    ),
    FlagItem(
      0x0200,
      FoxyGameFactionMessages.optionsFactionTemplateFlagsValue512,
    ),
    FlagItem(
      0x0400,
      FoxyGameFactionMessages.optionsFactionTemplateFlagsValue1024,
    ),
    FlagItem(
      0x0800,
      FoxyGameFactionMessages.optionsFactionTemplateFlagsValue2048,
    ),
    FlagItem(
      0x1000,
      FoxyGameFactionMessages.optionsFactionTemplateFlagsValue4096,
    ),
    FlagItem(
      0x2000,
      FoxyGameFactionMessages.optionsFactionTemplateFlagsValue8192,
    ),
  ];
}
