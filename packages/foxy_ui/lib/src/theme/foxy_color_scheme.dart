import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Complete runtime color scheme controlled by [FoxyTheme].
///
/// Combines preset-driven surface/brand/secondary-accent tokens with
/// brightness-adapted semantic hues (success, warning, info, destructive, and
/// WoW item quality tiers) so every UI surface reads colors from one place.
@immutable
class FoxyColorScheme {
  static const _lightItemQualityColors = <int, Color>{
    0: Color(0xFF78716C),
    2: Color(0xFF15803D),
    3: Color(0xFF0066CC),
    4: Color(0xFF9333EA),
    5: Color(0xFFD97706),
    6: Color(0xFFA17A2A),
    7: Color(0xFF0284C7),
  };

  static const _darkItemQualityColors = <int, Color>{
    0: Color(0xFF9D9D9D),
    2: Color(0xFF1EFF00),
    3: Color(0xFF0070DD),
    4: Color(0xFFA335EE),
    5: Color(0xFFFF8000),
    6: Color(0xFFE6CC80),
    7: Color(0xFF00CCFF),
  };

  final Brightness brightness;
  final Color background;
  final Color foreground;
  final Color card;
  final Color cardForeground;
  final Color popover;
  final Color popoverForeground;
  final Color primary;
  final Color primaryForeground;
  final Color secondary;
  final Color secondaryForeground;
  final Color muted;
  final Color mutedForeground;
  final Color accent;
  final Color accentForeground;
  final Color destructive;
  final Color destructiveForeground;
  final Color border;
  final Color input;
  final Color ring;
  final Color selection;
  final Color shellBackground;
  final Color secondaryAccent;
  final Color neutralAccent;
  final Color successAccent;
  final Color warningAccent;
  final Color infoAccent;
  final Color cardShadowColor;
  final Color hoverShadowColor;
  final Color dialogBarrierColor;

  const FoxyColorScheme({
    required this.brightness,
    required this.background,
    required this.foreground,
    required this.card,
    required this.cardForeground,
    required this.popover,
    required this.popoverForeground,
    required this.primary,
    required this.primaryForeground,
    required this.secondary,
    required this.secondaryForeground,
    required this.muted,
    required this.mutedForeground,
    required this.accent,
    required this.accentForeground,
    required this.destructive,
    required this.destructiveForeground,
    required this.border,
    required this.input,
    required this.ring,
    required this.selection,
    required this.shellBackground,
    required this.secondaryAccent,
    required this.neutralAccent,
    required this.successAccent,
    required this.warningAccent,
    required this.infoAccent,
    required this.cardShadowColor,
    required this.hoverShadowColor,
    required this.dialogBarrierColor,
  });

  FoxyColorScheme copyWith({
    Brightness? brightness,
    Color? background,
    Color? foreground,
    Color? card,
    Color? cardForeground,
    Color? popover,
    Color? popoverForeground,
    Color? primary,
    Color? primaryForeground,
    Color? secondary,
    Color? secondaryForeground,
    Color? muted,
    Color? mutedForeground,
    Color? accent,
    Color? accentForeground,
    Color? destructive,
    Color? destructiveForeground,
    Color? border,
    Color? input,
    Color? ring,
    Color? selection,
    Color? shellBackground,
    Color? secondaryAccent,
    Color? neutralAccent,
    Color? successAccent,
    Color? warningAccent,
    Color? infoAccent,
    Color? cardShadowColor,
    Color? hoverShadowColor,
    Color? dialogBarrierColor,
  }) {
    return FoxyColorScheme(
      brightness: brightness ?? this.brightness,
      background: background ?? this.background,
      foreground: foreground ?? this.foreground,
      card: card ?? this.card,
      cardForeground: cardForeground ?? this.cardForeground,
      popover: popover ?? this.popover,
      popoverForeground: popoverForeground ?? this.popoverForeground,
      primary: primary ?? this.primary,
      primaryForeground: primaryForeground ?? this.primaryForeground,
      secondary: secondary ?? this.secondary,
      secondaryForeground: secondaryForeground ?? this.secondaryForeground,
      muted: muted ?? this.muted,
      mutedForeground: mutedForeground ?? this.mutedForeground,
      accent: accent ?? this.accent,
      accentForeground: accentForeground ?? this.accentForeground,
      destructive: destructive ?? this.destructive,
      destructiveForeground:
          destructiveForeground ?? this.destructiveForeground,
      border: border ?? this.border,
      input: input ?? this.input,
      ring: ring ?? this.ring,
      selection: selection ?? this.selection,
      shellBackground: shellBackground ?? this.shellBackground,
      secondaryAccent: secondaryAccent ?? this.secondaryAccent,
      neutralAccent: neutralAccent ?? this.neutralAccent,
      successAccent: successAccent ?? this.successAccent,
      warningAccent: warningAccent ?? this.warningAccent,
      infoAccent: infoAccent ?? this.infoAccent,
      cardShadowColor: cardShadowColor ?? this.cardShadowColor,
      hoverShadowColor: hoverShadowColor ?? this.hoverShadowColor,
      dialogBarrierColor: dialogBarrierColor ?? this.dialogBarrierColor,
    );
  }

