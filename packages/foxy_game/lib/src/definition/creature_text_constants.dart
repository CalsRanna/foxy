// Creature text enum constant definitions.
//
// Source: AzerothCore `SharedDefines.h` (`ChatMsg`) and
// `CreatureTextMgr.h` (`TextRange`).

import 'package:foxy_i18n/message.dart';

abstract final class CreatureTextConstants {
  /// Monster and raid boss chat types used in `creature_text.Type`.
  static const chatTypes = <int, FoxyMessage>{
    12: FoxyMsg.gameCreatureTextChatTypesValue12,
    13: FoxyMsg.gameCreatureTextChatTypesValue13,
    14: FoxyMsg.gameCreatureTextChatTypesValue14,
    15: FoxyMsg.gameCreatureTextChatTypesValue15,
    16: FoxyMsg.gameCreatureTextChatTypesValue16,
    41: FoxyMsg.gameCreatureTextChatTypesValue41,
    42: FoxyMsg.gameCreatureTextChatTypesValue42,
  };

  /// Broadcast distance range used in `creature_text.TextRange`.
  static const textRanges = <int, FoxyMessage>{
    0: FoxyMsg.gameCreatureTextTextRangesValue0,
    1: FoxyMsg.gameCreatureTextTextRangesValue1,
    2: FoxyMsg.gameCreatureTextTextRangesValue2,
    3: FoxyMsg.gameCreatureTextTextRangesValue3,
    4: FoxyMsg.gameCreatureTextTextRangesValue4,
  };
}
