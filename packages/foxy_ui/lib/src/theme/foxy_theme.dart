import 'dart:io';

import 'package:flutter/material.dart';
import 'package:foxy_ui/src/theme/foxy_color_scheme.dart';
import 'package:foxy_ui/src/theme/foxy_theme_data.dart';
import 'package:foxy_ui/src/theme/foxy_theme_mode.dart';
import 'package:foxy_ui/src/theme/foxy_theme_preset.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Unified visual design system and theme entrypoint for Foxy.
///
/// Owns both compile-time static visual tokens (font sizes, icon sizes, corner
/// radii, spacing tiers, and transparent sentinel) and runtime theme builders
/// for all [FoxyThemePreset] palettes across light and dark modes.
abstract final class FoxyTheme {
  /// Subtle alpha for tinted badges, selected surfaces, and soft fills.
  static const double alphaSubtle = 0.12;

  /// Medium alpha for disabled states, soft borders, readonly panels, and scrims.
  static const double alphaMuted = 0.40;

  /// Strong alpha for table headers, secondary ink, subtle dividers, and hover fills.
  static const double alphaStrong = 0.72;

  /// Extra-small inline icon button size inside input trailing slots.
  static const double buttonSizeXs = 20;

  /// Small compact icon or segmented button size.
  static const double buttonSizeSm = 28;

  /// Medium button size for `ShadButtonSize.sm` and standalone icon buttons.
  static const double buttonSizeMd = 32;

  /// Large (default desktop control) button height for `ShadButtonSize.regular`,
  /// aligned with `ShadInput`.
  static const double buttonSizeLg = 36;

  /// Secondary captions, table headers, form labels, badges, and timestamps.
  static const double fontSizeSmall = 12;

  /// Body text, interactive controls, and section/card headings (via weight).
  static const double fontSizeBody = 14;

  /// Primary page headings (`FoxyHeader` and standalone page titles).
  static const double fontSizeTitle = 20;

  /// Regular body text weight.
  static const FontWeight fontWeightRegular = FontWeight.w400;

  /// Emphasis weight for labels, hover states, and compact headings.
  static const FontWeight fontWeightMedium = FontWeight.w500;

  /// Weight for section and card headings.
  static const FontWeight fontWeightSemibold = FontWeight.w600;

  /// Compact inline icons.
  static const double iconSizeSm = 14;

  /// Standard UI action and navigation icons.
  static const double iconSizeMd = 16;

  /// Compact line height for dense badges, headings, and single-line labels.
  static const double lineHeightCompact = 1.4;

  /// Standard reading line height for body copy, descriptions, and multi-line fields.
  static const double lineHeightBody = 1.5;

  /// Fast motion for color, opacity, and shadow feedback (hover, focus).
  static const Duration motionFast = Duration(milliseconds: 120);

  /// Standard motion for spatial changes (size, position, expansion).
  static const Duration motionNormal = Duration(milliseconds: 200);

  /// Standard easing curve for all UI transitions.
  static const Curve motionCurve = Curves.easeOutCubic;

  /// Compact radius for checkboxes, badges, kbd chips, pagination, and icons.
  static const double radiusSm = 4;

  /// Standard radius for inputs, buttons, tables, panels, cards, and sidebar.
  static const double radiusMd = 8;

  /// Soft outer radius for floating composite containers and hero emblems.
  static const double radiusLg = 12;

  /// Tight spacing between closely paired micro-elements.
  static const double spacingXs = 4;

  /// Compact intra-group spacing, form row gaps, and list row vertical padding.
  static const double spacingSm = 8;

  /// Control and list-row horizontal padding, compact card grids, and nav items.
  static const double spacingMd = 12;

  /// Standard section spacing, page gutters, and card padding.
  static const double spacingLg = 16;

  /// Spacious dialog/sheet padding and wide reading-area gutters.
  static const double spacingXl = 24;

  /// Empty-state vertical breathing room.
  static const double spacing2xl = 32;

