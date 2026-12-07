import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/feature_entity.dart';
import 'package:foxy/app/theme/foxy_theme.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class FoxyFeatureCard extends StatefulWidget {
  static const _featureIconMap = <String, IconData>{
    'pawPrint': LucideIcons.pawPrint,
    'swords': LucideIcons.swords,
    'badgeQuestionMark': LucideIcons.badgeQuestionMark,
    'mapPin': LucideIcons.mapPin,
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

class _CardActionIcon extends StatefulWidget {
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
  State<_CardActionIcon> createState() => _CardActionIconState();
}

class _CardActionIconState extends State<_CardActionIcon> {
  var _hovered = false;

  @override
  Widget build(BuildContext context) {
    final colors = ShadTheme.of(context).colorScheme;
    final iconWidget = AnimatedContainer(
      duration: const Duration(milliseconds: 100),
      width: 24,
      height: 24,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: _hovered && widget.onTap != null
            ? colors.accent
            : colors.accent.withValues(alpha: 0),
        borderRadius: BorderRadius.circular(FoxyRadius.sm),
      ),
      child: Icon(widget.icon, size: FoxyIconSize.sm, color: widget.color),
    );
    if (widget.onTap == null) return iconWidget;

    return ShadTooltip(
      builder: (_) => Text(widget.tooltip),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: Semantics(
          button: true,
          label: widget.tooltip,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: widget.onTap,
            child: iconWidget,
          ),
        ),
      ),
    );
  }
}

class _FoxyFeatureCardState extends State<FoxyFeatureCard> {
  var _hovered = false;

  @override
  Widget build(BuildContext context) {
    final colors = ShadTheme.of(context).colorScheme;
    final favoriteColor = FoxyTheme.warningAccentOf(context);
    final hoverSurface = colors.muted.withValues(alpha: 0.55);

    final child = GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: widget.onTap,
      onSecondaryTapDown: widget.onSecondaryTap != null
          ? (details) => widget.onSecondaryTap!(details.globalPosition)
          : null,
      child: widget.seamless
          ? AnimatedContainer(
              duration: const Duration(milliseconds: 120),
              decoration: BoxDecoration(
                border: widget.border,
                color: _hovered ? hoverSurface : colors.card,
              ),
              padding: const EdgeInsets.all(16),
              child: _buildContent(context, colors, favoriteColor),
            )
          : ShadCard(
              backgroundColor: colors.card,
              border: ShadBorder.all(
                color: _hovered
                    ? colors.primary.withValues(alpha: 0.45)
                    : colors.border,
                width: 1,
              ),
              shadows: _hovered
                  ? [
                      BoxShadow(
                        color: FoxyTheme.hoverShadowColorOf(context),
                        blurRadius: 12,
                        offset: const Offset(0, 3),
                      ),
                    ]
                  : null,
              padding: const EdgeInsets.all(16),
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
    ShadColorScheme colors,
    Color favoriteColor,
  ) {
    final iconData =
        FoxyFeatureCard._featureIconMap[widget.feature.icon] ??
        LucideIcons.circleAlert;
    final accent = _categoryAccent(context, widget.feature.category, colors);

    final iconBadge = Container(
      width: 36,
      height: 36,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: accent.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(FoxyRadius.md),
      ),
      child: Icon(iconData, size: FoxyIconSize.md, color: accent),
    );

    final tag = Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
      decoration: BoxDecoration(
        color: colors.muted,
        borderRadius: BorderRadius.circular(FoxyRadius.sm),
      ),
      child: Text(
        widget.feature.category.toUpperCase(),
        style: TextStyle(
          color: colors.mutedForeground,
          fontSize: FoxyFontSize.small,
          fontWeight: FontWeight.w500,
          height: 1.4,
        ),
      ),
    );

    final titleColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: FoxySpacing.xs,
      children: [
        Text(
          widget.feature.name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: colors.foreground,
            fontSize: FoxyFontSize.body,
            fontWeight: FontWeight.w600,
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
      spacing: FoxySpacing.sm,
      children: [
        iconBadge,
        Expanded(child: titleColumn),
        if (showPin || showFavorite)
          Row(
            mainAxisSize: MainAxisSize.min,
            spacing: FoxySpacing.xs,
            children: [
              if (showPin)
                _CardActionIcon(
                  icon: LucideIcons.pin,
                  color: widget.feature.isPinned
                      ? colors.primary
                      : colors.mutedForeground,
                  tooltip: widget.feature.isPinned ? '取消固定' : '钉到侧边栏',
                  onTap: widget.onTogglePinned,
                ),
              if (showFavorite)
                _CardActionIcon(
                  icon: LucideIcons.star,
                  color: widget.feature.isFavorite
                      ? favoriteColor
                      : colors.mutedForeground,
                  tooltip: widget.feature.isFavorite ? '取消收藏' : '收藏到首页',
                  onTap: widget.onToggleFavorite,
                ),
            ],
          ),
      ],
    );

    final descriptionStyle = TextStyle(
      fontSize: FoxyFontSize.small,
      height: 1.5,
      color: colors.mutedForeground,
    );
    final lineHeight = _measureLineHeight(descriptionStyle);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: FoxySpacing.sm,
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

  Color _categoryAccent(
    BuildContext context,
    String category,
    ShadColorScheme colors,
  ) {
    return switch (category.toLowerCase()) {
      'database' => colors.primary,
      'dbc' => FoxyTheme.dbcAccentOf(context),
      _ => FoxyTheme.neutralAccentOf(context),
    };
  }

  /// The line height is determined by font metrics (ascent + descent + leading),
  /// not by the text content. A single space suffices to measure it.
  double _measureLineHeight(TextStyle style) {
    final painter = TextPainter(
      text: TextSpan(text: ' ', style: style),
      textDirection: TextDirection.ltr,
    )..layout();
    return painter.preferredLineHeight;
  }
}
