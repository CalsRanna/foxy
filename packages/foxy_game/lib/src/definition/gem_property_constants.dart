import 'package:foxy_i18n/message.dart';

abstract final class GemPropertyConstants {
  /// GemProperties.dbc `Type` values consumed as `SocketColor` masks.
  static const gemPropertyColorOptions = <int, FoxyMessage>{
    0x01: FoxyGameGlossaryMessages.gemColorsMeta,
    0x02: FoxyGameGlossaryMessages.gemColorsRed,
    0x04: FoxyGameGlossaryMessages.gemColorsYellow,
    0x08: FoxyGameGlossaryMessages.gemColorsBlue,
    0x06: FoxyGameGemPropertyMessages.optionsGemPropertyColorOptionsValue6,
    0x0a: FoxyGameGemPropertyMessages.optionsGemPropertyColorOptionsValue10,
    0x0c: FoxyGameGemPropertyMessages.optionsGemPropertyColorOptionsValue12,
    0x0e: FoxyGameGemPropertyMessages.optionsGemPropertyColorOptionsValue14,
  };
}