  /// Fully transparent color token used in place of raw `Colors.transparent`.
  static const Color transparent = Color(0x00000000);

  static const _cardSurfaceLight = Color(0xFFFFFFFF);
  static const _whiteForeground = Color(0xFFFFFFFF);

  static const _lightWarningAccent = Color(0xFFD97706);
  static const _lightSuccessAccent = Color(0xFF16A34A);
  static const _lightInfoAccent = Color(0xFF2563EB);
  static const _lightDestructiveAccent = Color(0xFFDC2626);

  static const _darkWarningAccent = Color(0xFFF59E0B);
  static const _darkSuccessAccent = Color(0xFF22C55E);
  static const _darkInfoAccent = Color(0xFF3B82F6);
  static const _darkDestructiveAccent = Color(0xFFEF4444);

  static const _foxyLightColors = FoxyColorScheme(
    brightness: Brightness.light,
    background: Color(0xFFF8F7F6),
    foreground: Color(0xFF1A1716),
    card: _cardSurfaceLight,
    cardForeground: Color(0xFF1A1716),
    popover: _cardSurfaceLight,
    popoverForeground: Color(0xFF1A1716),
    primary: Color(0xFFE4601E),
    primaryForeground: _whiteForeground,
    secondary: Color(0xFFF2F0EE),
    secondaryForeground: Color(0xFF292524),
    muted: Color(0xFFF2F0EE),
    mutedForeground: Color(0xFF716B66),
    accent: Color(0xFFEEECE9),
    accentForeground: Color(0xFF1A1716),
    destructive: _lightDestructiveAccent,
    destructiveForeground: _whiteForeground,
    border: Color(0xFFE6E2DE),
    input: Color(0xFFE2DDD8),
    ring: Color(0xFFE4601E),
    selection: Color(0xFFFDD8C2),
    shellBackground: Color(0xFFF3F1EF),
    secondaryAccent: Color(0xFF4F46E5),
    neutralAccent: Color(0xFF57534E),
    successAccent: _lightSuccessAccent,
    warningAccent: _lightWarningAccent,
    infoAccent: _lightInfoAccent,
    cardShadowColor: Color(0x0A1A1716),
    hoverShadowColor: Color(0x141A1716),
    dialogBarrierColor: Color(0x591A1716),
  );

  static const _foxyDarkColors = FoxyColorScheme(
    brightness: Brightness.dark,
    background: Color(0xFF1A1716),
    foreground: Color(0xFFF5F3F1),
    card: Color(0xFF231F1E),
    cardForeground: Color(0xFFF5F3F1),
    popover: Color(0xFF272321),
    popoverForeground: Color(0xFFF5F3F1),
    primary: Color(0xFFF07332),
    primaryForeground: _whiteForeground,
    secondary: Color(0xFF2C2725),
    secondaryForeground: Color(0xFFE7E3DF),
    muted: Color(0xFF2C2725),
    mutedForeground: Color(0xFFA69E98),
    accent: Color(0xFF312C29),
    accentForeground: Color(0xFFF5F3F1),
    destructive: _darkDestructiveAccent,
    destructiveForeground: _whiteForeground,
    border: Color(0xFF332E2B),
    input: Color(0xFF3D3734),
    ring: Color(0xFFF07332),
    selection: Color(0xFF5C2D14),
    shellBackground: Color(0xFF141211),
    secondaryAccent: Color(0xFF818CF8),
    neutralAccent: Color(0xFFA69E98),
    successAccent: _darkSuccessAccent,
    warningAccent: _darkWarningAccent,
    infoAccent: _darkInfoAccent,
    cardShadowColor: Color(0x330B0908),
    hoverShadowColor: Color(0x400B0908),
    dialogBarrierColor: Color(0x8A0B0908),
  );

