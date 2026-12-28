// Creature text enum constant definitions.
//
// Source: AzerothCore `SharedDefines.h` (`ChatMsg`) and
// `CreatureTextMgr.h` (`TextRange`).

import 'package:foxy_game/game_defaults.dart';

abstract final class CreatureTextConstants {
  /// Monster and raid boss chat types used in `creature_text.Type`.
  static const chatTypes = <int, String>{
    12: GameDefaults.definitionsCreatureTextConstantsChatTypesValue12,
    13: GameDefaults.definitionsCreatureTextConstantsChatTypesValue13,
    14: GameDefaults.definitionsCreatureTextConstantsChatTypesValue14,
    15: GameDefaults.definitionsCreatureTextConstantsChatTypesValue15,
    16: GameDefaults.definitionsCreatureTextConstantsChatTypesValue16,
    41: GameDefaults.definitionsCreatureTextConstantsChatTypesValue41,
    42: GameDefaults.definitionsCreatureTextConstantsChatTypesValue42,
  };

  /// Broadcast distance range used in `creature_text.TextRange`.
  static const textRanges = <int, String>{
    0: GameDefaults.definitionsCreatureTextConstantsTextRangesValue0,
    1: GameDefaults.definitionsCreatureTextConstantsTextRangesValue1,
    2: GameDefaults.definitionsCreatureTextConstantsTextRangesValue2,
    3: GameDefaults.definitionsCreatureTextConstantsTextRangesValue3,
    4: GameDefaults.definitionsCreatureTextConstantsTextRangesValue4,
  };
}
