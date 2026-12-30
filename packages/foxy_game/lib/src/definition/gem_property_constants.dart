import 'package:foxy_i18n/message.dart';

abstract final class GemPropertyConstants {
  /// GemProperties.dbc `Type` values consumed as `SocketColor` masks.
  static const gemPropertyColorOptions = <int, FoxyMessage>{
    0x01: FoxyGameGemPropertyMessages.optionsGemPropertyColorOptionsValue1,
    0x02: FoxyGameGemPropertyMessages.optionsGemPropertyColorOptionsValue2,
    0x04: FoxyGameGemPropertyMessages.optionsGemPropertyColorOptionsValue4,
    0x08: FoxyGameGemPropertyMessages.optionsGemPropertyColorOptionsValue8,
    0x06: FoxyGameGemPropertyMessages.optionsGemPropertyColorOptionsValue6,
    0x0a: FoxyGameGemPropertyMessages.optionsGemPropertyColorOptionsValue10,
    0x0c: FoxyGameGemPropertyMessages.optionsGemPropertyColorOptionsValue12,
    0x0e: FoxyGameGemPropertyMessages.optionsGemPropertyColorOptionsValue14,
  };
}