  static const _stormwindLightColors = FoxyColorScheme(
    brightness: Brightness.light,
    background: Color(0xFFF5F7FA),
    foreground: Color(0xFF151C28),
    card: _cardSurfaceLight,
    cardForeground: Color(0xFF151C28),
    popover: _cardSurfaceLight,
    popoverForeground: Color(0xFF151C28),
    primary: Color(0xFF1D4ED8),
    primaryForeground: _whiteForeground,
    secondary: Color(0xFFEAEEF5),
    secondaryForeground: Color(0xFF1E293B),
    muted: Color(0xFFEAEEF5),
    mutedForeground: Color(0xFF5A687C),
    accent: Color(0xFFE4EAF3),
    accentForeground: Color(0xFF151C28),
    destructive: _lightDestructiveAccent,
    destructiveForeground: _whiteForeground,
    border: Color(0xFFDCE3EE),
    input: Color(0xFFCFD8E6),
    ring: Color(0xFF1D4ED8),
    selection: Color(0xFFBFDBFE),
    shellBackground: Color(0xFFEEF2F7),
    secondaryAccent: Color(0xFFB45309),
    neutralAccent: Color(0xFF475569),
    successAccent: _lightSuccessAccent,
    warningAccent: _lightWarningAccent,
    infoAccent: _lightInfoAccent,
    cardShadowColor: Color(0x0A151C28),
    hoverShadowColor: Color(0x14151C28),
    dialogBarrierColor: Color(0x59151C28),
  );

  static const _stormwindDarkColors = FoxyColorScheme(
    brightness: Brightness.dark,
    background: Color(0xFF141B26),
    foreground: Color(0xFFF1F5F9),
    card: Color(0xFF1B2332),
    cardForeground: Color(0xFFF1F5F9),
    popover: Color(0xFF202A3B),
    popoverForeground: Color(0xFFF1F5F9),
    primary: Color(0xFF2D6DE6),
    primaryForeground: _whiteForeground,
    secondary: Color(0xFF232E40),
    secondaryForeground: Color(0xFFE2E8F0),
    muted: Color(0xFF232E40),
    mutedForeground: Color(0xFF94A3B8),
    accent: Color(0xFF283549),
    accentForeground: Color(0xFFF1F5F9),
    destructive: _darkDestructiveAccent,
    destructiveForeground: _whiteForeground,
    border: Color(0xFF2C394E),
    input: Color(0xFF36455E),
    ring: Color(0xFF2D6DE6),
    selection: Color(0xFF1E3A6D),
    shellBackground: Color(0xFF0F141D),
    secondaryAccent: Color(0xFFF59E0B),
    neutralAccent: Color(0xFF94A3B8),
    successAccent: _darkSuccessAccent,
    warningAccent: _darkWarningAccent,
    infoAccent: _darkInfoAccent,
    cardShadowColor: Color(0x33070B12),
    hoverShadowColor: Color(0x40070B12),
    dialogBarrierColor: Color(0x8A070B12),
  );

  static const _orgrimmarLightColors = FoxyColorScheme(
    brightness: Brightness.light,
    background: Color(0xFFF9F6F6),
    foreground: Color(0xFF1E1717),
    card: _cardSurfaceLight,
    cardForeground: Color(0xFF1E1717),
    popover: _cardSurfaceLight,
    popoverForeground: Color(0xFF1E1717),
    primary: Color(0xFFB91C1C),
    primaryForeground: _whiteForeground,
    secondary: Color(0xFFF2EBEB),
    secondaryForeground: Color(0xFF2D2323),
    muted: Color(0xFFF2EBEB),
    mutedForeground: Color(0xFF726363),
    accent: Color(0xFFEDE4E4),
    accentForeground: Color(0xFF1E1717),
    destructive: _lightDestructiveAccent,
    destructiveForeground: _whiteForeground,
    border: Color(0xFFE7DCDC),
    input: Color(0xFFDECFCF),
    ring: Color(0xFFB91C1C),
    selection: Color(0xFFFECACA),
    shellBackground: Color(0xFFF4EFEF),
    secondaryAccent: Color(0xFF0F766E),
    neutralAccent: Color(0xFF5C4F4F),
    successAccent: _lightSuccessAccent,
    warningAccent: _lightWarningAccent,
    infoAccent: _lightInfoAccent,
    cardShadowColor: Color(0x0A1E1717),
    hoverShadowColor: Color(0x141E1717),
    dialogBarrierColor: Color(0x591E1717),
  );

