import 'package:flutter/material.dart';
import 'package:foxy_ui/src/game_asset/foxy_blp_icon_provider.dart';
import 'package:foxy_ui/src/theme/foxy_theme.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';

/// Unified rendering component for game icons (items/spells).
///
/// Input is the raw icon path from the DBC (e.g.
/// `Interface\Icons\INV_Misc_Foo`), loaded via [FoxyBlpIconProvider] through
/// the Flutter [ImageCache]: the provider normalizes the name, resolves
/// `data/icon/<bare name>.blp` under the runtime working directory, and
/// decodes the BLP.
///
/// Icons are extracted by the user from the client MPQs on the settings
/// page (raw BLP format); the app ships no icons. Missing or
/// client-nonexistent icons show a placeholder. Caching, deduplication and
/// texture lifetime are managed by the framework's [ImageCache]; a
/// `loading` frame shows a muted square.
class FoxyGameAssetIcon extends StatelessWidget {
  /// Raw DBC icon path (backslashes, case-insensitive; may carry an
  /// `interface/icons` prefix).
  final String rawPath;

  /// Display edge length (square).
  final double size;

  const FoxyGameAssetIcon({super.key, required this.rawPath, this.size = 40});

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    final placeholderBg = colors.muted;
    final placeholderIconColor = colors.mutedForeground.withValues(
      alpha: FoxyTheme.alphaStrong,
    );

    return Image(
      image: FoxyBlpIconProvider(rawPath: rawPath),
      width: size,
      height: size,
      fit: BoxFit.cover,
      frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
        return frame == null
            ? ColoredBox(
                color: placeholderBg,
                child: SizedBox.square(dimension: size),
              )
            : child;
      },
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: size,
          height: size,
          color: placeholderBg,
          alignment: Alignment.center,
          child: Icon(
            HugeIcons.strokeRoundedImage01,
            size: size * 0.48,
            color: placeholderIconColor,
          ),
        );
      },
    );
  }
}
