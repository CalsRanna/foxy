import 'package:flutter/material.dart';
import 'package:foxy_widget/src/game_asset/foxy_game_asset_icon.dart';
import 'package:foxy_widget/src/token/foxy_spacing.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Single-line "game icon + name" row, used for name columns in list pages
/// and entity pickers.
///
/// [iconPath] is the raw DBC icon path passed through to [FoxyGameAssetIcon];
/// [nameColor] is optional (e.g. item quality color) and defaults to the
/// theme's text color.
class FoxyIconText extends StatelessWidget {
  /// Raw DBC icon path (backslashes, case-insensitive).
  final String iconPath;

  /// Display name text, single line with ellipsis overflow.
  final String name;

  /// Optional name color, e.g. item quality color.
  final Color? nameColor;

  /// Icon edge length (square), sized to sit cleanly inside compact rows.
  final double iconSize;

  /// Icon corner radius.
  final double iconRadius;

  const FoxyIconText({
    super.key,
    required this.iconPath,
    required this.name,
    this.nameColor,
    this.iconSize = 28,
    this.iconRadius = 4,
  });

  @override
  Widget build(BuildContext context) {
    final borderColor =
        nameColor?.withValues(alpha: 0.45) ??
        ShadTheme.maybeOf(context)?.colorScheme.border ??
        Theme.of(context).colorScheme.outline.withValues(alpha: 0.25);

    return Row(
      spacing: FoxySpacing.sm,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(iconRadius),
            border: Border.all(color: borderColor, width: 1),
          ),
          position: DecorationPosition.foreground,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(iconRadius),
            child: FoxyGameAssetIcon(rawPath: iconPath, size: iconSize),
          ),
        ),
        Expanded(
          child: Text(
            name,
            style: nameColor == null
                ? null
                : TextStyle(color: nameColor, fontWeight: FontWeight.w500),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
