// Creature text enum constant definitions.
//
// Source: AzerothCore `SharedDefines.h` (`ChatMsg`) and
// `CreatureTextMgr.h` (`TextRange`).

import 'package:foxy_i18n/message.dart';

abstract final class CreatureTextConstants {
  /// Monster and raid boss chat types used in `creature_text.Type`.
  static const chatTypes = <int, FoxyMessage>{
    12: FoxyConstMessages.gameCreatureTextChatTypesValue12,
    13: FoxyConstMessages.gameCreatureTextChatTypesValue13,
    14: FoxyConstMessages.gameCreatureTextChatTypesValue14,
    15: FoxyConstMessages.gameCreatureTextChatTypesValue15,
    16: FoxyConstMessages.gameCreatureTextChatTypesValue16,
    41: FoxyConstMessages.gameCreatureTextChatTypesValue41,
    42: FoxyConstMessages.gameCreatureTextChatTypesValue42,
  };

  /// Broadcast distance range used in `creature_text.TextRange`.
  static const textRanges = <int, FoxyMessage>{
    0: FoxyConstMessages.gameCreatureTextTextRangesValue0,
    1: FoxyConstMessages.gameCreatureTextTextRangesValue1,
    2: FoxyConstMessages.gameCreatureTextTextRangesValue2,
    3: FoxyConstMessages.gameCreatureTextTextRangesValue3,
    4: FoxyConstMessages.gameCreatureTextTextRangesValue4,
  };
}
