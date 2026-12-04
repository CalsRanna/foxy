import 'dart:io';

import 'package:flutter/material.dart';
import 'package:foxy/model/theme/foxy_theme_mode.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Application-wide visual design tokens and theme builders.
///
/// Palette derives from the Foxy brand mark: warm fox-orange accent paired
/// with warm stone neutrals and a three-tier surface hierarchy (shell chrome,
/// canvas background, and elevated content cards).
abstract final class FoxyTheme {
  /// Subtle warm tint for light navigation chrome (sidebar and header strip).
  static const shellBackground = Color(0xFFF3F1EF);

  /// Warm off-white workspace canvas behind elevated cards in light mode.
  static const canvasBackground = Color(0xFFF8F7F6);

  /// Pure white surface for cards, tables, dialogs, and form panels in light mode.
  static const cardSurface = Color(0xFFFFFFFF);

  /// Brand accent derived from the Foxy fox emblem for light mode.
  static const brandPrimary = Color(0xFFE4601E);

  /// Subtle warm border shared across dividers, cards, and inputs in light mode.
  static const borderColor = Color(0xFFE6E2DE);

  /// Warm amber accent for warnings, unsaved state, and favorites in light mode.
  static const warningAccent = Color(0xFFD97706);

  /// Green semantic accent for creations, additions, and positive states in light mode.
  static const successAccent = Color(0xFF16A34A);

  /// Blue semantic accent for updates and informational highlights in light mode.
  static const infoAccent = Color(0xFF2563EB);

  /// Red semantic accent for deletions and destructive states in light mode.
  static const destructiveAccent = Color(0xFFDC2626);

  /// Subtle warm shadow color for elevated surfaces in light mode.
  static const lightShadowColor = Color(0x0A1A1716);

  /// Stronger shadow color for hovered interactive cards in light mode.
  static const lightHoverShadowColor = Color(0x141A1716);

  /// Indigo accent used for DBC module categories in light mode.
  static const lightDbcAccent = Color(0xFF4F46E5);

  /// Neutral stone fallback accent for uncategorized modules in light mode.
  static const lightNeutralAccent = Color(0xFF57534E);

  /// Soft warm charcoal modal barrier for dialogs in light mode.
  static const lightDialogBarrierColor = Color(0x591A1716);

  /// Deep warm stone background for dark navigation chrome.
  static const darkShellBackground = Color(0xFF141211);

  /// Warm stone workspace canvas behind elevated cards in dark mode.
  static const darkCanvasBackground = Color(0xFF1A1716);

  /// Elevated warm charcoal surface for cards, tables, dialogs, and form panels.
  static const darkCardSurface = Color(0xFF231F1E);

  /// Brighter fox-orange brand accent tuned for contrast on dark surfaces.
  static const darkBrandPrimary = Color(0xFFF07332);

  /// Subtle warm stone border shared across dividers, cards, and inputs in dark mode.
  static const darkBorderColor = Color(0xFF332E2B);

  /// Brighter amber accent tuned for contrast on dark surfaces.
  static const darkWarningAccent = Color(0xFFF59E0B);

  /// Brighter green semantic accent tuned for contrast on dark surfaces.
  static const darkSuccessAccent = Color(0xFF22C55E);

  /// Brighter blue semantic accent tuned for contrast on dark surfaces.
  static const darkInfoAccent = Color(0xFF3B82F6);

  /// Brighter red semantic accent tuned for contrast on dark surfaces.
  static const darkDestructiveAccent = Color(0xFFEF4444);

  /// Shadow color for elevated surfaces in dark mode.
  static const darkShadowColor = Color(0x33000000);

  /// Stronger shadow color for hovered interactive cards in dark mode.
  static const darkHoverShadowColor = Color(0x40000000);

  /// Indigo accent used for DBC module categories in dark mode.
  static const darkDbcAccent = Color(0xFF818CF8);

