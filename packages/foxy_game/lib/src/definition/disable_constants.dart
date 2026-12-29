// DisableMgr enum and bitmask definitions.
//
// Source: AzerothCore `DisableMgr.h`.

import 'package:foxy_game/src/definition/flag_item.dart';
import 'package:foxy_i18n/message.dart';

abstract final class DisableConstants {
  /// Target domain of a row in `disables.sourceType`.
  static const sourceTypes = <int, FoxyMessage>{
    0: FoxyMsg.gameDisableOptionsConditionSourceTypeOptionsValue17,
    1: FoxyMsg.gameDisableOptionsNpcFlagOptionsValue2,
    2: FoxyMsg.gameDisableOptionsConditionTypeOptionsValue22,
    3: FoxyMsg.gameDisableOptionsSourceTypesValue3,
    4: FoxyMsg.gameDisableOptionsSourceTypesValue4,
    5: FoxyMsg.gameDisableOptionsSourceTypesValue5,
    6: FoxyMessage.literal('VMAP'),
    7: FoxyMsg.gameDisableOptionsSourceTypesValue7,
    8: FoxyMsg.gameDisableOptionsSourceTypesValue8,
    9: FoxyMsg.gameDisableOptionsSourceTypesValue9,
    10: FoxyMsg.gameDisableOptionsSourceTypesValue10,
  };

  /// Bitmask options for `disables.flags` when `sourceType == 0` (Spell).
  static const spellFlagOptions = <FlagItem>[
    FlagItem(0x01, FoxyMsg.gameDisableOptionsSpellFlagOptionsValue1),
    FlagItem(0x02, FoxyMsg.gameDisableOptionsSpellFlagOptionsValue2),
    FlagItem(0x04, FoxyMsg.gameDisableOptionsSpellFlagOptionsValue4),
    FlagItem(0x08, FoxyMsg.gameDisableOptionsSpellFlagOptionsValue8),
    FlagItem(0x10, FoxyMsg.gameDisableOptionsSpellFlagOptionsValue16),
    FlagItem(0x20, FoxyMsg.gameDisableOptionsSpellFlagOptionsValue32),
    FlagItem(0x40, FoxyMsg.gameDisableOptionsSpellFlagOptionsValue64),
  ];

  /// Bitmask options for `disables.flags` when `sourceType == 2` (Map).
  static const mapFlagOptions = <FlagItem>[
    FlagItem(0x01, FoxyMsg.gameDisableOptionsMapFlagOptionsValue1),
    FlagItem(0x02, FoxyMsg.gameDisableOptionsMapFlagOptionsValue2),
    FlagItem(0x04, FoxyMsg.gameDisableOptionsMapFlagOptionsValue4),
    FlagItem(0x08, FoxyMsg.gameDisableOptionsMapFlagOptionsValue8),
  ];

  /// Bitmask options for `disables.flags` when `sourceType == 6` (VMAP).
  static const vmapFlagOptions = <FlagItem>[
    FlagItem(0x01, FoxyMsg.gameDisableOptionsVmapFlagOptionsValue1),
    FlagItem(0x02, FoxyMsg.gameDisableOptionsVmapFlagOptionsValue2),
    FlagItem(0x04, FoxyMsg.gameDisableOptionsSpellFlagOptionsValue64),
    FlagItem(0x08, FoxyMsg.gameDisableOptionsVmapFlagOptionsValue8),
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
