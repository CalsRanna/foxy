import 'package:flutter/material.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_ui/foxy_ui.dart';

class DashboardStatistics extends StatelessWidget {
  final int activityLogCount;
  final int featureCount;
  final bool loading;

  const DashboardStatistics({
    super.key,
    required this.activityLogCount,
    required this.featureCount,
    this.loading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: FoxyTheme.spacingLg,
      children: [
        _StatBlock(
          label: context.t.shell.dashboard.numberOfModules,
          value: loading ? '—' : '$featureCount',
        ),
        const SizedBox(
          height: FoxyTheme.spacing2xl,
          child: VerticalDivider(width: 1),
        ),
        _StatBlock(
          label: context.t.shell.dashboard.numberOfUses,
          value: loading ? '—' : '$activityLogCount',
        ),
      ],
    );
  }
}

class _StatBlock extends StatelessWidget {
  final String label;
  final String value;

  const _StatBlock({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      spacing: FoxyTheme.spacingXs,
      children: [
        Text(
          label,
          style: TextStyle(
            color: colors.mutedForeground,
            fontSize: FoxyTheme.fontSizeSmall,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            color: colors.foreground,
            fontSize: FoxyTheme.fontSizeTitle,
            fontWeight: FoxyTheme.fontWeightSemibold,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
      ],
    );
  }
}
