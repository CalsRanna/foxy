// DisableMgr enum and bitmask definitions.
//
// Source: AzerothCore `DisableMgr.h`.

import 'package:foxy_game/src/definition/flag_item.dart';
import 'package:foxy_i18n/message.dart';

abstract final class DisableConstants {
  /// Target domain of a row in `disables.sourceType`.
  static const sourceTypes = <int, FoxyMessage>{
    0: FoxyConstMessages.gameDisableOptionsConditionSourceTypeOptionsValue17,
    1: FoxyConstMessages.gameDisableOptionsNpcFlagOptionsValue2,
    2: FoxyConstMessages.gameDisableOptionsConditionTypeOptionsValue22,
    3: FoxyConstMessages.gameDisableOptionsSourceTypesValue3,
    4: FoxyConstMessages.gameDisableOptionsSourceTypesValue4,
    5: FoxyConstMessages.gameDisableOptionsSourceTypesValue5,
    6: FoxyMessage.literal('VMAP'),
    7: FoxyConstMessages.gameDisableOptionsSourceTypesValue7,
    8: FoxyConstMessages.gameDisableOptionsSourceTypesValue8,
    9: FoxyConstMessages.gameDisableOptionsSourceTypesValue9,
    10: FoxyConstMessages.gameDisableOptionsSourceTypesValue10,
  };

  /// Bitmask options for `disables.flags` when `sourceType == 0` (Spell).
  static const spellFlagOptions = <FlagItem>[
    FlagItem(0x01, FoxyConstMessages.gameDisableOptionsSpellFlagOptionsValue1),
    FlagItem(0x02, FoxyConstMessages.gameDisableOptionsSpellFlagOptionsValue2),
    FlagItem(0x04, FoxyConstMessages.gameDisableOptionsSpellFlagOptionsValue4),
    FlagItem(0x08, FoxyConstMessages.gameDisableOptionsSpellFlagOptionsValue8),
    FlagItem(0x10, FoxyConstMessages.gameDisableOptionsSpellFlagOptionsValue16),
    FlagItem(0x20, FoxyConstMessages.gameDisableOptionsSpellFlagOptionsValue32),
    FlagItem(0x40, FoxyConstMessages.gameDisableOptionsSpellFlagOptionsValue64),
  ];

  /// Bitmask options for `disables.flags` when `sourceType == 2` (Map).
  static const mapFlagOptions = <FlagItem>[
    FlagItem(0x01, FoxyConstMessages.gameDisableOptionsMapFlagOptionsValue1),
    FlagItem(0x02, FoxyConstMessages.gameDisableOptionsMapFlagOptionsValue2),
    FlagItem(0x04, FoxyConstMessages.gameDisableOptionsMapFlagOptionsValue4),
    FlagItem(0x08, FoxyConstMessages.gameDisableOptionsMapFlagOptionsValue8),
  ];

  /// Bitmask options for `disables.flags` when `sourceType == 6` (VMAP).
  static const vmapFlagOptions = <FlagItem>[
    FlagItem(0x01, FoxyConstMessages.gameDisableOptionsVmapFlagOptionsValue1),
    FlagItem(0x02, FoxyConstMessages.gameDisableOptionsVmapFlagOptionsValue2),
    FlagItem(0x04, FoxyConstMessages.gameDisableOptionsSpellFlagOptionsValue64),
    FlagItem(0x08, FoxyConstMessages.gameDisableOptionsVmapFlagOptionsValue8),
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