  static const _orgrimmarDarkColors = FoxyColorScheme(
    brightness: Brightness.dark,
    background: Color(0xFF1C1616),
    foreground: Color(0xFFF6F2F2),
    card: Color(0xFF241C1C),
    cardForeground: Color(0xFFF6F2F2),
    popover: Color(0xFF2A2121),
    popoverForeground: Color(0xFFF6F2F2),
    primary: Color(0xFFD12C2C),
    primaryForeground: _whiteForeground,
    secondary: Color(0xFF302525),
    secondaryForeground: Color(0xFFEAE1E1),
    muted: Color(0xFF302525),
    mutedForeground: Color(0xFFAC9B9B),
    accent: Color(0xFF382B2B),
    accentForeground: Color(0xFFF6F2F2),
    destructive: _darkDestructiveAccent,
    destructiveForeground: _whiteForeground,
    border: Color(0xFF3D2F2F),
    input: Color(0xFF493939),
    ring: Color(0xFFD12C2C),
    selection: Color(0xFF5F1D1D),
    shellBackground: Color(0xFF151111),
    secondaryAccent: Color(0xFF2DD4BF),
    neutralAccent: Color(0xFFAC9B9B),
    successAccent: _darkSuccessAccent,
    warningAccent: _darkWarningAccent,
    infoAccent: _darkInfoAccent,
    cardShadowColor: Color(0x33100808),
    hoverShadowColor: Color(0x40100808),
    dialogBarrierColor: Color(0x8A100808),
  );

  static const _emeraldLightColors = FoxyColorScheme(
    brightness: Brightness.light,
    background: Color(0xFFF5F8F6),
    foreground: Color(0xFF15201B),
    card: _cardSurfaceLight,
    cardForeground: Color(0xFF15201B),
    popover: _cardSurfaceLight,
    popoverForeground: Color(0xFF15201B),
    primary: Color(0xFF047857),
    primaryForeground: _whiteForeground,
    secondary: Color(0xFFE9F0EC),
    secondaryForeground: Color(0xFF1D2E25),
    muted: Color(0xFFE9F0EC),
    mutedForeground: Color(0xFF586D62),
    accent: Color(0xFFE1EBE5),
    accentForeground: Color(0xFF15201B),
    destructive: _lightDestructiveAccent,
    destructiveForeground: _whiteForeground,
    border: Color(0xFFD8E4DD),
    input: Color(0xFFC9D9D0),
    ring: Color(0xFF047857),
    selection: Color(0xFFBBF7D0),
    shellBackground: Color(0xFFEEF3F0),
    secondaryAccent: Color(0xFF7C3AED),
    neutralAccent: Color(0xFF475C51),
    successAccent: _lightSuccessAccent,
    warningAccent: _lightWarningAccent,
    infoAccent: _lightInfoAccent,
    cardShadowColor: Color(0x0A15201B),
    hoverShadowColor: Color(0x1415201B),
    dialogBarrierColor: Color(0x5915201B),
  );

