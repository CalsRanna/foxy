import 'package:flutter/material.dart';
import 'package:foxy/feature/activity_log/page/activity_log_detail.dart';
import 'package:foxy/feature/activity_log/page/activity_log_presentation.dart';
import 'package:foxy/feature/shell/page/dashboard/component/foxy_card.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class Trend extends StatelessWidget {
  final List<ActivityLogEntity> activities;

  const Trend({super.key, required this.activities});

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

    if (activities.isEmpty) {
      return FoxyCard(
        title: const Text('动态'),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 44),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: FoxySpacing.sm,
              children: [
                Icon(
                  LucideIcons.activity,
                  size: FoxyIconSize.md,
                  color: theme.colorScheme.mutedForeground.withValues(
                    alpha: 0.7,
                  ),
                ),
                Text(
                  '暂无动态',
                  style: theme.textTheme.small.copyWith(
                    color: theme.colorScheme.mutedForeground,
                  ),
                ),
                Text(
                  '编辑、复制或删除数据后的变更记录将显示在这里',
                  style: theme.textTheme.muted.copyWith(
                    fontSize: FoxyFontSize.small,
                    color: theme.colorScheme.mutedForeground.withValues(
                      alpha: 0.8,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final children = <Widget>[];
    for (var i = 0; i < activities.length; i++) {
      if (i > 0) {
        children.add(const _Divider());
      }
      children.add(_TrendItem(activity: activities[i]));
    }

    return FoxyCard(
      title: const Text('动态'),
      child: Column(children: children),
    );
  }
}

class _Divider extends StatelessWidget {
  const _Divider();

  @override
  Widget build(BuildContext context) {
    final border = ShadTheme.of(context).colorScheme.border;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Divider(
        color: border.withValues(alpha: 0.6),
        height: 1,
        thickness: 1,
      ),
    );
  }
}

class _TrendItem extends StatefulWidget {
  final ActivityLogEntity activity;

  const _TrendItem({required this.activity});

  @override
  State<_TrendItem> createState() => _TrendItemState();
}

class _TrendItemState extends State<_TrendItem> {
  var _hovered = false;

  @override
  Widget build(BuildContext context) {
    final activity = widget.activity;
    final theme = ShadTheme.of(context);
    final colors = theme.colorScheme;
    final actionColor = ActivityLogPresentation.actionColor(
      activity.actionType,
      brightness: theme.brightness,
    );

    final changes = activity.details?.fieldCount ?? 0;
    final summary = [
      '${activity.actionType.label} ${activity.entityName}',
      if (changes > 0) '$changes 个字段',
    ].join(' · ');

    final hoverBg = colors.accent.withValues(alpha: 0.75);

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        key: ObjectKey(activity),
        behavior: HitTestBehavior.opaque,
        onTap: () => DialogUtil.show<void>(
          context: context,
          builder: (_) => ActivityLogDetail(activity: activity),
        ),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 100),
          color: _hovered ? hoverBg : hoverBg.withValues(alpha: 0),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            spacing: FoxySpacing.sm,
            children: [
              Container(
                width: 28,
                height: 28,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: actionColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(FoxyRadius.sm),
                ),
                child: Icon(
                  ActivityLogPresentation.actionIcon(activity.actionType),
                  size: FoxyIconSize.sm,
                  color: actionColor,
                ),
              ),
              Expanded(
                child: Text(
                  summary,
                  style: theme.textTheme.small,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Text(
                ActivityLogPresentation.timeAgo(activity.createdAt),
                style: theme.textTheme.muted.copyWith(
                  color: colors.mutedForeground,
                  fontSize: FoxyFontSize.small,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              Icon(
                LucideIcons.chevronRight,
                size: FoxyIconSize.sm,
                color: colors.mutedForeground,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
