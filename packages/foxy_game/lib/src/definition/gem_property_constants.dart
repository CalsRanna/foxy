import 'package:foxy_game/game_defaults.dart';

abstract final class GemPropertyConstants {
  /// GemProperties.dbc `Type` values consumed as `SocketColor` masks.
  static const gemPropertyColorOptions = <int, String>{
    0x01: GameDefaults
        .definitionsGemPropertyConstantsGemPropertyColorOptionsValue1,
    0x02: GameDefaults
        .definitionsGemPropertyConstantsGemPropertyColorOptionsValue2,
    0x04: GameDefaults
        .definitionsGemPropertyConstantsGemPropertyColorOptionsValue4,
    0x08: GameDefaults
        .definitionsGemPropertyConstantsGemPropertyColorOptionsValue8,
    0x06: GameDefaults
        .definitionsGemPropertyConstantsGemPropertyColorOptionsValue6,
    0x0a: GameDefaults
        .definitionsGemPropertyConstantsGemPropertyColorOptionsValue10,
    0x0c: GameDefaults
        .definitionsGemPropertyConstantsGemPropertyColorOptionsValue12,
    0x0e: GameDefaults
        .definitionsGemPropertyConstantsGemPropertyColorOptionsValue14,
  };
}