  static const _emeraldDarkColors = FoxyColorScheme(
    brightness: Brightness.dark,
    background: Color(0xFF141D19),
    foreground: Color(0xFFF0F6F3),
    card: Color(0xFF1A2620),
    cardForeground: Color(0xFFF0F6F3),
    popover: Color(0xFF202E27),
    popoverForeground: Color(0xFFF0F6F3),
    primary: Color(0xFF0B855B),
    primaryForeground: _whiteForeground,
    secondary: Color(0xFF23322B),
    secondaryForeground: Color(0xFFDFEBE5),
    muted: Color(0xFF23322B),
    mutedForeground: Color(0xFF93ACA0),
    accent: Color(0xFF293B32),
    accentForeground: Color(0xFFF0F6F3),
    destructive: _darkDestructiveAccent,
    destructiveForeground: _whiteForeground,
    border: Color(0xFF2D4037),
    input: Color(0xFF374E43),
    ring: Color(0xFF0B855B),
    selection: Color(0xFF134E3A),
    shellBackground: Color(0xFF0F1613),
    secondaryAccent: Color(0xFFA78BFA),
    neutralAccent: Color(0xFF93ACA0),
    successAccent: _darkSuccessAccent,
    warningAccent: _darkWarningAccent,
    infoAccent: _darkInfoAccent,
    cardShadowColor: Color(0x33070E0B),
    hoverShadowColor: Color(0x40070E0B),
    dialogBarrierColor: Color(0x8A070E0B),
  );

  static const _dalaranLightColors = FoxyColorScheme(
    brightness: Brightness.light,
    background: Color(0xFFF7F6FA),
    foreground: Color(0xFF1B1726),
    card: _cardSurfaceLight,
    cardForeground: Color(0xFF1B1726),
    popover: _cardSurfaceLight,
    popoverForeground: Color(0xFF1B1726),
    primary: Color(0xFF6D28D9),
    primaryForeground: _whiteForeground,
    secondary: Color(0xFFECEAF4),
    secondaryForeground: Color(0xFF272136),
    muted: Color(0xFFECEAF4),
    mutedForeground: Color(0xFF67607A),
    accent: Color(0xFFE6E2F0),
    accentForeground: Color(0xFF1B1726),
    destructive: _lightDestructiveAccent,
    destructiveForeground: _whiteForeground,
    border: Color(0xFFDFDAEC),
    input: Color(0xFFD3CCE4),
    ring: Color(0xFF6D28D9),
    selection: Color(0xFFDDD6FE),
    shellBackground: Color(0xFFF1EFF6),
    secondaryAccent: Color(0xFF0E7490),
    neutralAccent: Color(0xFF524B66),
    successAccent: _lightSuccessAccent,
    warningAccent: _lightWarningAccent,
    infoAccent: _lightInfoAccent,
    cardShadowColor: Color(0x0A1B1726),
    hoverShadowColor: Color(0x141B1726),
    dialogBarrierColor: Color(0x591B1726),
  );

  static const _dalaranDarkColors = FoxyColorScheme(
    brightness: Brightness.dark,
    background: Color(0xFF191522),
    foreground: Color(0xFFF3F1F9),
    card: Color(0xFF221D2E),
    cardForeground: Color(0xFFF3F1F9),
    popover: Color(0xFF282236),
    popoverForeground: Color(0xFFF3F1F9),
    primary: Color(0xFF8344F0),
    primaryForeground: _whiteForeground,
    secondary: Color(0xFF2B253A),
    secondaryForeground: Color(0xFFE6E2F2),
    muted: Color(0xFF2B253A),
    mutedForeground: Color(0xFFA39BB8),
    accent: Color(0xFF332C44),
    accentForeground: Color(0xFFF3F1F9),
    destructive: _darkDestructiveAccent,
    destructiveForeground: _whiteForeground,
    border: Color(0xFF372F4A),
    input: Color(0xFF433A5A),
    ring: Color(0xFF8344F0),
    selection: Color(0xFF3B1E70),
    shellBackground: Color(0xFF13101A),
    secondaryAccent: Color(0xFF22D3EE),
    neutralAccent: Color(0xFFA39BB8),
    successAccent: _darkSuccessAccent,
    warningAccent: _darkWarningAccent,
    infoAccent: _darkInfoAccent,
    cardShadowColor: Color(0x330B0812),
    hoverShadowColor: Color(0x400B0812),
    dialogBarrierColor: Color(0x8A0B0812),
  );

