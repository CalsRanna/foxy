import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/feature_entity.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class FoxyFeatureCard extends StatefulWidget {
  final FeatureEntity feature;
  final bool seamless;
  final bool showStatusIcons;
  final Border? border;
  final VoidCallback onTap;
  final void Function(Offset position)? onSecondaryTap;
  final VoidCallback? onTogglePinned;
  final VoidCallback? onToggleFavorite;

  const FoxyFeatureCard({
    super.key,
    required this.feature,
    this.seamless = false,
    this.showStatusIcons = true,
    this.border,
    required this.onTap,
    this.onSecondaryTap,
    this.onTogglePinned,
    this.onToggleFavorite,
  });

  @override
  State<FoxyFeatureCard> createState() => _FoxyFeatureCardState();
}

class _CardActionIcon extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String tooltip;
  final VoidCallback? onTap;

  const _CardActionIcon({
    required this.icon,
    required this.color,
    required this.tooltip,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final handler = onTap;
    if (handler == null) {
      return SizedBox.square(
        dimension: FoxyTheme.buttonSizeSm,
        child: Icon(icon, size: FoxyTheme.iconSizeSm, color: color),
      );
    }
    return FoxyIconButton.ghost(
      icon: icon,
      size: FoxyIconButtonSize.sm,
      // Forward the approved pin and favorite labels.
      // ignore: foxy_lint/no_unapproved_tooltip
      tooltip: tooltip,
      foregroundColor: color,
      onPressed: handler,
    );
  }
}

class _FoxyFeatureCardState extends State<FoxyFeatureCard> {
  final _focusNode = FocusNode();
  var _hovered = false;
  var _hasFocus = false;
  var _showFocusHighlight = false;

  bool get _cardFocused => _showFocusHighlight && _focusNode.hasPrimaryFocus;

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    final favoriteColor = colors.warningAccent;
    final hoverSurface = colors.muted.withValues(alpha: FoxyTheme.alphaStrong);
    final cardFocused = _cardFocused;

