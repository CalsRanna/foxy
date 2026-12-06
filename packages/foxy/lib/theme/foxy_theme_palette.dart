import 'package:flutter/material.dart';
import 'package:foxy/model/theme/foxy_theme_preset.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Complete surface and color-scheme token bundle for a [FoxyThemePreset] at a
/// specific [Brightness].
///
/// Attached as a [ThemeExtension] on the Material [ThemeData] so widgets can
/// resolve non-standard surface tokens (such as navigation shell chrome and
/// elevation shadows) without hardcoding brightness branches or preset lookups.
@immutable
class FoxyThemePalette extends ThemeExtension<FoxyThemePalette> {
  final FoxyThemePreset preset;
  final ShadColorScheme colorScheme;
  final Color shellBackground;
  final Color cardShadowColor;
  final Color hoverShadowColor;
  final Color dialogBarrierColor;
  final Color neutralAccent;

  const FoxyThemePalette({
    required this.preset,
    required this.colorScheme,
    required this.shellBackground,
    required this.cardShadowColor,
    required this.hoverShadowColor,
    required this.dialogBarrierColor,
    required this.neutralAccent,
  });

  @override
  FoxyThemePalette copyWith({
    FoxyThemePreset? preset,
    ShadColorScheme? colorScheme,
    Color? shellBackground,
    Color? cardShadowColor,
    Color? hoverShadowColor,
    Color? dialogBarrierColor,
    Color? neutralAccent,
  }) {
    return FoxyThemePalette(
      preset: preset ?? this.preset,
      colorScheme: colorScheme ?? this.colorScheme,
      shellBackground: shellBackground ?? this.shellBackground,
      cardShadowColor: cardShadowColor ?? this.cardShadowColor,
      hoverShadowColor: hoverShadowColor ?? this.hoverShadowColor,
      dialogBarrierColor: dialogBarrierColor ?? this.dialogBarrierColor,
      neutralAccent: neutralAccent ?? this.neutralAccent,
    );
  }

  @override
  FoxyThemePalette lerp(ThemeExtension<FoxyThemePalette>? other, double t) {
    if (other is! FoxyThemePalette) return this;
    return FoxyThemePalette(
      preset: t < 0.5 ? preset : other.preset,
      colorScheme: t < 0.5 ? colorScheme : other.colorScheme,
      shellBackground: Color.lerp(shellBackground, other.shellBackground, t)!,
      cardShadowColor: Color.lerp(cardShadowColor, other.cardShadowColor, t)!,
      hoverShadowColor: Color.lerp(
        hoverShadowColor,
        other.hoverShadowColor,
        t,
      )!,
      dialogBarrierColor: Color.lerp(
        dialogBarrierColor,
        other.dialogBarrierColor,
        t,
      )!,
      neutralAccent: Color.lerp(neutralAccent, other.neutralAccent, t)!,
    );
  }
}