  static const _defaultRadius = BorderRadius.all(Radius.circular(radiusMd));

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
    final resolvedPreset = preset ?? _inferPreset(shadTheme);
    final colors = colorsFor(resolvedPreset, shadTheme.brightness);
    final themeData = FoxyThemeData(
      preset: resolvedPreset,
      brightness: shadTheme.brightness,
      colors: colors,
      textTheme: shadTheme.textTheme,
      radius: shadTheme.radius,
    );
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
        secondaryContainer: colors.secondary,
        onSecondaryContainer: colors.secondaryForeground,
        error: colors.destructive,
        onError: colors.destructiveForeground,
        surface: colors.background,
        onSurface: colors.foreground,
        surfaceContainer: colors.accent,
        outline: colors.border,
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
      iconTheme: IconThemeData(size: iconSizeMd, color: colors.foreground),
      scrollbarTheme: ScrollbarThemeData(
        crossAxisMargin: 1,
        mainAxisMargin: 1,
        thickness: const WidgetStatePropertyAll(8),
        radius: const Radius.circular(radiusMd),
        thumbColor: WidgetStatePropertyAll(colors.border),
      ),
    );
    return _applyMaterialTokens(
      base: base,
      themeData: themeData,
      fallback: shadTheme.textTheme.p.fontFamilyFallback,
    );
  }

  /// Subtle resting shadow for cards and sticky bars.
  static List<BoxShadow> cardShadow(
    FoxyColorScheme colors, {
    Offset offset = const Offset(0, 1),
  }) {
    return [
      BoxShadow(color: colors.cardShadowColor, blurRadius: 6, offset: offset),
    ];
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

  /// Returns the static [FoxyColorScheme] for [preset] at [brightness].
  static FoxyColorScheme colorsFor(
    FoxyThemePreset preset,
    Brightness brightness,
  ) {
    final isDark = brightness == Brightness.dark;
    return switch (preset) {
      FoxyThemePreset.foxy => isDark ? _foxyDarkColors : _foxyLightColors,
      FoxyThemePreset.stormwind =>
        isDark ? _stormwindDarkColors : _stormwindLightColors,
      FoxyThemePreset.orgrimmar =>
        isDark ? _orgrimmarDarkColors : _orgrimmarLightColors,
      FoxyThemePreset.emerald =>
        isDark ? _emeraldDarkColors : _emeraldLightColors,
      FoxyThemePreset.dalaran =>
        isDark ? _dalaranDarkColors : _dalaranLightColors,
    };
  }

  /// Convenience accessor for the active [FoxyColorScheme].
  static FoxyColorScheme colorsOf(BuildContext context) => of(context).colors;

  /// Builds the dark [ShadThemeData] for [preset].
  static ShadThemeData dark({
    FoxyThemePreset preset = FoxyThemePreset.foxy,
    String? fontFamily,
  }) => _buildShadTheme(
    brightness: Brightness.dark,
    colors: colorsFor(preset, Brightness.dark),
    fontFamily: fontFamily,
  );

  /// Builds a standalone [FoxyThemeData] for [preset] and [brightness].
  static FoxyThemeData dataFor(
    FoxyThemePreset preset,
    Brightness brightness, {
    String? fontFamily,
  }) {
    return FoxyThemeData(
      preset: preset,
      brightness: brightness,
      colors: colorsFor(preset, brightness),
      textTheme: _buildTextTheme(fontFamily: fontFamily),
      radius: _defaultRadius,
    );
  }

  /// Elevated shadow for hovered cards and floating controls.
  static List<BoxShadow> elevatedShadow(FoxyColorScheme colors) {
    return [
      BoxShadow(
        color: colors.hoverShadowColor,
        blurRadius: 12,
        offset: const Offset(0, 3),
      ),
    ];
  }

  /// Resolves the WoW item quality color for [quality] using [FoxyTheme.of].
  static Color itemQualityColorOf(BuildContext context, int quality) {
    return of(context).colors.itemQuality(quality);
  }

  /// Builds the light [ShadThemeData] for [preset].
  static ShadThemeData light({
    FoxyThemePreset preset = FoxyThemePreset.foxy,
    String? fontFamily,
  }) => _buildShadTheme(
    brightness: Brightness.light,
    colors: colorsFor(preset, Brightness.light),
    fontFamily: fontFamily,
  );

  /// Aligns the underlying Material [ThemeData] with [FoxyTheme] tokens so
  /// Material widgets (Scaffold, IconButton, Divider, progress indicators)
  /// match `shadcn_ui` and carry the active [FoxyThemeData] extension.
  static ThemeData materialTheme(
    BuildContext context,
    ThemeData base, {
    FoxyThemePreset? preset,
  }) {
    final shadTheme = ShadTheme.maybeOf(context);
    final resolvedPreset = preset ?? _inferPreset(shadTheme);
    final colors = colorsFor(resolvedPreset, base.brightness);
    final themeData = FoxyThemeData(
      preset: resolvedPreset,
      brightness: base.brightness,
      colors: colors,
      textTheme: shadTheme?.textTheme ?? _buildTextTheme(),
      radius: shadTheme?.radius ?? _defaultRadius,
    );
    return _applyMaterialTokens(
      base: base,
      themeData: themeData,
      fallback: shadTheme?.textTheme.p.fontFamilyFallback,
    );
  }

  /// Resolves the active [FoxyThemeData] from the widget tree.
  ///
  /// Reads the Material [ThemeExtension] first, falling back to the nearest
  /// [ShadTheme] or Material [Theme] brightness so isolated widget tests
  /// without full app wiring continue to resolve consistent tokens.
  static FoxyThemeData of(BuildContext context) {
    final materialTheme = Theme.of(context);
    final extension = materialTheme.extension<FoxyThemeData>();
    if (extension != null) return extension;

    final shadTheme = ShadTheme.maybeOf(context);
    if (shadTheme != null) {
      final preset = _inferPreset(shadTheme);
      return FoxyThemeData(
        preset: preset,
        brightness: shadTheme.brightness,
        colors: colorsFor(preset, shadTheme.brightness),
        textTheme: shadTheme.textTheme,
        radius: shadTheme.radius,
      );
    }

    return dataFor(FoxyThemePreset.foxy, materialTheme.brightness);
  }

  /// Maps persisted [FoxyThemeMode] preference to Flutter's [ThemeMode].
  static ThemeMode toThemeMode(FoxyThemeMode mode) {
    return switch (mode) {
      FoxyThemeMode.system => ThemeMode.system,
      FoxyThemeMode.light => ThemeMode.light,
      FoxyThemeMode.dark => ThemeMode.dark,
    };
  }

  static ThemeData _applyMaterialTokens({
    required ThemeData base,
    required FoxyThemeData themeData,
    required List<String>? fallback,
  }) {
    final colors = themeData.colors;
    return base.copyWith(
      scaffoldBackgroundColor: colors.background,
      canvasColor: colors.card,
      dividerColor: colors.border,
      dividerTheme: DividerThemeData(
        space: 1,
        thickness: 1,
        color: colors.border,
      ),
      extensions: [
        ...base.extensions.values.where((ext) => ext is! FoxyThemeData),
        themeData,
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
        secondary: colors.secondary,
        onSecondary: colors.secondaryForeground,
        secondaryContainer: colors.secondary,
        onSecondaryContainer: colors.secondaryForeground,
        surface: colors.card,
        onSurface: colors.foreground,
        surfaceContainer: colors.accent,
        outline: colors.border,
        error: colors.destructive,
        onError: colors.destructiveForeground,
      ),
    );
  }

  static ShadThemeData _buildShadTheme({
    required Brightness brightness,
    required FoxyColorScheme colors,
    String? fontFamily,
  }) {
    final colorScheme = colors.toShadColorScheme();
    final textTheme = _buildTextTheme(fontFamily: fontFamily);

    return ShadThemeData(
      brightness: brightness,
      colorScheme: colorScheme,
      radius: _defaultRadius,
      buttonSizesTheme: const ShadButtonSizesTheme(
        regular: ShadButtonSizeTheme(
          height: buttonSizeLg,
          padding: EdgeInsets.symmetric(
            horizontal: spacingLg,
            vertical: spacingSm,
          ),
        ),
        sm: ShadButtonSizeTheme(
          height: buttonSizeMd,
          padding: EdgeInsets.symmetric(horizontal: spacingMd),
        ),
        lg: ShadButtonSizeTheme(
          height: buttonSizeLg,
          padding: EdgeInsets.symmetric(
            horizontal: spacingXl,
            vertical: spacingSm,
          ),
        ),
        icon: ShadButtonSizeTheme(
          height: buttonSizeMd,
          width: buttonSizeMd,
          padding: EdgeInsets.zero,
        ),
      ),
      outlineButtonTheme: ShadButtonTheme(
        foregroundColor: colorScheme.foreground,
        hoverForegroundColor: colorScheme.accentForeground,
        hoverBackgroundColor: colorScheme.accent,
      ),
      ghostButtonTheme: ShadButtonTheme(
        foregroundColor: colorScheme.foreground,
        hoverForegroundColor: colorScheme.accentForeground,
        hoverBackgroundColor: colorScheme.accent,
      ),
      inputTheme: const ShadInputTheme(
        // 7px vertical padding aligns ShadInput to buttonSizeLg (36px).
        padding: EdgeInsets.symmetric(horizontal: spacingMd, vertical: 7),
      ),
      sonnerTheme: const ShadSonnerTheme(alignment: Alignment.topCenter),
      textTheme: textTheme,
      cardTheme: ShadCardTheme(
        backgroundColor: colorScheme.card,
        padding: const EdgeInsets.all(spacingLg),
        radius: _defaultRadius,
        border: ShadBorder.all(color: colorScheme.border, width: 1),
        shadows: cardShadow(colors),
      ),
      primaryDialogTheme: ShadDialogTheme(
        backgroundColor: colorScheme.card,
        padding: const EdgeInsets.all(spacingXl),
        gap: spacingSm,
        actionsAxis: Axis.horizontal,
        actionsMainAxisSize: MainAxisSize.max,
        actionsMainAxisAlignment: MainAxisAlignment.end,
        expandActionsWhenTiny: false,
        actionsGap: spacingSm,
      ),
      alertDialogTheme: ShadDialogTheme(
        backgroundColor: colorScheme.card,
        padding: const EdgeInsets.all(spacingXl),
        gap: spacingSm,
        actionsAxis: Axis.horizontal,
        actionsMainAxisSize: MainAxisSize.max,
        actionsMainAxisAlignment: MainAxisAlignment.end,
        expandActionsWhenTiny: false,
        actionsGap: spacingSm,
      ),
      sheetTheme: ShadSheetTheme(
        backgroundColor: colorScheme.card,
        padding: const EdgeInsets.all(spacingXl),
        gap: spacingSm,
        actionsAxis: Axis.horizontal,
        actionsMainAxisSize: MainAxisSize.max,
        actionsMainAxisAlignment: MainAxisAlignment.end,
        expandActionsWhenTiny: false,
      ),
      checkboxTheme: ShadCheckboxTheme(
        decoration: ShadDecoration(
          border: ShadBorder.all(
            color: colorScheme.primary,
            radius: const BorderRadius.all(Radius.circular(radiusSm)),
            width: 1,
          ),
        ),
      ),
    );
  }

  static ShadTextTheme _buildTextTheme({String? fontFamily}) {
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
    return textTheme;
  }

  static FoxyThemePreset _inferPreset(ShadThemeData? shadTheme) {
    if (shadTheme != null) {
      final scheme = shadTheme.colorScheme;
      final matched = FoxyThemePreset.values.where((preset) {
        final candidate = colorsFor(preset, shadTheme.brightness);
        return candidate.primary == scheme.primary &&
            candidate.background == scheme.background;
      }).firstOrNull;
      if (matched != null) return matched;
    }
    return FoxyThemePreset.foxy;
  }
}
