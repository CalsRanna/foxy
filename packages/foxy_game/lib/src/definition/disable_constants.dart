// DisableMgr enum and bitmask definitions.
//
// Source: AzerothCore `DisableMgr.h`.

import 'package:foxy_game/game_defaults.dart';
import 'package:foxy_game/src/definition/flag_item.dart';

abstract final class DisableConstants {
  /// Target domain of a row in `disables.sourceType`.
  static const sourceTypes = <int, String>{
    0: GameDefaults
        .definitionsConditionSourceTypesConditionSourceTypeOptionsValue17,
    1: GameDefaults.definitionsCreatureFlagsNpcFlagOptionsValue2,
    2: GameDefaults.definitionsConditionTypesConditionTypeOptionsValue22,
    3: GameDefaults.definitionsDisableConstantsSourceTypesValue3,
    4: GameDefaults.definitionsDisableConstantsSourceTypesValue4,
    5: GameDefaults.definitionsDisableConstantsSourceTypesValue5,
    6: 'VMAP',
    7: GameDefaults.definitionsDisableConstantsSourceTypesValue7,
    8: GameDefaults.definitionsDisableConstantsSourceTypesValue8,
    9: GameDefaults.definitionsDisableConstantsSourceTypesValue9,
    10: GameDefaults.definitionsDisableConstantsSourceTypesValue10,
  };

  /// Bitmask options for `disables.flags` when `sourceType == 0` (Spell).
  static const spellFlagOptions = <FlagItem>[
    FlagItem(
      0x01,
      GameDefaults.definitionsDisableConstantsSpellFlagOptionsValue1,
    ),
    FlagItem(
      0x02,
      GameDefaults.definitionsDisableConstantsSpellFlagOptionsValue2,
    ),
    FlagItem(
      0x04,
      GameDefaults.definitionsDisableConstantsSpellFlagOptionsValue4,
    ),
    FlagItem(
      0x08,
      GameDefaults.definitionsDisableConstantsSpellFlagOptionsValue8,
    ),
    FlagItem(
      0x10,
      GameDefaults.definitionsDisableConstantsSpellFlagOptionsValue16,
    ),
    FlagItem(
      0x20,
      GameDefaults.definitionsDisableConstantsSpellFlagOptionsValue32,
    ),
    FlagItem(
      0x40,
      GameDefaults.definitionsDisableConstantsSpellFlagOptionsValue64,
    ),
  ];

  /// Bitmask options for `disables.flags` when `sourceType == 2` (Map).
  static const mapFlagOptions = <FlagItem>[
    FlagItem(
      0x01,
      GameDefaults.definitionsDisableConstantsMapFlagOptionsValue1,
    ),
    FlagItem(
      0x02,
      GameDefaults.definitionsDisableConstantsMapFlagOptionsValue2,
    ),
    FlagItem(
      0x04,
      GameDefaults.definitionsDisableConstantsMapFlagOptionsValue4,
    ),
    FlagItem(
      0x08,
      GameDefaults.definitionsDisableConstantsMapFlagOptionsValue8,
    ),
  ];

  /// Bitmask options for `disables.flags` when `sourceType == 6` (VMAP).
  static const vmapFlagOptions = <FlagItem>[
    FlagItem(
      0x01,
      GameDefaults.definitionsDisableConstantsVmapFlagOptionsValue1,
    ),
    FlagItem(
      0x02,
      GameDefaults.definitionsDisableConstantsVmapFlagOptionsValue2,
    ),
    FlagItem(
      0x04,
      GameDefaults.definitionsDisableConstantsSpellFlagOptionsValue64,
    ),
    FlagItem(
      0x08,
      GameDefaults.definitionsDisableConstantsVmapFlagOptionsValue8,
    ),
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
