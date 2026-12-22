import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/feature_entity.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class FoxyFeatureCard extends StatefulWidget {
  static const _featureIconMap = <String, IconData>{
    'pawPrint': LucideIcons.pawPrint,
    'crosshair': LucideIcons.crosshair,
    'swords': LucideIcons.swords,
    'badgeQuestionMark': LucideIcons.badgeQuestionMark,
    'mapPin': LucideIcons.mapPin,
    'mapPinned': LucideIcons.mapPinned,
    'messageCircle': LucideIcons.messageCircle,
    'code': LucideIcons.code,
    'shell': LucideIcons.shell,
    'list': LucideIcons.list,
    'bookOpen': LucideIcons.bookOpen,
    'listFilter': LucideIcons.listFilter,
    'userPlus': LucideIcons.userPlus,
    'map': LucideIcons.map,
    'laugh': LucideIcons.laugh,
    'trophy': LucideIcons.trophy,
    'arrowUpDown': LucideIcons.arrowUpDown,
    'trendingUp': LucideIcons.trendingUp,
    'info': LucideIcons.info,
    'coins': LucideIcons.coins,
    'wand': LucideIcons.wand,
    'gem': LucideIcons.gem,
    'triangle': LucideIcons.triangle,
    'award': LucideIcons.award,
    'banknote': LucideIcons.banknote,
    'layers': LucideIcons.layers,
    'ruler': LucideIcons.ruler,
    'sparkles': LucideIcons.sparkles,
    'hammer': LucideIcons.hammer,
    'graduationCap': LucideIcons.graduationCap,
    'boxes': LucideIcons.boxes,
    'flame': LucideIcons.flame,
    'wandSparkles': LucideIcons.wandSparkles,
    'messageSquareText': LucideIcons.messageSquareText,
    'messageSquareQuote': LucideIcons.messageSquareQuote,
    'megaphone': LucideIcons.megaphone,
    'messagesSquare': LucideIcons.messagesSquare,
    'shuffle': LucideIcons.shuffle,
    'tag': LucideIcons.tag,
    'shirt': LucideIcons.shirt,
    'ban': LucideIcons.ban,
    'compass': LucideIcons.compass,
    'fish': LucideIcons.fish,
    'mail': LucideIcons.mail,
    'flag': LucideIcons.flag,
    'shield': LucideIcons.shield,
    'route': LucideIcons.route,
    'network': LucideIcons.network,
    'calendar': LucideIcons.calendar,
    'calendarClock': LucideIcons.calendarClock,
    'store': LucideIcons.store,
    'messageSquarePlus': LucideIcons.messageSquarePlus,
    'skull': LucideIcons.skull,
    'handCoins': LucideIcons.handCoins,
    'scissors': LucideIcons.scissors,
    'packageOpen': LucideIcons.packageOpen,
  };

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
  var _hovered = false;

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    final favoriteColor = colors.warningAccent;
    final hoverSurface = colors.muted.withValues(alpha: FoxyTheme.alphaStrong);

    final child = GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: widget.onTap,
      onSecondaryTapDown: widget.onSecondaryTap != null
          ? (details) => widget.onSecondaryTap!(details.globalPosition)
          : null,
      child: widget.seamless
          ? AnimatedContainer(
              duration: FoxyTheme.motionFast,
              decoration: BoxDecoration(
                border: widget.border,
                color: _hovered ? hoverSurface : colors.card,
              ),
              padding: const EdgeInsets.all(FoxyTheme.spacingLg),
              child: _buildContent(context, colors, favoriteColor),
            )
          : ShadCard(
              backgroundColor: colors.card,
              border: ShadBorder.all(
                color: _hovered
                    ? colors.primary.withValues(alpha: FoxyTheme.alphaMuted)
                    : colors.border,
                width: 1,
              ),
              shadows: _hovered ? FoxyTheme.elevatedShadow(colors) : null,
              padding: const EdgeInsets.all(FoxyTheme.spacingLg),
              child: _buildContent(context, colors, favoriteColor),
            ),
    );

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: child,
    );
  }

  Widget _buildContent(
    BuildContext context,
    FoxyColorScheme colors,
    Color favoriteColor,
  ) {
    final iconData =
        FoxyFeatureCard._featureIconMap[widget.feature.icon] ??
        LucideIcons.circleAlert;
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
          widget.feature.name,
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

    final showPin =
        widget.showStatusIcons &&
        !widget.seamless &&
        (widget.feature.isPinned ||
            (_hovered && widget.onTogglePinned != null));
    final showFavorite =
        widget.showStatusIcons &&
        !widget.seamless &&
        (widget.feature.isFavorite ||
            (_hovered && widget.onToggleFavorite != null));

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
                  icon: LucideIcons.pin,
                  color: widget.feature.isPinned
                      ? colors.primary
                      : colors.mutedForeground,
                  // Identify the sidebar as the pin destination.
                  // ignore: foxy_lint/no_unapproved_tooltip
                  tooltip: widget.feature.isPinned ? '取消固定' : '钉到侧边栏',
                  onTap: widget.onTogglePinned,
                ),
              if (showFavorite)
                _CardActionIcon(
                  icon: LucideIcons.star,
                  color: widget.feature.isFavorite
                      ? favoriteColor
                      : colors.mutedForeground,
                  // Identify the home page as the favorite destination.
                  // ignore: foxy_lint/no_unapproved_tooltip
                  tooltip: widget.feature.isFavorite ? '取消收藏' : '收藏到首页',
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
                widget.feature.description,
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
