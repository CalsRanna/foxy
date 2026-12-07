import 'dart:io';

import 'package:flutter/material.dart';
import 'package:foxy/app/theme/foxy_theme_mode.dart';
import 'package:foxy/app/theme/foxy_theme_palette.dart';
import 'package:foxy/app/theme/foxy_theme_preset.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Application-wide visual design tokens and theme builders.
///
/// The default [FoxyThemePreset.foxy] palette derives from the Foxy brand mark:
/// warm fox-orange accent paired with warm stone neutrals and a three-tier
/// surface hierarchy (shell chrome, canvas background, and elevated cards).
/// Additional Azeroth-inspired presets preserve the same surface hierarchy and
/// semantic accent contract across both light and dark modes.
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

  static const _foxyLightPalette = FoxyThemePalette(
    preset: FoxyThemePreset.foxy,
    shellBackground: shellBackground,
    cardShadowColor: lightShadowColor,
    hoverShadowColor: lightHoverShadowColor,
    dialogBarrierColor: lightDialogBarrierColor,
    neutralAccent: lightNeutralAccent,
    colorScheme: ShadColorScheme(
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
    ),
  );

  static const _foxyDarkPalette = FoxyThemePalette(
    preset: FoxyThemePreset.foxy,
    shellBackground: darkShellBackground,
    cardShadowColor: darkShadowColor,
    hoverShadowColor: darkHoverShadowColor,
    dialogBarrierColor: darkDialogBarrierColor,
    neutralAccent: Color(0xFFA69E98),
    colorScheme: ShadColorScheme(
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
    ),
  );

  static const _stormwindLightPalette = FoxyThemePalette(
    preset: FoxyThemePreset.stormwind,
    shellBackground: Color(0xFFEEF2F7),
    cardShadowColor: Color(0x0A151C28),
    hoverShadowColor: Color(0x14151C28),
    dialogBarrierColor: Color(0x59151C28),
    neutralAccent: Color(0xFF475569),
    colorScheme: ShadColorScheme(
      background: Color(0xFFF5F7FA),
      foreground: Color(0xFF151C28),
      card: cardSurface,
      cardForeground: Color(0xFF151C28),
      popover: cardSurface,
      popoverForeground: Color(0xFF151C28),
      primary: Color(0xFF1D4ED8),
      primaryForeground: Color(0xFFFFFFFF),
      secondary: Color(0xFFEAEEF5),
      secondaryForeground: Color(0xFF1E293B),
      muted: Color(0xFFEAEEF5),
      mutedForeground: Color(0xFF5A687C),
      accent: Color(0xFFE4EAF3),
      accentForeground: Color(0xFF151C28),
      destructive: destructiveAccent,
      destructiveForeground: Color(0xFFFFFFFF),
      border: Color(0xFFDCE3EE),
      input: Color(0xFFCFD8E6),
      ring: Color(0xFF1D4ED8),
      selection: Color(0xFFBFDBFE),
    ),
  );

  static const _stormwindDarkPalette = FoxyThemePalette(
    preset: FoxyThemePreset.stormwind,
    shellBackground: Color(0xFF0F141D),
    cardShadowColor: darkShadowColor,
    hoverShadowColor: darkHoverShadowColor,
    dialogBarrierColor: darkDialogBarrierColor,
    neutralAccent: Color(0xFF94A3B8),
    colorScheme: ShadColorScheme(
      background: Color(0xFF141B26),
      foreground: Color(0xFFF1F5F9),
      card: Color(0xFF1B2332),
      cardForeground: Color(0xFFF1F5F9),
      popover: Color(0xFF202A3B),
      popoverForeground: Color(0xFFF1F5F9),
      primary: Color(0xFF2D6DE6),
      primaryForeground: Color(0xFFFFFFFF),
      secondary: Color(0xFF232E40),
      secondaryForeground: Color(0xFFE2E8F0),
      muted: Color(0xFF232E40),
      mutedForeground: Color(0xFF94A3B8),
      accent: Color(0xFF283549),
      accentForeground: Color(0xFFF1F5F9),
      destructive: darkDestructiveAccent,
      destructiveForeground: Color(0xFFFFFFFF),
      border: Color(0xFF2C394E),
      input: Color(0xFF36455E),
      ring: Color(0xFF2D6DE6),
      selection: Color(0xFF1E3A6D),
    ),
  );

  static const _orgrimmarLightPalette = FoxyThemePalette(
    preset: FoxyThemePreset.orgrimmar,
    shellBackground: Color(0xFFF4EFEF),
    cardShadowColor: Color(0x0A1E1717),
    hoverShadowColor: Color(0x141E1717),
    dialogBarrierColor: Color(0x591E1717),
    neutralAccent: Color(0xFF5C4F4F),
    colorScheme: ShadColorScheme(
      background: Color(0xFFF9F6F6),
      foreground: Color(0xFF1E1717),
      card: cardSurface,
      cardForeground: Color(0xFF1E1717),
      popover: cardSurface,
      popoverForeground: Color(0xFF1E1717),
      primary: Color(0xFFB91C1C),
      primaryForeground: Color(0xFFFFFFFF),
      secondary: Color(0xFFF2EBEB),
      secondaryForeground: Color(0xFF2D2323),
      muted: Color(0xFFF2EBEB),
      mutedForeground: Color(0xFF726363),
      accent: Color(0xFFEDE4E4),
      accentForeground: Color(0xFF1E1717),
      destructive: destructiveAccent,
      destructiveForeground: Color(0xFFFFFFFF),
      border: Color(0xFFE7DCDC),
      input: Color(0xFFDECFCF),
      ring: Color(0xFFB91C1C),
      selection: Color(0xFFFECACA),
    ),
  );

  static const _orgrimmarDarkPalette = FoxyThemePalette(
    preset: FoxyThemePreset.orgrimmar,
    shellBackground: Color(0xFF151111),
    cardShadowColor: darkShadowColor,
    hoverShadowColor: darkHoverShadowColor,
    dialogBarrierColor: darkDialogBarrierColor,
    neutralAccent: Color(0xFFAC9B9B),
    colorScheme: ShadColorScheme(
      background: Color(0xFF1C1616),
      foreground: Color(0xFFF6F2F2),
      card: Color(0xFF241C1C),
      cardForeground: Color(0xFFF6F2F2),
      popover: Color(0xFF2A2121),
      popoverForeground: Color(0xFFF6F2F2),
      primary: Color(0xFFD12C2C),
      primaryForeground: Color(0xFFFFFFFF),
      secondary: Color(0xFF302525),
      secondaryForeground: Color(0xFFEAE1E1),
      muted: Color(0xFF302525),
      mutedForeground: Color(0xFFAC9B9B),
      accent: Color(0xFF382B2B),
      accentForeground: Color(0xFFF6F2F2),
      destructive: darkDestructiveAccent,
      destructiveForeground: Color(0xFFFFFFFF),
      border: Color(0xFF3D2F2F),
      input: Color(0xFF493939),
      ring: Color(0xFFD12C2C),
      selection: Color(0xFF5F1D1D),
    ),
  );

  static const _emeraldLightPalette = FoxyThemePalette(
    preset: FoxyThemePreset.emerald,
    shellBackground: Color(0xFFEEF3F0),
    cardShadowColor: Color(0x0A15201B),
    hoverShadowColor: Color(0x1415201B),
    dialogBarrierColor: Color(0x5915201B),
    neutralAccent: Color(0xFF475C51),
    colorScheme: ShadColorScheme(
      background: Color(0xFFF5F8F6),
      foreground: Color(0xFF15201B),
      card: cardSurface,
      cardForeground: Color(0xFF15201B),
      popover: cardSurface,
      popoverForeground: Color(0xFF15201B),
      primary: Color(0xFF047857),
      primaryForeground: Color(0xFFFFFFFF),
      secondary: Color(0xFFE9F0EC),
      secondaryForeground: Color(0xFF1D2E25),
      muted: Color(0xFFE9F0EC),
      mutedForeground: Color(0xFF586D62),
      accent: Color(0xFFE1EBE5),
      accentForeground: Color(0xFF15201B),
      destructive: destructiveAccent,
      destructiveForeground: Color(0xFFFFFFFF),
      border: Color(0xFFD8E4DD),
      input: Color(0xFFC9D9D0),
      ring: Color(0xFF047857),
      selection: Color(0xFFBBF7D0),
    ),
  );

  static const _emeraldDarkPalette = FoxyThemePalette(
    preset: FoxyThemePreset.emerald,
    shellBackground: Color(0xFF0F1613),
    cardShadowColor: darkShadowColor,
    hoverShadowColor: darkHoverShadowColor,
    dialogBarrierColor: darkDialogBarrierColor,
    neutralAccent: Color(0xFF93ACA0),
    colorScheme: ShadColorScheme(
      background: Color(0xFF141D19),
      foreground: Color(0xFFF0F6F3),
      card: Color(0xFF1A2620),
      cardForeground: Color(0xFFF0F6F3),
      popover: Color(0xFF202E27),
      popoverForeground: Color(0xFFF0F6F3),
      primary: Color(0xFF0B855B),
      primaryForeground: Color(0xFFFFFFFF),
      secondary: Color(0xFF23322B),
      secondaryForeground: Color(0xFFDFEBE5),
      muted: Color(0xFF23322B),
      mutedForeground: Color(0xFF93ACA0),
      accent: Color(0xFF293B32),
      accentForeground: Color(0xFFF0F6F3),
      destructive: darkDestructiveAccent,
      destructiveForeground: Color(0xFFFFFFFF),
      border: Color(0xFF2D4037),
      input: Color(0xFF374E43),
      ring: Color(0xFF0B855B),
      selection: Color(0xFF134E3A),
    ),
  );

  static const _dalaranLightPalette = FoxyThemePalette(
    preset: FoxyThemePreset.dalaran,
    shellBackground: Color(0xFFF1EFF6),
    cardShadowColor: Color(0x0A1B1726),
    hoverShadowColor: Color(0x141B1726),
    dialogBarrierColor: Color(0x591B1726),
    neutralAccent: Color(0xFF524B66),
    colorScheme: ShadColorScheme(
      background: Color(0xFFF7F6FA),
      foreground: Color(0xFF1B1726),
      card: cardSurface,
      cardForeground: Color(0xFF1B1726),
      popover: cardSurface,
      popoverForeground: Color(0xFF1B1726),
      primary: Color(0xFF6D28D9),
      primaryForeground: Color(0xFFFFFFFF),
      secondary: Color(0xFFECEAF4),
      secondaryForeground: Color(0xFF272136),
      muted: Color(0xFFECEAF4),
      mutedForeground: Color(0xFF67607A),
      accent: Color(0xFFE6E2F0),
      accentForeground: Color(0xFF1B1726),
      destructive: destructiveAccent,
      destructiveForeground: Color(0xFFFFFFFF),
      border: Color(0xFFDFDAEC),
      input: Color(0xFFD3CCE4),
      ring: Color(0xFF6D28D9),
      selection: Color(0xFFDDD6FE),
    ),
  );

  static const _dalaranDarkPalette = FoxyThemePalette(
    preset: FoxyThemePreset.dalaran,
    shellBackground: Color(0xFF13101A),
    cardShadowColor: darkShadowColor,
    hoverShadowColor: darkHoverShadowColor,
    dialogBarrierColor: darkDialogBarrierColor,
    neutralAccent: Color(0xFFA39BB8),
    colorScheme: ShadColorScheme(
      background: Color(0xFF191522),
      foreground: Color(0xFFF3F1F9),
      card: Color(0xFF221D2E),
      cardForeground: Color(0xFFF3F1F9),
      popover: Color(0xFF282236),
      popoverForeground: Color(0xFFF3F1F9),
      primary: Color(0xFF8344F0),
      primaryForeground: Color(0xFFFFFFFF),
      secondary: Color(0xFF2B253A),
      secondaryForeground: Color(0xFFE6E2F2),
      muted: Color(0xFF2B253A),
      mutedForeground: Color(0xFFA39BB8),
      accent: Color(0xFF332C44),
      accentForeground: Color(0xFFF3F1F9),
      destructive: darkDestructiveAccent,
      destructiveForeground: Color(0xFFFFFFFF),
      border: Color(0xFF372F4A),
      input: Color(0xFF433A5A),
      ring: Color(0xFF8344F0),
      selection: Color(0xFF3B1E70),
    ),
  );

  /// Default platform font family used when the user has not selected a custom
  /// font.
  static String get defaultFontFamily =>
      Platform.isWindows ? 'Microsoft YaHei UI' : ShadTextTheme().family;

  /// Builds a complete Material [ThemeData] directly from [shadTheme] without
  /// waiting for [ShadApp]'s delayed [AnimatedTheme] interpolation.
  static ThemeData buildMaterialTheme(
    ShadThemeData shadTheme, {
    FoxyThemePreset? preset,
  }) {
    final palette = preset != null
        ? paletteFor(preset, shadTheme.brightness)
        : _resolvePaletteForTheme(shadTheme, shadTheme.brightness);
    final colors = palette.colorScheme;
    final base = ThemeData(
      fontFamily: shadTheme.textTheme.family,
      brightness: shadTheme.brightness,
      scaffoldBackgroundColor: colors.background,
      colorScheme: ColorScheme(
        brightness: shadTheme.brightness,
        primary: colors.primary,
        onPrimary: colors.primaryForeground,
        secondary: colors.secondary,
        onSecondary: colors.secondaryForeground,
        error: colors.destructive,
        onError: colors.destructiveForeground,
        surface: colors.background,
        onSurface: colors.foreground,
      ),
      dividerTheme: DividerThemeData(
        color: shadTheme.separatorTheme.color ?? colors.border,
        thickness: shadTheme.separatorTheme.thickness ?? 1,
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: colors.primary,
        selectionColor: colors.selection,
        selectionHandleColor: colors.primary,
      ),
      iconTheme: IconThemeData(size: FoxyIconSize.md, color: colors.foreground),
      scrollbarTheme: ScrollbarThemeData(
        crossAxisMargin: 1,
        mainAxisMargin: 1,
        thickness: const WidgetStatePropertyAll(8),
        radius: const Radius.circular(FoxyRadius.md),
        thumbColor: WidgetStatePropertyAll(colors.border),
      ),
    );
    return _applyMaterialTokens(
      base: base,
      palette: palette,
      fallback: shadTheme.textTheme.p.fontFamilyFallback,
    );
  }

  /// Resolves the card shadow color for the active theme preset and brightness.
  static Color cardShadowColorOf(BuildContext context) {
    return paletteOf(context).cardShadowColor;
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

  /// Builds the dark [ShadThemeData] for [preset].
  static ShadThemeData dark({
    FoxyThemePreset preset = FoxyThemePreset.foxy,
    String? fontFamily,
  }) => _buildTheme(
    brightness: Brightness.dark,
    palette: paletteFor(preset, Brightness.dark),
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

  /// Resolves the dialog modal barrier color for the active theme preset and
  /// brightness.
  static Color dialogBarrierColorOf(BuildContext context) {
    return paletteOf(context).dialogBarrierColor;
  }

  /// Resolves the hovered card shadow color for the active theme preset and
  /// brightness.
  static Color hoverShadowColorOf(BuildContext context) {
    return paletteOf(context).hoverShadowColor;
  }

  /// Resolves the blue informational accent for [brightness].
  static Color infoAccentFor(Brightness brightness) {
    return brightness == Brightness.dark ? darkInfoAccent : infoAccent;
  }

  /// Resolves the blue informational accent for the active theme brightness.
  static Color infoAccentOf(BuildContext context) {
    return infoAccentFor(ShadTheme.of(context).brightness);
  }

  /// Builds the light [ShadThemeData] for [preset].
  static ShadThemeData light({
    FoxyThemePreset preset = FoxyThemePreset.foxy,
    String? fontFamily,
  }) => _buildTheme(
    brightness: Brightness.light,
    palette: paletteFor(preset, Brightness.light),
    fontFamily: fontFamily,
  );

  /// Aligns the underlying Material [ThemeData] with [FoxyTheme] tokens so
  /// Material widgets (Scaffold, IconButton, Divider) match shadcn_ui and
  /// carry the active [FoxyThemePalette] extension.
  static ThemeData materialTheme(
    BuildContext context,
    ThemeData base, {
    FoxyThemePreset? preset,
  }) {
    final shadTheme = ShadTheme.maybeOf(context);
    final palette = preset != null
        ? paletteFor(preset, base.brightness)
        : _resolvePaletteForTheme(shadTheme, base.brightness);
    return _applyMaterialTokens(
      base: base,
      palette: palette,
      fallback: shadTheme?.textTheme.p.fontFamilyFallback,
    );
  }

  /// Resolves the neutral fallback accent for the active theme preset and
  /// brightness.
  static Color neutralAccentOf(BuildContext context) {
    return paletteOf(context).neutralAccent;
  }

  /// Returns the static [FoxyThemePalette] for [preset] at [brightness].
  static FoxyThemePalette paletteFor(
    FoxyThemePreset preset,
    Brightness brightness,
  ) {
    final isDark = brightness == Brightness.dark;
    return switch (preset) {
      FoxyThemePreset.foxy => isDark ? _foxyDarkPalette : _foxyLightPalette,
      FoxyThemePreset.stormwind =>
        isDark ? _stormwindDarkPalette : _stormwindLightPalette,
      FoxyThemePreset.orgrimmar =>
        isDark ? _orgrimmarDarkPalette : _orgrimmarLightPalette,
      FoxyThemePreset.emerald =>
        isDark ? _emeraldDarkPalette : _emeraldLightPalette,
      FoxyThemePreset.dalaran =>
        isDark ? _dalaranDarkPalette : _dalaranLightPalette,
    };
  }

  /// Resolves the active [FoxyThemePalette] from Material [ThemeExtension],
  /// falling back to matching the nearest [ShadTheme] when `materialTheme` was
  /// not wired in isolated widget tests.
  static FoxyThemePalette paletteOf(BuildContext context) {
    final extension = Theme.of(context).extension<FoxyThemePalette>();
    if (extension != null) return extension;
    final shadTheme = ShadTheme.of(context);
    return _resolvePaletteForTheme(shadTheme, shadTheme.brightness);
  }

  /// Resolves the navigation chrome background for the active theme preset and
  /// brightness.
  static Color shellBackgroundOf(BuildContext context) {
    return paletteOf(context).shellBackground;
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

  static ThemeData _applyMaterialTokens({
    required ThemeData base,
    required FoxyThemePalette palette,
    required List<String>? fallback,
  }) {
    final colors = palette.colorScheme;
    return base.copyWith(
      scaffoldBackgroundColor: colors.background,
      canvasColor: colors.card,
      dividerColor: colors.border,
      extensions: [
        ...base.extensions.values.where((ext) => ext is! FoxyThemePalette),
        palette,
      ],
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

  static ShadThemeData _buildTheme({
    required Brightness brightness,
    required FoxyThemePalette palette,
    String? fontFamily,
  }) {
    final colorScheme = palette.colorScheme;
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
            color: palette.cardShadowColor,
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

  static FoxyThemePalette _resolvePaletteForTheme(
    ShadThemeData? shadTheme,
    Brightness brightness,
  ) {
    if (shadTheme != null) {
      final scheme = shadTheme.colorScheme;
      final matched = FoxyThemePreset.values
          .map((preset) => paletteFor(preset, brightness))
          .where(
            (candidate) =>
                candidate.colorScheme.primary == scheme.primary &&
                candidate.colorScheme.background == scheme.background,
          )
          .firstOrNull;
      if (matched != null) return matched;
    }
    return paletteFor(FoxyThemePreset.foxy, brightness);
  }
}