  /// Modal barrier for dialogs in dark mode.
  static const darkDialogBarrierColor = Color(0x8A000000);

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
    destructive: destructiveAccent,
    destructiveForeground: Color(0xFFFFFFFF),
    border: borderColor,
    input: Color(0xFFE2DDD8),
    ring: brandPrimary,
    selection: Color(0xFFFDD8C2),
  );

  static const _darkColorScheme = ShadColorScheme(
    background: darkCanvasBackground,
    foreground: Color(0xFFF5F3F1),
    card: darkCardSurface,
    cardForeground: Color(0xFFF5F3F1),
    popover: Color(0xFF272321),
    popoverForeground: Color(0xFFF5F3F1),
    primary: darkBrandPrimary,
    primaryForeground: Color(0xFFFFFFFF),
    secondary: Color(0xFF2C2725),
    secondaryForeground: Color(0xFFE7E3DF),
    muted: Color(0xFF2C2725),
    mutedForeground: Color(0xFFA69E98),
    accent: Color(0xFF312C29),
    accentForeground: Color(0xFFF5F3F1),
    destructive: darkDestructiveAccent,
    destructiveForeground: Color(0xFFFFFFFF),
    border: darkBorderColor,
    input: Color(0xFF3D3734),
    ring: darkBrandPrimary,
    selection: Color(0xFF5C2D14),
  );

  /// Default platform font family used when the user has not selected a custom
  /// font.
  static String get defaultFontFamily =>
      Platform.isWindows ? 'Microsoft YaHei UI' : ShadTextTheme().family;

  /// Resolves the card shadow color for the active theme brightness.
  static Color cardShadowColorOf(BuildContext context) {
    return ShadTheme.of(context).brightness == Brightness.dark
        ? darkShadowColor
        : lightShadowColor;
  }

  /// Platform CJK fallback stack paired with custom font families so Chinese
  /// glyphs stay legible when an English-only font is selected.
  static List<String>? cjkFontFallback() {
    if (Platform.isWindows) return const ['Microsoft YaHei UI'];
    if (Platform.isMacOS) return const ['PingFang SC'];
    if (Platform.isLinux) {
      return const ['Noto Sans CJK SC', 'WenQuanYi Micro Hei'];
    }
    return null;
  }

  /// Builds the dark [ShadThemeData].
  static ShadThemeData dark({String? fontFamily}) => _buildTheme(
    brightness: Brightness.dark,
    colorScheme: _darkColorScheme,
    cardShadowColor: darkShadowColor,
    fontFamily: fontFamily,
  );

  /// Resolves the indigo DBC module accent for the active theme brightness.
  static Color dbcAccentOf(BuildContext context) {
    return ShadTheme.of(context).brightness == Brightness.dark
        ? darkDbcAccent
        : lightDbcAccent;
  }

  /// Resolves the red destructive accent for [brightness].
  static Color destructiveAccentFor(Brightness brightness) {
    return brightness == Brightness.dark
        ? darkDestructiveAccent
        : destructiveAccent;
  }

  /// Resolves the dialog modal barrier color for the active theme brightness.
  static Color dialogBarrierColorOf(BuildContext context) {
    return ShadTheme.of(context).brightness == Brightness.dark
        ? darkDialogBarrierColor
        : lightDialogBarrierColor;
  }

  /// Resolves the hovered card shadow color for the active theme brightness.
  static Color hoverShadowColorOf(BuildContext context) {
    return ShadTheme.of(context).brightness == Brightness.dark
        ? darkHoverShadowColor
        : lightHoverShadowColor;
  }

  /// Resolves the blue informational accent for [brightness].
  static Color infoAccentFor(Brightness brightness) {
    return brightness == Brightness.dark ? darkInfoAccent : infoAccent;
  }

  /// Resolves the blue informational accent for the active theme brightness.
  static Color infoAccentOf(BuildContext context) {
    return infoAccentFor(ShadTheme.of(context).brightness);
  }

  /// Builds the primary light [ShadThemeData].
  static ShadThemeData light({String? fontFamily}) => _buildTheme(
    brightness: Brightness.light,
    colorScheme: _lightColorScheme,
    cardShadowColor: lightShadowColor,
    fontFamily: fontFamily,
  );

  /// Aligns the underlying Material [ThemeData] with [FoxyTheme] tokens so
  /// Material widgets (Scaffold, IconButton, Divider) match shadcn_ui.
  static ThemeData materialTheme(BuildContext context, ThemeData base) {
    final colors = base.brightness == Brightness.dark
        ? _darkColorScheme
        : _lightColorScheme;
    final fallback = ShadTheme.maybeOf(context)?.textTheme.p.fontFamilyFallback;
    return base.copyWith(
      scaffoldBackgroundColor: colors.background,
      canvasColor: colors.card,
      dividerColor: colors.border,
      textTheme: fallback != null && fallback.isNotEmpty
          ? base.textTheme.apply(fontFamilyFallback: fallback)
          : base.textTheme,
      primaryTextTheme: fallback != null && fallback.isNotEmpty
          ? base.primaryTextTheme.apply(fontFamilyFallback: fallback)
          : base.primaryTextTheme,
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

  /// Resolves the neutral fallback accent for the active theme brightness.
  static Color neutralAccentOf(BuildContext context) {
    final theme = ShadTheme.of(context);
    return theme.brightness == Brightness.dark
        ? theme.colorScheme.mutedForeground
        : lightNeutralAccent;
  }

  /// Resolves the navigation chrome background for the active theme brightness.
  static Color shellBackgroundOf(BuildContext context) {
    return ShadTheme.of(context).brightness == Brightness.dark
        ? darkShellBackground
        : shellBackground;
  }

  /// Resolves the green success accent for [brightness].
  static Color successAccentFor(Brightness brightness) {
    return brightness == Brightness.dark ? darkSuccessAccent : successAccent;
  }

  /// Resolves the green success accent for the active theme brightness.
  static Color successAccentOf(BuildContext context) {
    return successAccentFor(ShadTheme.of(context).brightness);
  }

  /// Maps persisted [FoxyThemeMode] preference to Flutter's [ThemeMode].
  static ThemeMode toThemeMode(FoxyThemeMode mode) {
    return switch (mode) {
      FoxyThemeMode.system => ThemeMode.system,
      FoxyThemeMode.light => ThemeMode.light,
      FoxyThemeMode.dark => ThemeMode.dark,
    };
  }

  /// Resolves the amber warning/favorite accent for [brightness].
  static Color warningAccentFor(Brightness brightness) {
    return brightness == Brightness.dark ? darkWarningAccent : warningAccent;
  }

  /// Resolves the amber warning/favorite accent for the active theme brightness.
  static Color warningAccentOf(BuildContext context) {
    return warningAccentFor(ShadTheme.of(context).brightness);
  }

  static ShadThemeData _buildTheme({
    required Brightness brightness,
    required ShadColorScheme colorScheme,
    required Color cardShadowColor,
    String? fontFamily,
  }) {
    final customFamily = fontFamily?.trim();
    final hasCustomFamily = customFamily != null && customFamily.isNotEmpty;
    final family = hasCustomFamily
        ? customFamily
        : (Platform.isWindows ? 'Microsoft YaHei UI' : null);
    final fallback = hasCustomFamily ? cjkFontFallback() : null;
    var textTheme = ShadTextTheme(family: family);
    if (fallback != null && fallback.isNotEmpty) {
      textTheme = textTheme.apply(fontFamilyFallback: fallback);
    }

    return ShadThemeData(
      brightness: brightness,
      colorScheme: colorScheme,
      radius: const BorderRadius.all(Radius.circular(FoxyRadius.md)),
      sonnerTheme: const ShadSonnerTheme(alignment: Alignment.topCenter),
      textTheme: textTheme,
      cardTheme: ShadCardTheme(
        backgroundColor: colorScheme.card,
        radius: const BorderRadius.all(Radius.circular(FoxyRadius.md)),
        border: ShadBorder.all(color: colorScheme.border, width: 1),
        shadows: [
          BoxShadow(
            color: cardShadowColor,
            blurRadius: 6,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      primaryDialogTheme: ShadDialogTheme(
        backgroundColor: colorScheme.card,
        padding: const EdgeInsets.all(24),
        gap: 8,
        actionsAxis: Axis.horizontal,
        actionsMainAxisSize: MainAxisSize.max,
        actionsMainAxisAlignment: MainAxisAlignment.end,
        expandActionsWhenTiny: false,
        actionsGap: 8,
      ),
      alertDialogTheme: ShadDialogTheme(
        backgroundColor: colorScheme.card,
        padding: const EdgeInsets.all(24),
        gap: 8,
        actionsAxis: Axis.horizontal,
        actionsMainAxisSize: MainAxisSize.max,
        actionsMainAxisAlignment: MainAxisAlignment.end,
        expandActionsWhenTiny: false,
        actionsGap: 8,
      ),
      checkboxTheme: ShadCheckboxTheme(
        decoration: ShadDecoration(
          border: ShadBorder.all(
            color: colorScheme.primary,
            radius: const BorderRadius.all(Radius.circular(FoxyRadius.sm)),
            width: 1,
          ),
        ),
      ),
    );
  }
}
