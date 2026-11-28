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
        children.add(_Divider());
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
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final outline = colorScheme.outline;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Divider(color: outline.withValues(alpha: 0.2), height: 1),
    );
  }
}

class _TrendItem extends StatelessWidget {
  final ActivityLogEntity activity;

  const _TrendItem({required this.activity});

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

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
      leading: Icon(
        ActivityLogPresentation.actionIcon(activity.actionType),
        size: 14,
        color: ActivityLogPresentation.actionColor(activity.actionType),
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
              color: theme.colorScheme.mutedForeground,
            ),
          ),
        ],
      ),
      trailing: Icon(
        LucideIcons.chevronRight,
        size: 16,
        color: theme.colorScheme.mutedForeground,
      ),
    );
  }
}
