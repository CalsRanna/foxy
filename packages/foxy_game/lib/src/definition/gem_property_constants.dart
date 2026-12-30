import 'package:foxy_i18n/message.dart';

abstract final class GemPropertyConstants {
  /// GemProperties.dbc `Type` values consumed as `SocketColor` masks.
  static const gemPropertyColorOptions = <int, FoxyMessage>{
    0x01: FoxyConstMessages.gameGemPropertyOptionsGemPropertyColorOptionsValue1,
    0x02: FoxyConstMessages.gameGemPropertyOptionsGemPropertyColorOptionsValue2,
    0x04: FoxyConstMessages.gameGemPropertyOptionsGemPropertyColorOptionsValue4,
    0x08: FoxyConstMessages.gameGemPropertyOptionsGemPropertyColorOptionsValue8,
    0x06: FoxyConstMessages.gameGemPropertyOptionsGemPropertyColorOptionsValue6,
    0x0a:
        FoxyConstMessages.gameGemPropertyOptionsGemPropertyColorOptionsValue10,
    0x0c:
        FoxyConstMessages.gameGemPropertyOptionsGemPropertyColorOptionsValue12,
    0x0e:
        FoxyConstMessages.gameGemPropertyOptionsGemPropertyColorOptionsValue14,
  };
}
