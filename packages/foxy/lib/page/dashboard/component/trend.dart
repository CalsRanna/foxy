import 'package:flutter/material.dart';
import 'package:foxy/entity/activity_log_entity.dart';
import 'package:foxy/page/dashboard/component/activity_log_detail.dart';
import 'package:foxy/page/dashboard/component/activity_log_presentation.dart';
import 'package:foxy/page/dashboard/component/foxy_card.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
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
          padding: const EdgeInsets.symmetric(vertical: 80),
          child: Center(
            child: Text(
              '暂无动态',
              style: theme.textTheme.muted.copyWith(
                color: theme.colorScheme.mutedForeground,
              ),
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
      child: Material(
        type: MaterialType.transparency,
        child: Column(children: children),
      ),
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
      child: Divider(color: border, height: 1, thickness: 1),
    );
  }
}

class _TrendItem extends StatelessWidget {
  final ActivityLogEntity activity;

  const _TrendItem({required this.activity});

  @override
  Widget build(BuildContext context) {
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

    return ListTile(
      key: ObjectKey(activity),
      dense: true,
      onTap: () => DialogUtil.show<void>(
        context: context,
        builder: (_) => ActivityLogDetail(activity: activity),
      ),
      leading: Container(
        width: 28,
        height: 28,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: actionColor.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Icon(
          ActivityLogPresentation.actionIcon(activity.actionType),
          size: 14,
          color: actionColor,
        ),
      ),
      title: Row(
        spacing: 8,
        children: [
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
              fontSize: 12,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
      trailing: Icon(
        LucideIcons.chevronRight,
        size: 15,
        color: colors.mutedForeground,
      ),
    );
  }
}
