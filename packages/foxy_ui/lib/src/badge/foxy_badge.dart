import 'package:flutter/material.dart';
import 'package:foxy_ui/src/theme/foxy_theme.dart';

/// Unified badge and status tag widget for Foxy UI.
///
/// Consolidates corner radius (`FoxyTheme.radiusSm`), typography
/// (`FoxyTheme.fontSizeSmall`), size tiers, and tinted/neutral/outline styles.
class FoxyBadge extends StatelessWidget {
  static const EdgeInsets defaultPadding = EdgeInsets.symmetric(
    horizontal: FoxyTheme.spacingSm,
    // Micro vertical padding balances 12px badge glyphs without bloating height.
    // ignore: foxy_lint/use_foxy_padding
    vertical: 3,
  );

  static const EdgeInsets compactPadding = EdgeInsets.symmetric(
    // Compact badge uses micro 6x2 padding for dense table/card tags.
    // ignore: foxy_lint/use_foxy_padding
    horizontal: 6,
    // ignore: foxy_lint/use_foxy_padding
    vertical: 2,
  );

  final String label;
  final Color? color;
  final Color? foregroundColor;
  final Widget? leading;
  final bool dot;
  final FoxyBadgeSize size;
  final EdgeInsets? padding;
  final FontWeight fontWeight;
  final _FoxyBadgeVariant _variant;

  const FoxyBadge.neutral(
    this.label, {
    super.key,
    this.foregroundColor,
    this.leading,
    this.size = FoxyBadgeSize.regular,
    this.padding,
    this.fontWeight = FoxyTheme.fontWeightMedium,
  }) : color = null,
       dot = false,
       _variant = _FoxyBadgeVariant.neutral;

  const FoxyBadge.outline(
    this.label, {
    super.key,
    this.color,
    this.leading,
    this.size = FoxyBadgeSize.regular,
    this.padding,
    this.fontWeight = FoxyTheme.fontWeightMedium,
  }) : foregroundColor = null,
       dot = false,
       _variant = _FoxyBadgeVariant.outline;

  const FoxyBadge.tinted(
    this.label, {
    super.key,
    required Color this.color,
    this.leading,
    this.dot = false,
    this.size = FoxyBadgeSize.regular,
    this.padding,
    this.fontWeight = FoxyTheme.fontWeightMedium,
  }) : foregroundColor = null,
       _variant = _FoxyBadgeVariant.tinted;

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    final (background, foreground, borderColor) = switch (_variant) {
      _FoxyBadgeVariant.tinted => (
        color!.withValues(alpha: FoxyTheme.alphaSubtle),
        color!,
        null,
      ),
      _FoxyBadgeVariant.neutral => (
        colors.secondary,
        foregroundColor ?? colors.secondaryForeground,
        null,
      ),
      _FoxyBadgeVariant.outline => (
        FoxyTheme.transparent,
        color ?? colors.foreground,
        colors.border,
      ),
    };

    final text = Text(
      label,
      maxLines: 1,
      softWrap: false,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        color: foreground,
        fontSize: FoxyTheme.fontSizeSmall,
        fontWeight: fontWeight,
      ),
    );

    final Widget content;
    if (dot || leading != null) {
      content = Row(
        mainAxisSize: MainAxisSize.min,
        spacing: FoxyTheme.spacingXs,
        children: [
          if (dot)
            Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                color: foreground,
                shape: BoxShape.circle,
              ),
            ),
          if (leading case final leading?)
            IconTheme.merge(
              data: IconThemeData(
                color: foreground,
                size: FoxyTheme.iconSizeSm,
              ),
              child: leading,
            ),
          Flexible(child: text),
        ],
      );
    } else {
      content = text;
    }

    final effectivePadding =
        padding ??
        switch (size) {
          FoxyBadgeSize.regular => defaultPadding,
          FoxyBadgeSize.compact => compactPadding,
        };

    return Container(
      padding: effectivePadding,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(FoxyTheme.radiusSm),
        border: borderColor == null ? null : Border.all(color: borderColor),
      ),
      child: content,
    );
  }
}

/// Size tier for [FoxyBadge].
enum FoxyBadgeSize {
  /// Standard status badge (8x3 padding).
  regular,

  /// Dense inline/table/card tag (6x2 padding).
  compact,
}

enum _FoxyBadgeVariant { tinted, neutral, outline }
