import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Display colors for item quality tuned per theme brightness.
///
/// Light mode deepens WoW hues for contrast on white surfaces; dark mode
/// restores the high-saturation native WoW client colors.
abstract final class ItemQualityColor {
  static const lightColors = <int, Color>{
    0: Color(0xFF78716C),
    1: Color(0xFF1A1716),
    2: Color(0xFF15803D),
    3: Color(0xFF0066CC),
    4: Color(0xFF9333EA),
    5: Color(0xFFD97706),
    6: Color(0xFFA17A2A),
    7: Color(0xFF0284C7),
  };

  static const darkColors = <int, Color>{
    0: Color(0xFF9D9D9D),
    1: Color(0xFFFFFFFF),
    2: Color(0xFF1EFF00),
    3: Color(0xFF0070DD),
    4: Color(0xFFA335EE),
    5: Color(0xFFFF8000),
    6: Color(0xFFE6CC80),
    7: Color(0xFF00CCFF),
  };

  /// Backward-compatible alias for the light-surface palette.
  static const colors = lightColors;

  static Color of(int quality, {Brightness brightness = Brightness.light}) {
    final palette = brightness == Brightness.dark ? darkColors : lightColors;
    final fallback = brightness == Brightness.dark
        ? const Color(0xFFFFFFFF)
        : const Color(0xFF1A1716);
    return palette[quality] ?? fallback;
  }

  static Color ofContext(BuildContext context, int quality) {
    return of(quality, brightness: ShadTheme.of(context).brightness);
  }
}
