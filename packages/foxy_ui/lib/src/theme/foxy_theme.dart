import 'dart:io';

import 'package:flutter/material.dart';
import 'package:foxy_ui/src/theme/foxy_color_scheme.dart';
import 'package:foxy_ui/src/theme/foxy_theme_data.dart';
import 'package:foxy_ui/src/theme/foxy_theme_mode.dart';
import 'package:foxy_ui/src/theme/foxy_theme_preset.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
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

  /// Elastic motion for indicators that stretch toward a target and settle.
  static const Duration motionElastic = Duration(milliseconds: 300);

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
  static const _darkDestructiveForeground = Color(0xFF141211);

  static const _darkPrimaryButtonFills = <FoxyThemePreset, (Color, Color)>{
    FoxyThemePreset.foxy: (Color(0xFFBC4B0E), Color(0xFFC85011)),
    FoxyThemePreset.stormwind: (Color(0xFF186BCE), Color(0xFF1E74DC)),
    FoxyThemePreset.orgrimmar: (Color(0xFFBF382B), Color(0xFFD14335)),
    FoxyThemePreset.emerald: (Color(0xFF057C57), Color(0xFF06875F)),
    FoxyThemePreset.dalaran: (Color(0xFF933CD4), Color(0xFFA14CE0)),
  };

  static const _lightWarningAccent = Color(0xFFB45309);
  static const _lightSuccessAccent = Color(0xFF15803D);
  static const _lightInfoAccent = Color(0xFF2563EB);
  static const _lightDestructiveAccent = Color(0xFFDC2626);

  static const _darkWarningAccent = Color(0xFFF59E0B);
  static const _darkSuccessAccent = Color(0xFF22C55E);
  static const _darkInfoAccent = Color(0xFF60A5FA);
  static const _darkDestructiveAccent = Color(0xFFF87171);

  // Unified tinted-outline destructive button fills keep destructive CTAs
  // consistent across all presets and clearly separated from solid primary CTAs.
  static const _lightDestructiveButtonFill = Color(0xFFFEF2F2);
  static const _lightDestructiveButtonHoverFill = Color(0xFFFEE2E2);
  static const _lightDestructiveButtonForeground = Color(0xFFB91C1C);
  static const _lightDestructiveButtonHoverForeground = Color(0xFF991B1B);

  static const _darkDestructiveButtonFill = Color(0xFF3B151A);
  static const _darkDestructiveButtonHoverFill = Color(0xFF501C23);
  static const _darkDestructiveButtonForeground = Color(0xFFFECDD3);
  static const _darkDestructiveButtonHoverForeground = Color(0xFFFFE4E6);

  // Orgrimmar shifts destructive accents toward rose so crimson primary tokens
  // and destructive tokens remain perceptually distinct.
  static const _orgrimmarLightDestructiveAccent = Color(0xFFE11D48);
  static const _orgrimmarDarkDestructiveAccent = Color(0xFFFF6B9A);

  static const _foxyLightColors = FoxyColorScheme(
    brightness: Brightness.light,
    background: Color(0xFFF8F7F6),
    foreground: Color(0xFF1A1716),
    card: _cardSurfaceLight,
    cardForeground: Color(0xFF1A1716),
    popover: _cardSurfaceLight,
    popoverForeground: Color(0xFF1A1716),
    primary: Color(0xFFC24A12),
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
    ring: Color(0xFFC24A12),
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
    primaryForeground: Color(0xFF1A1716),
    secondary: Color(0xFF2C2725),
    secondaryForeground: Color(0xFFE7E3DF),
    muted: Color(0xFF2C2725),
    mutedForeground: Color(0xFFA69E98),
    accent: Color(0xFF312C29),
    accentForeground: Color(0xFFF5F3F1),
    destructive: _darkDestructiveAccent,
    destructiveForeground: _darkDestructiveForeground,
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
    background: Color(0xFFF2F6FC),
    foreground: Color(0xFF101A2B),
    card: _cardSurfaceLight,
    cardForeground: Color(0xFF101A2B),
    popover: _cardSurfaceLight,
    popoverForeground: Color(0xFF101A2B),
    primary: Color(0xFF0B6FD6),
    primaryForeground: _whiteForeground,
    secondary: Color(0xFFE3EBF7),
    secondaryForeground: Color(0xFF16233A),
    muted: Color(0xFFE3EBF7),
    mutedForeground: Color(0xFF4E6078),
    accent: Color(0xFFDAE5F5),
    accentForeground: Color(0xFF101A2B),
    destructive: _lightDestructiveAccent,
    destructiveForeground: _whiteForeground,
    border: Color(0xFFC9D8EC),
    input: Color(0xFFB9CBE4),
    ring: Color(0xFF0B6FD6),
    selection: Color(0xFFBFD7FB),
    shellBackground: Color(0xFFE9F0FA),
    secondaryAccent: Color(0xFF9A6700),
    neutralAccent: Color(0xFF5B6B80),
    successAccent: _lightSuccessAccent,
    warningAccent: _lightWarningAccent,
    infoAccent: _lightInfoAccent,
    cardShadowColor: Color(0x0A101A2B),
    hoverShadowColor: Color(0x14101A2B),
    dialogBarrierColor: Color(0x59101A2B),
  );

  static const _stormwindDarkColors = FoxyColorScheme(
    brightness: Brightness.dark,
    background: Color(0xFF101927),
    foreground: Color(0xFFEEF3FB),
    card: Color(0xFF172233),
    cardForeground: Color(0xFFEEF3FB),
    popover: Color(0xFF1C293D),
    popoverForeground: Color(0xFFEEF3FB),
    primary: Color(0xFF58A6FF),
    primaryForeground: Color(0xFF0B1320),
    secondary: Color(0xFF1E2C42),
    secondaryForeground: Color(0xFFDDE7F5),
    muted: Color(0xFF1E2C42),
    mutedForeground: Color(0xFF93A6BF),
    accent: Color(0xFF24344C),
    accentForeground: Color(0xFFEEF3FB),
    destructive: _darkDestructiveAccent,
    destructiveForeground: _darkDestructiveForeground,
    border: Color(0xFF2A3C56),
    input: Color(0xFF34496A),
    ring: Color(0xFF58A6FF),
    selection: Color(0xFF1B3D72),
    shellBackground: Color(0xFF0B1320),
    secondaryAccent: Color(0xFFF5C24A),
    neutralAccent: Color(0xFF9FB0C6),
    successAccent: _darkSuccessAccent,
    warningAccent: _darkWarningAccent,
    infoAccent: _darkInfoAccent,
    cardShadowColor: Color(0x33060C16),
    hoverShadowColor: Color(0x40060C16),
    dialogBarrierColor: Color(0x8A060C16),
  );

  static const _orgrimmarLightColors = FoxyColorScheme(
    brightness: Brightness.light,
    background: Color(0xFFF3F4F6),
    foreground: Color(0xFF16181D),
    card: _cardSurfaceLight,
    cardForeground: Color(0xFF16181D),
    popover: _cardSurfaceLight,
    popoverForeground: Color(0xFF16181D),
    primary: Color(0xFF9E1E1B),
    primaryForeground: _whiteForeground,
    secondary: Color(0xFFE8EBEF),
    secondaryForeground: Color(0xFF1F232B),
    muted: Color(0xFFE8EBEF),
    mutedForeground: Color(0xFF59606D),
    accent: Color(0xFFDFE3E9),
    accentForeground: Color(0xFF16181D),
    destructive: _orgrimmarLightDestructiveAccent,
    destructiveForeground: _whiteForeground,
    border: Color(0xFFD0D4DC),
    input: Color(0xFFBFC5D0),
    ring: Color(0xFF9E1E1B),
    selection: Color(0xFFFBC8C8),
    shellBackground: Color(0xFFE8EAEE),
    secondaryAccent: Color(0xFF4D7C0F),
    neutralAccent: Color(0xFF5A6270),
    successAccent: _lightSuccessAccent,
    warningAccent: _lightWarningAccent,
    infoAccent: _lightInfoAccent,
    cardShadowColor: Color(0x0A16181D),
    hoverShadowColor: Color(0x1416181D),
    dialogBarrierColor: Color(0x5916181D),
  );

  static const _orgrimmarDarkColors = FoxyColorScheme(
    brightness: Brightness.dark,
    background: Color(0xFF131518),
    foreground: Color(0xFFF2F4F7),
    card: Color(0xFF1B1E23),
    cardForeground: Color(0xFFF2F4F7),
    popover: Color(0xFF22262C),
    popoverForeground: Color(0xFFF2F4F7),
    primary: Color(0xFFF2685B),
    primaryForeground: Color(0xFF131518),
    secondary: Color(0xFF252930),
    secondaryForeground: Color(0xFFE1E5EC),
    muted: Color(0xFF252930),
    mutedForeground: Color(0xFF9CA3AF),
    accent: Color(0xFF2C313A),
    accentForeground: Color(0xFFF2F4F7),
    destructive: _orgrimmarDarkDestructiveAccent,
    destructiveForeground: _darkDestructiveForeground,
    border: Color(0xFF31363F),
    input: Color(0xFF3F4550),
    ring: Color(0xFFF2685B),
    selection: Color(0xFF5B1F22),
    shellBackground: Color(0xFF0D0E11),
    secondaryAccent: Color(0xFFA3E635),
    neutralAccent: Color(0xFFA1A8B4),
    successAccent: _darkSuccessAccent,
    warningAccent: _darkWarningAccent,
    infoAccent: _darkInfoAccent,
    cardShadowColor: Color(0x3307080A),
    hoverShadowColor: Color(0x4007080A),
    dialogBarrierColor: Color(0x8A07080A),
  );

  static const _emeraldLightColors = FoxyColorScheme(
    brightness: Brightness.light,
    background: Color(0xFFF1F8F3),
    foreground: Color(0xFF0F2019),
    card: _cardSurfaceLight,
    cardForeground: Color(0xFF0F2019),
    popover: _cardSurfaceLight,
    popoverForeground: Color(0xFF0F2019),
    primary: Color(0xFF047857),
    primaryForeground: _whiteForeground,
    secondary: Color(0xFFDFF0E7),
    secondaryForeground: Color(0xFF16352A),
    muted: Color(0xFFDFF0E7),
    mutedForeground: Color(0xFF4A6B5C),
    accent: Color(0xFFD3EBDD),
    accentForeground: Color(0xFF0F2019),
    destructive: _lightDestructiveAccent,
    destructiveForeground: _whiteForeground,
    border: Color(0xFFC2DFCE),
    input: Color(0xFFA9D1BB),
    ring: Color(0xFF047857),
    selection: Color(0xFFB8EED0),
    shellBackground: Color(0xFFE7F3EC),
    secondaryAccent: Color(0xFF0369A1),
    neutralAccent: Color(0xFF4F6B5E),
    successAccent: _lightSuccessAccent,
    warningAccent: _lightWarningAccent,
    infoAccent: _lightInfoAccent,
    cardShadowColor: Color(0x0A0F2019),
    hoverShadowColor: Color(0x140F2019),
    dialogBarrierColor: Color(0x590F2019),
  );

  static const _emeraldDarkColors = FoxyColorScheme(
    brightness: Brightness.dark,
    background: Color(0xFF0F1B16),
    foreground: Color(0xFFEBF6F0),
    card: Color(0xFF16261E),
    cardForeground: Color(0xFFEBF6F0),
    popover: Color(0xFF1C3026),
    popoverForeground: Color(0xFFEBF6F0),
    primary: Color(0xFF34D399),
    primaryForeground: Color(0xFF0A130F),
    secondary: Color(0xFF1E3329),
    secondaryForeground: Color(0xFFD9EEE2),
    muted: Color(0xFF1E3329),
    mutedForeground: Color(0xFF94B5A4),
    accent: Color(0xFF243D31),
    accentForeground: Color(0xFFEBF6F0),
    destructive: _darkDestructiveAccent,
    destructiveForeground: _darkDestructiveForeground,
    border: Color(0xFF2A4738),
    input: Color(0xFF36594A),
    ring: Color(0xFF34D399),
    selection: Color(0xFF0F4B37),
    shellBackground: Color(0xFF0A130F),
    secondaryAccent: Color(0xFF7DD3FC),
    neutralAccent: Color(0xFF9DBFAE),
    successAccent: _darkSuccessAccent,
    warningAccent: _darkWarningAccent,
    infoAccent: _darkInfoAccent,
    cardShadowColor: Color(0x33050D09),
    hoverShadowColor: Color(0x40050D09),
    dialogBarrierColor: Color(0x8A050D09),
  );

  static const _dalaranLightColors = FoxyColorScheme(
    brightness: Brightness.light,
    background: Color(0xFFF7F2FC),
    foreground: Color(0xFF1F1330),
    card: _cardSurfaceLight,
    cardForeground: Color(0xFF1F1330),
    popover: _cardSurfaceLight,
    popoverForeground: Color(0xFF1F1330),
    primary: Color(0xFF9C1FBF),
    primaryForeground: _whiteForeground,
    secondary: Color(0xFFEEE4FA),
    secondaryForeground: Color(0xFF2E1D4D),
    muted: Color(0xFFEEE4FA),
    mutedForeground: Color(0xFF645578),
    accent: Color(0xFFE6D9F7),
    accentForeground: Color(0xFF1F1330),
    destructive: _lightDestructiveAccent,
    destructiveForeground: _whiteForeground,
    border: Color(0xFFDCCFEE),
    input: Color(0xFFCDBBE6),
    ring: Color(0xFF9C1FBF),
    selection: Color(0xFFDECBFF),
    shellBackground: Color(0xFFF0E9FA),
    secondaryAccent: Color(0xFF0E7490),
    neutralAccent: Color(0xFF695C82),
    successAccent: _lightSuccessAccent,
    warningAccent: _lightWarningAccent,
    infoAccent: _lightInfoAccent,
    cardShadowColor: Color(0x0A1F1330),
    hoverShadowColor: Color(0x141F1330),
    dialogBarrierColor: Color(0x591F1330),
  );

  static const _dalaranDarkColors = FoxyColorScheme(
    brightness: Brightness.dark,
    background: Color(0xFF161026),
    foreground: Color(0xFFF4F0FC),
    card: Color(0xFF1F1833),
    cardForeground: Color(0xFFF4F0FC),
    popover: Color(0xFF261D3E),
    popoverForeground: Color(0xFFF4F0FC),
    primary: Color(0xFFC882FF),
    primaryForeground: Color(0xFF100B1C),
    secondary: Color(0xFF2A2144),
    secondaryForeground: Color(0xFFE9E1FA),
    muted: Color(0xFF2A2144),
    mutedForeground: Color(0xFFA99CC4),
    accent: Color(0xFF32284F),
    accentForeground: Color(0xFFF4F0FC),
    destructive: _darkDestructiveAccent,
    destructiveForeground: _darkDestructiveForeground,
    border: Color(0xFF3A2E5C),
    input: Color(0xFF48396E),
    ring: Color(0xFFC882FF),
    selection: Color(0xFF3D1E78),
    shellBackground: Color(0xFF100B1C),
    secondaryAccent: Color(0xFF22D3EE),
    neutralAccent: Color(0xFFABA0C6),
    successAccent: _darkSuccessAccent,
    warningAccent: _darkWarningAccent,
    infoAccent: _darkInfoAccent,
    cardShadowColor: Color(0x33090512),
    hoverShadowColor: Color(0x40090512),
    dialogBarrierColor: Color(0x8A090512),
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
        thumbColor: WidgetStateProperty.resolveWith((states) {
          final isActive =
              states.contains(WidgetState.hovered) ||
              states.contains(WidgetState.dragged);
          return colors.mutedForeground.withValues(
            alpha: isActive ? alphaStrong : alphaMuted,
          );
        }),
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

  /// ShadCheckbox accepts its check mark only on the widget itself.
  static Icon checkboxIcon(BuildContext context) {
    return Icon(
      HugeIcons.strokeRoundedTick01,
      size: iconSizeMd,
      color: colorsOf(context).primaryForeground,
    );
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
    preset: preset,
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

  /// Whether the platform or surrounding [MediaQuery] prefers reduced motion.
  static bool disableAnimationsOf(BuildContext context) {
    return MediaQuery.maybeDisableAnimationsOf(context) ?? false;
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
    preset: preset,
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

  /// Returns [Duration.zero] when [disableAnimationsOf] is true, otherwise
  /// [duration].
  static Duration motionDuration(BuildContext context, Duration duration) {
    return disableAnimationsOf(context) ? Duration.zero : duration;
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

  static ShadButtonTheme _buildDestructiveButtonTheme(
    Brightness brightness,
    FoxyColorScheme colors,
  ) {
    if (brightness == Brightness.dark) {
      return ShadButtonTheme(
        backgroundColor: _darkDestructiveButtonFill,
        hoverBackgroundColor: _darkDestructiveButtonHoverFill,
        foregroundColor: _darkDestructiveButtonForeground,
        hoverForegroundColor: _darkDestructiveButtonHoverForeground,
        decoration: ShadDecoration(
          border: ShadBorder.all(
            color: colors.destructive,
            radius: _defaultRadius,
            width: 1,
          ),
        ),
      );
    }
    return ShadButtonTheme(
      backgroundColor: _lightDestructiveButtonFill,
      hoverBackgroundColor: _lightDestructiveButtonHoverFill,
      foregroundColor: _lightDestructiveButtonForeground,
      hoverForegroundColor: _lightDestructiveButtonHoverForeground,
      decoration: ShadDecoration(
        border: ShadBorder.all(
          color: colors.destructive,
          radius: _defaultRadius,
          width: 1,
        ),
      ),
    );
  }

  static ShadButtonTheme? _buildPrimaryButtonTheme(
    FoxyThemePreset preset,
    Brightness brightness,
  ) {
    if (brightness != Brightness.dark) return null;
    final (fill, hoverFill) = _darkPrimaryButtonFills[preset]!;
    return ShadButtonTheme(
      backgroundColor: fill,
      hoverBackgroundColor: hoverFill,
      foregroundColor: _whiteForeground,
      hoverForegroundColor: _whiteForeground,
    );
  }

  static ShadThemeData _buildShadTheme({
    required FoxyThemePreset preset,
    required Brightness brightness,
    required FoxyColorScheme colors,
    String? fontFamily,
  }) {
    final colorScheme = colors.toShadColorScheme();
    final textTheme = _buildTextTheme(fontFamily: fontFamily);
    final primaryButtonTheme = _buildPrimaryButtonTheme(preset, brightness);
    final destructiveButtonTheme = _buildDestructiveButtonTheme(
      brightness,
      colors,
    );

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
      primaryButtonTheme: primaryButtonTheme,
      destructiveButtonTheme: destructiveButtonTheme,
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
      breadcrumbTheme: ShadBreadcrumbTheme(
        separator: Icon(
          HugeIcons.strokeRoundedArrowRight01,
          size: iconSizeSm,
          color: colorScheme.mutedForeground,
        ),
        ellipsis: Icon(
          HugeIcons.strokeRoundedMoreHorizontal,
          size: iconSizeSm,
          color: colorScheme.mutedForeground,
        ),
      ),
      primaryToastTheme: const ShadToastTheme(
        closeIconData: HugeIcons.strokeRoundedCancel01,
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
        closeIconData: HugeIcons.strokeRoundedCancel01,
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
