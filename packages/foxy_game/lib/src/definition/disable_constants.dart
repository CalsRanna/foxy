// DisableMgr enum and bitmask definitions.
//
// Source: AzerothCore `DisableMgr.h`.

import 'package:foxy_game/src/definition/flag_item.dart';
import 'package:foxy_i18n/message.dart';

abstract final class DisableConstants {
  /// Target domain of a row in `disables.sourceType`.
  static const sourceTypes = <int, FoxyMessage>{
    0: FoxyGameDisableMessages.optionsConditionSourceTypeOptionsValue17,
    1: FoxyGameDisableMessages.optionsNpcFlagOptionsValue2,
    2: FoxyGameDisableMessages.optionsConditionTypeOptionsValue22,
    3: FoxyGameDisableMessages.optionsSourceTypesValue3,
    4: FoxyGameDisableMessages.optionsSourceTypesValue4,
    5: FoxyGameDisableMessages.optionsSourceTypesValue5,
    6: FoxyMessage.literal('VMAP'),
    7: FoxyGameDisableMessages.optionsSourceTypesValue7,
    8: FoxyGameDisableMessages.optionsSourceTypesValue8,
    9: FoxyGameDisableMessages.optionsSourceTypesValue9,
    10: FoxyGameDisableMessages.optionsSourceTypesValue10,
  };

  /// Bitmask options for `disables.flags` when `sourceType == 0` (Spell).
  static const spellFlagOptions = <FlagItem>[
    FlagItem(0x01, FoxyGameDisableMessages.optionsSpellFlagOptionsValue1),
    FlagItem(0x02, FoxyGameDisableMessages.optionsSpellFlagOptionsValue2),
    FlagItem(0x04, FoxyGameDisableMessages.optionsSpellFlagOptionsValue4),
    FlagItem(0x08, FoxyGameDisableMessages.optionsSpellFlagOptionsValue8),
    FlagItem(0x10, FoxyGameDisableMessages.optionsSpellFlagOptionsValue16),
    FlagItem(0x20, FoxyGameDisableMessages.optionsSpellFlagOptionsValue32),
    FlagItem(0x40, FoxyGameDisableMessages.optionsSpellFlagOptionsValue64),
  ];

  /// Bitmask options for `disables.flags` when `sourceType == 2` (Map).
  static const mapFlagOptions = <FlagItem>[
    FlagItem(0x01, FoxyGameDisableMessages.optionsMapFlagOptionsValue1),
    FlagItem(0x02, FoxyGameDisableMessages.optionsMapFlagOptionsValue2),
    FlagItem(0x04, FoxyGameDisableMessages.optionsMapFlagOptionsValue4),
    FlagItem(0x08, FoxyGameDisableMessages.optionsMapFlagOptionsValue8),
  ];

  /// Bitmask options for `disables.flags` when `sourceType == 6` (VMAP).
  static const vmapFlagOptions = <FlagItem>[
    FlagItem(0x01, FoxyGameDisableMessages.optionsVmapFlagOptionsValue1),
    FlagItem(0x02, FoxyGameDisableMessages.optionsVmapFlagOptionsValue2),
    FlagItem(0x04, FoxyGameDisableMessages.optionsSpellFlagOptionsValue64),
    FlagItem(0x08, FoxyGameDisableMessages.optionsVmapFlagOptionsValue8),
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
