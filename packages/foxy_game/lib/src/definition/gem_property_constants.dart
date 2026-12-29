import 'package:foxy_i18n/message.dart';

abstract final class GemPropertyConstants {
  /// GemProperties.dbc `Type` values consumed as `SocketColor` masks.
  static const gemPropertyColorOptions = <int, FoxyMessage>{
    0x01: FoxyMsg.gameGemPropertyOptionsGemPropertyColorOptionsValue1,
    0x02: FoxyMsg.gameGemPropertyOptionsGemPropertyColorOptionsValue2,
    0x04: FoxyMsg.gameGemPropertyOptionsGemPropertyColorOptionsValue4,
    0x08: FoxyMsg.gameGemPropertyOptionsGemPropertyColorOptionsValue8,
    0x06: FoxyMsg.gameGemPropertyOptionsGemPropertyColorOptionsValue6,
    0x0a: FoxyMsg.gameGemPropertyOptionsGemPropertyColorOptionsValue10,
    0x0c: FoxyMsg.gameGemPropertyOptionsGemPropertyColorOptionsValue12,
    0x0e: FoxyMsg.gameGemPropertyOptionsGemPropertyColorOptionsValue14,
  };
}
