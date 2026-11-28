import 'package:flutter/material.dart';

/// Display colors for item quality tuned for legibility on light surfaces.
///
/// Preserves WoW quality hue recognition while avoiding low-contrast neon
/// tones (such as raw client green `#1EFF00` or pale gold `#E6CC80`) on white.
abstract final class ItemQualityColor {
  static const colors = <int, Color>{
    0: Color(0xFF78716C),
    1: Color(0xFF1A1716),
    2: Color(0xFF15803D),
    3: Color(0xFF0066CC),
    4: Color(0xFF9333EA),
    5: Color(0xFFD97706),
    6: Color(0xFFA17A2A),
    7: Color(0xFF0284C7),
  };

  static Color of(int quality) => colors[quality] ?? const Color(0xFF1A1716);
}
