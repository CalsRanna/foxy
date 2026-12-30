// Creature text enum constant definitions.
//
// Source: AzerothCore `SharedDefines.h` (`ChatMsg`) and
// `CreatureTextMgr.h` (`TextRange`).

import 'package:foxy_i18n/message.dart';

abstract final class CreatureTextConstants {
  /// Monster and raid boss chat types used in `creature_text.Type`.
  static const chatTypes = <int, FoxyMessage>{
    12: FoxyGameCreatureMessages.textChatTypesValue12,
    13: FoxyGameCreatureMessages.textChatTypesValue13,
    14: FoxyGameCreatureMessages.textChatTypesValue14,
    15: FoxyGameCreatureMessages.textChatTypesValue15,
    16: FoxyGameCreatureMessages.textChatTypesValue16,
    41: FoxyGameCreatureMessages.textChatTypesValue41,
    42: FoxyGameCreatureMessages.textChatTypesValue42,
  };

  /// Broadcast distance range used in `creature_text.TextRange`.
  static const textRanges = <int, FoxyMessage>{
    0: FoxyGameCreatureMessages.textTextRangesValue0,
    1: FoxyGameCreatureMessages.textTextRangesValue1,
    2: FoxyGameCreatureMessages.textTextRangesValue2,
    3: FoxyGameCreatureMessages.textTextRangesValue3,
    4: FoxyGameCreatureMessages.textTextRangesValue4,
  };
}
