import 'dart:io';

import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Application-wide visual design tokens and theme builders.
///
/// Palette derives from the Foxy brand mark: warm fox-orange accent paired
/// with warm stone neutrals and a three-tier surface hierarchy (shell chrome,
/// canvas background, and crisp white content cards).
abstract final class FoxyTheme {
  /// Subtle warm tint for navigation chrome (sidebar and header strip).
  static const shellBackground = Color(0xFFF3F1EF);

  /// Warm off-white workspace canvas behind elevated cards.
  static const canvasBackground = Color(0xFFF8F7F6);

  /// Pure white surface for cards, tables, dialogs, and form panels.
  static const cardSurface = Color(0xFFFFFFFF);

  /// Brand accent derived from the Foxy fox emblem.
  static const brandPrimary = Color(0xFFE4601E);

  /// Subtle warm border shared across dividers, cards, and inputs.
  static const borderColor = Color(0xFFE6E2DE);

  /// Cross-platform monospace font stack for IDs, hex flags, and diffs.
  static const monospaceFallback = [
    'SF Mono',
    'Menlo',
    'Consolas',
    'monospace',
  ];

  /// Tabular monospace style for numeric identifiers and bitmasks.
  static const monoStyle = TextStyle(
    fontFamilyFallback: monospaceFallback,
    fontFeatures: [FontFeature.tabularFigures()],
  );

  static const _lightColorScheme = ShadColorScheme(
    background: canvasBackground,
    foreground: Color(0xFF1A1716),
    card: cardSurface,
    cardForeground: Color(0xFF1A1716),
    popover: cardSurface,
    popoverForeground: Color(0xFF1A1716),
    primary: brandPrimary,
    primaryForeground: Color(0xFFFFFFFF),
    secondary: Color(0xFFF2F0EE),
    secondaryForeground: Color(0xFF292524),
    muted: Color(0xFFF2F0EE),
    mutedForeground: Color(0xFF716B66),
    accent: Color(0xFFEEECE9),
    accentForeground: Color(0xFF1A1716),
    destructive: Color(0xFFDC2626),
    destructiveForeground: Color(0xFFFFFFFF),
    border: borderColor,
    input: Color(0xFFE2DDD8),
    ring: brandPrimary,
    selection: Color(0xFFFDD8C2),
  );

  /// Builds the primary light [ShadThemeData].
  static ShadThemeData light() {
    final family = Platform.isWindows ? 'Segoe UI' : null;
    final fallback = Platform.isWindows ? const ['Microsoft YaHei UI'] : null;
    final baseTextTheme = ShadTextTheme(family: family);
    final textTheme = fallback == null
        ? baseTextTheme
        : baseTextTheme.apply(fontFamilyFallback: fallback);

    return ShadThemeData(
      brightness: Brightness.light,
      colorScheme: _lightColorScheme,
      radius: const BorderRadius.all(Radius.circular(8)),
      sonnerTheme: const ShadSonnerTheme(alignment: Alignment.topCenter),
      textTheme: textTheme,
      cardTheme: ShadCardTheme(
        backgroundColor: _lightColorScheme.card,
        radius: const BorderRadius.all(Radius.circular(10)),
        border: ShadBorder.all(color: _lightColorScheme.border, width: 1),
        shadows: const [
          BoxShadow(
            color: Color(0x0A1A1716),
            blurRadius: 6,
            offset: Offset(0, 1),
          ),
        ],
      ),
    );
  }

  /// Aligns the underlying Material [ThemeData] with [FoxyTheme] tokens so
  /// Material widgets (Scaffold, IconButton, Divider) match shadcn_ui.
  static ThemeData materialTheme(BuildContext context, ThemeData base) {
    final colors = _lightColorScheme;
    return base.copyWith(
      scaffoldBackgroundColor: colors.background,
      canvasColor: colors.card,
      dividerColor: colors.border,
      colorScheme: base.colorScheme.copyWith(
        primary: colors.primary,
        onPrimary: colors.primaryForeground,
        surface: colors.card,
        onSurface: colors.foreground,
        surfaceContainer: colors.accent,
        outline: colors.border,
        error: colors.destructive,
        onError: colors.destructiveForeground,
      ),
    );
  }
}