  /// Resolves the WoW item quality display color for [quality].
  ///
  /// Common quality (`1`) and unknown tiers inherit the active theme's
  /// [foreground] so item names stay aligned with the preset's text ink;
  /// semantic rarity tiers keep fixed WoW hues tuned per [brightness].
  Color itemQuality(int quality) {
    if (quality == 1) return foreground;
    final palette = brightness == Brightness.dark
        ? _darkItemQualityColors
        : _lightItemQualityColors;
    return palette[quality] ?? foreground;
  }

  /// Projects this scheme into a [ShadColorScheme] for `shadcn_ui` widgets.
  ShadColorScheme toShadColorScheme() {
    return ShadColorScheme(
      background: background,
      foreground: foreground,
      card: card,
      cardForeground: cardForeground,
      popover: popover,
      popoverForeground: popoverForeground,
      primary: primary,
      primaryForeground: primaryForeground,
      secondary: secondary,
      secondaryForeground: secondaryForeground,
      muted: muted,
      mutedForeground: mutedForeground,
      accent: accent,
      accentForeground: accentForeground,
      destructive: destructive,
      destructiveForeground: destructiveForeground,
      border: border,
      input: input,
      ring: ring,
      selection: selection,
    );
  }

  static FoxyColorScheme lerp(FoxyColorScheme a, FoxyColorScheme b, double t) {
    return FoxyColorScheme(
      brightness: t < 0.5 ? a.brightness : b.brightness,
      background: Color.lerp(a.background, b.background, t)!,
      foreground: Color.lerp(a.foreground, b.foreground, t)!,
      card: Color.lerp(a.card, b.card, t)!,
      cardForeground: Color.lerp(a.cardForeground, b.cardForeground, t)!,
      popover: Color.lerp(a.popover, b.popover, t)!,
      popoverForeground: Color.lerp(
        a.popoverForeground,
        b.popoverForeground,
        t,
      )!,
      primary: Color.lerp(a.primary, b.primary, t)!,
      primaryForeground: Color.lerp(
        a.primaryForeground,
        b.primaryForeground,
        t,
      )!,
      secondary: Color.lerp(a.secondary, b.secondary, t)!,
      secondaryForeground: Color.lerp(
        a.secondaryForeground,
        b.secondaryForeground,
        t,
      )!,
      muted: Color.lerp(a.muted, b.muted, t)!,
      mutedForeground: Color.lerp(a.mutedForeground, b.mutedForeground, t)!,
      accent: Color.lerp(a.accent, b.accent, t)!,
      accentForeground: Color.lerp(a.accentForeground, b.accentForeground, t)!,
      destructive: Color.lerp(a.destructive, b.destructive, t)!,
      destructiveForeground: Color.lerp(
        a.destructiveForeground,
        b.destructiveForeground,
        t,
      )!,
      border: Color.lerp(a.border, b.border, t)!,
      input: Color.lerp(a.input, b.input, t)!,
      ring: Color.lerp(a.ring, b.ring, t)!,
      selection: Color.lerp(a.selection, b.selection, t)!,
      shellBackground: Color.lerp(a.shellBackground, b.shellBackground, t)!,
      secondaryAccent: Color.lerp(a.secondaryAccent, b.secondaryAccent, t)!,
      neutralAccent: Color.lerp(a.neutralAccent, b.neutralAccent, t)!,
      successAccent: Color.lerp(a.successAccent, b.successAccent, t)!,
      warningAccent: Color.lerp(a.warningAccent, b.warningAccent, t)!,
      infoAccent: Color.lerp(a.infoAccent, b.infoAccent, t)!,
      cardShadowColor: Color.lerp(a.cardShadowColor, b.cardShadowColor, t)!,
      hoverShadowColor: Color.lerp(a.hoverShadowColor, b.hoverShadowColor, t)!,
      dialogBarrierColor: Color.lerp(
        a.dialogBarrierColor,
        b.dialogBarrierColor,
        t,
      )!,
    );
  }
}
