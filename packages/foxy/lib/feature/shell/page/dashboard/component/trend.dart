import 'package:flutter/material.dart';
import 'package:foxy/feature/activity_log/page/activity_log_detail.dart';
import 'package:foxy/feature/activity_log/page/activity_log_presentation.dart';
import 'package:foxy/feature/shell/page/dashboard/component/dashboard_card.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';

class Trend extends StatelessWidget {
  final List<ActivityLogEntity> activities;
  final bool loading;

  const Trend({super.key, required this.activities, this.loading = false});

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);

    if (loading && activities.isEmpty) {
      return DashboardCard(
        title: Text(context.t.shell.trend.developments),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: FoxyTheme.spacingLg,
            vertical: FoxyTheme.spacing2xl,
          ),
          child: Center(child: FoxyLoadingIndicator()),
        ),
      );
    }

    if (activities.isEmpty) {
      return DashboardCard(
        title: Text(context.t.shell.trend.developments),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: FoxyTheme.spacingLg,
            vertical: FoxyTheme.spacing2xl,
          ),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: FoxyTheme.spacingSm,
              children: [
                Icon(
                  HugeIcons.strokeRoundedPulse01,
                  size: FoxyTheme.iconSizeMd,
                  color: colors.mutedForeground.withValues(
                    alpha: FoxyTheme.alphaStrong,
                  ),
                ),
                Text(
                  context.t.shell.trend.noActivity,
                  style: TextStyle(
                    fontSize: FoxyTheme.fontSizeBody,
                    fontWeight: FoxyTheme.fontWeightMedium,
                    color: colors.mutedForeground,
                  ),
                ),
                Text(
                  context.t.shell.trend.theRecordsOfChangesThatEdit,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: FoxyTheme.fontSizeSmall,
                    color: colors.mutedForeground.withValues(
                      alpha: FoxyTheme.alphaStrong,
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
        children.add(const Divider(height: 1));
      }
      children.add(_TrendItem(activity: activities[i]));
    }

    return DashboardCard(
      title: Text(context.t.shell.trend.developments),
      child: Column(children: children),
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
  var _focused = false;

  @override
  Widget build(BuildContext context) {
    final activity = widget.activity;
    final theme = FoxyTheme.of(context);
    final colors = theme.colors;
    final actionColor = ActivityLogPresentation.actionColor(
      activity.actionType,
      brightness: theme.brightness,
    );

    final changes = activity.details?.fieldCount ?? 0;
    final summary = [
      '${context.t.metadata(activity.actionType.label)} ${activity.entityName}',
      if (changes > 0) context.t.shell.trend.fields('$changes'),
    ].join(' · ');

    final hoverBg = colors.accent.withValues(alpha: FoxyTheme.alphaStrong);

    void openDetail() {
      DialogUtil.show<void>(
        context: context,
        builder: (_) => ActivityLogDetail(activity: activity),
      );
    }

    return FocusableActionDetector(
      mouseCursor: SystemMouseCursors.click,
      onShowFocusHighlight: (focused) {
        if (_focused != focused) setState(() => _focused = focused);
      },
      actions: {
        ActivateIntent: CallbackAction<ActivateIntent>(
          onInvoke: (_) {
            openDetail();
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
        child: Semantics(
          button: true,
          label: summary,
          child: GestureDetector(
            key: ObjectKey(activity),
            behavior: HitTestBehavior.opaque,
            onTap: openDetail,
            child: AnimatedContainer(
              duration: FoxyTheme.motionDuration(context, FoxyTheme.motionFast),
              curve: FoxyTheme.motionCurve,
              color: _hovered || _focused
                  ? hoverBg
                  : hoverBg.withValues(alpha: 0),
              foregroundDecoration: _focused
                  ? BoxDecoration(
                      border: Border.all(
                        color: colors.ring.withValues(
                          alpha: FoxyTheme.alphaStrong,
                        ),
                      ),
                    )
                  : null,
              padding: const EdgeInsets.symmetric(
                horizontal: FoxyTheme.spacingLg,
                vertical: FoxyTheme.spacingSm,
              ),
              child: Row(
                spacing: FoxyTheme.spacingSm,
                children: [
                  Container(
                    width: 28,
                    height: 28,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: actionColor.withValues(
                        alpha: FoxyTheme.alphaSubtle,
                      ),
                      borderRadius: BorderRadius.circular(FoxyTheme.radiusSm),
                    ),
                    child: Icon(
                      ActivityLogPresentation.actionIcon(activity.actionType),
                      size: FoxyTheme.iconSizeSm,
                      color: actionColor,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      summary,
                      style: TextStyle(
                        fontSize: FoxyTheme.fontSizeBody,
                        fontWeight: FoxyTheme.fontWeightMedium,
                        color: colors.foreground,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Text(
                    ActivityLogPresentation.timeAgo(
                      activity.createdAt,
                      texts: context.t,
                    ),
                    style: TextStyle(
                      color: colors.mutedForeground,
                      fontSize: FoxyTheme.fontSizeSmall,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                  Icon(
                    HugeIcons.strokeRoundedArrowRight01,
                    size: FoxyTheme.iconSizeSm,
                    color: colors.mutedForeground,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