    final child = Semantics(
      button: true,
      label: widget.feature.displayName(context.t),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: widget.onTap,
        onSecondaryTapDown: widget.onSecondaryTap != null
            ? (details) => widget.onSecondaryTap!(details.globalPosition)
            : null,
        child: widget.seamless
            ? AnimatedContainer(
                duration: FoxyTheme.motionDuration(
                  context,
                  FoxyTheme.motionFast,
                ),
                decoration: BoxDecoration(
                  border: widget.border,
                  color: _hovered || cardFocused
                      ? hoverSurface
                      : hoverSurface.withValues(alpha: 0),
                ),
                foregroundDecoration: cardFocused
                    ? BoxDecoration(
                        border: Border.all(
                          color: colors.ring.withValues(
                            alpha: FoxyTheme.alphaStrong,
                          ),
                        ),
                      )
                    : null,
                padding: const EdgeInsets.all(FoxyTheme.spacingLg),
                child: _buildContent(context, colors, favoriteColor),
              )
            : ShadCard(
                backgroundColor: colors.card,
                border: ShadBorder.all(
                  color: cardFocused
                      ? colors.ring.withValues(alpha: FoxyTheme.alphaStrong)
                      : _hovered
                      ? colors.primary.withValues(alpha: FoxyTheme.alphaMuted)
                      : colors.border,
                  width: 1,
                ),
                shadows: _hovered || cardFocused
                    ? FoxyTheme.elevatedShadow(colors)
                    : null,
                padding: const EdgeInsets.all(FoxyTheme.spacingLg),
                child: _buildContent(context, colors, favoriteColor),
              ),
      ),
    );

    return FocusableActionDetector(
      focusNode: _focusNode,
      mouseCursor: SystemMouseCursors.click,
      onFocusChange: (hasFocus) {
        if (_hasFocus != hasFocus) setState(() => _hasFocus = hasFocus);
      },
      onShowFocusHighlight: (focused) {
        if (_showFocusHighlight != focused) {
          setState(() => _showFocusHighlight = focused);
        }
      },
      actions: {
        ActivateIntent: CallbackAction<ActivateIntent>(
          onInvoke: (_) {
            if (_focusNode.hasPrimaryFocus) {
              widget.onTap();
            }
            return null;
          },
        ),
      },
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) {
          if (!_hovered) setState(() => _hovered = true);
        },
        onExit: (_) {
          if (_hovered) setState(() => _hovered = false);
        },
        child: child,
      ),
    );
  }

  @override
  void dispose() {
    _focusNode
      ..removeListener(_handleFocusChange)
      ..dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_handleFocusChange);
  }

  Widget _buildContent(
    BuildContext context,
    FoxyColorScheme colors,
    Color favoriteColor,
  ) {
    final iconData = widget.feature.menu.icon;
    final accent = _categoryAccent(widget.feature.category, colors);

    final iconBadge = Container(
      width: 36,
      height: 36,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: accent.withValues(alpha: FoxyTheme.alphaSubtle),
        borderRadius: BorderRadius.circular(FoxyTheme.radiusMd),
      ),
      child: Icon(iconData, size: FoxyTheme.iconSizeMd, color: accent),
    );

    final tag = FoxyBadge.neutral(
      widget.feature.category.toUpperCase(),
      foregroundColor: colors.mutedForeground,
      size: FoxyBadgeSize.compact,
    );

    final titleColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: FoxyTheme.spacingXs,
      children: [
        Text(
          widget.feature.displayName(context.t),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: colors.foreground,
            fontSize: FoxyTheme.fontSizeBody,
            fontWeight: FoxyTheme.fontWeightSemibold,
          ),
        ),
        tag,
      ],
    );

    final showActions = _hovered || _hasFocus;
    final showPin =
        widget.showStatusIcons &&
        !widget.seamless &&
        (widget.feature.isPinned ||
            (showActions && widget.onTogglePinned != null));
    final showFavorite =
        widget.showStatusIcons &&
        !widget.seamless &&
        (widget.feature.isFavorite ||
            (showActions && widget.onToggleFavorite != null));

    final title = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: FoxyTheme.spacingSm,
      children: [
        iconBadge,
        Expanded(child: titleColumn),
        if (showPin || showFavorite)
          Row(
            mainAxisSize: MainAxisSize.min,
            spacing: FoxyTheme.spacingXs,
            children: [
              if (showPin)
                _CardActionIcon(
                  icon: HugeIcons.strokeRoundedPin,
                  color: widget.feature.isPinned
                      ? colors.primary
                      : colors.mutedForeground,
                  // Identify the sidebar as the pin destination.
                  // ignore: foxy_lint/no_unapproved_tooltip
                  tooltip: widget.feature.isPinned
                      ? context.t.shell.featureCard.unpin
                      : context.t.shell.featureCard.pinToSidebar,
                  onTap: widget.onTogglePinned,
                ),
              if (showFavorite)
                _CardActionIcon(
                  icon: HugeIcons.strokeRoundedStar,
                  color: widget.feature.isFavorite
                      ? favoriteColor
                      : colors.mutedForeground,
                  // Identify the home page as the favorite destination.
                  // ignore: foxy_lint/no_unapproved_tooltip
                  tooltip: widget.feature.isFavorite
                      ? context.t.shell.featureCard.removeFromFavorites
                      : context.t.shell.featureCard.addToFavorites,
                  onTap: widget.onToggleFavorite,
                ),
            ],
          ),
      ],
    );

    final descriptionStyle = TextStyle(
      fontSize: FoxyTheme.fontSizeSmall,
      height: FoxyTheme.lineHeightBody,
      color: colors.mutedForeground,
    );
    final lineHeight = _measureLineHeight(context, descriptionStyle);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: FoxyTheme.spacingSm,
      children: [
        title,
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final maxLines = (constraints.maxHeight / lineHeight)
                  .floor()
                  .clamp(1, 20);
              return Text(
                widget.feature.displayDescription(context.t),
                maxLines: maxLines,
                overflow: TextOverflow.ellipsis,
                style: descriptionStyle,
              );
            },
          ),
        ),
      ],
    );
  }

  Color _categoryAccent(String category, FoxyColorScheme colors) {
    return switch (category.toLowerCase()) {
      'database' => colors.primary,
      'dbc' => colors.secondaryAccent,
      _ => colors.neutralAccent,
    };
  }

  void _handleFocusChange() {
    if (mounted) setState(() {});
  }

  /// The line height is determined by font metrics (ascent + descent + leading),
  /// not by the text content. A single space suffices to measure it.
  double _measureLineHeight(BuildContext context, TextStyle style) {
    final resolved = DefaultTextStyle.of(context).style.merge(style);
    final painter = TextPainter(
      text: TextSpan(text: ' ', style: resolved),
      textDirection: TextDirection.ltr,
      textScaler: MediaQuery.textScalerOf(context),
    )..layout();
    return painter.preferredLineHeight;
  }
}
