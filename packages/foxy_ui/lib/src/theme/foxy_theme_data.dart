import 'package:flutter/material.dart';
import 'package:foxy_ui/src/theme/foxy_color_scheme.dart';
import 'package:foxy_ui/src/theme/foxy_theme_preset.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Complete runtime theme bundle attached to Material [ThemeData] as a
/// [ThemeExtension].
///
/// Consumed across both `foxy_ui` and the host app via `FoxyTheme.of(context)`.
@immutable
class FoxyThemeData extends ThemeExtension<FoxyThemeData> {
  final FoxyThemePreset preset;
  final Brightness brightness;
  final FoxyColorScheme colors;
  final ShadTextTheme textTheme;
  final BorderRadius radius;

  const FoxyThemeData({
    required this.preset,
    required this.brightness,
    required this.colors,
    required this.textTheme,
    required this.radius,
  });

  bool get isDark => brightness == Brightness.dark;

  @override
  FoxyThemeData copyWith({
    FoxyThemePreset? preset,
    Brightness? brightness,
    FoxyColorScheme? colors,
    ShadTextTheme? textTheme,
    BorderRadius? radius,
  }) {
    return FoxyThemeData(
      preset: preset ?? this.preset,
      brightness: brightness ?? this.brightness,
      colors: colors ?? this.colors,
      textTheme: textTheme ?? this.textTheme,
      radius: radius ?? this.radius,
    );
  }

  @override
  FoxyThemeData lerp(ThemeExtension<FoxyThemeData>? other, double t) {
    if (other is! FoxyThemeData) return this;
    return FoxyThemeData(
      preset: t < 0.5 ? preset : other.preset,
      brightness: t < 0.5 ? brightness : other.brightness,
      colors: FoxyColorScheme.lerp(colors, other.colors, t),
      textTheme: t < 0.5 ? textTheme : other.textTheme,
      radius: BorderRadius.lerp(radius, other.radius, t) ?? radius,
    );
  }
}
