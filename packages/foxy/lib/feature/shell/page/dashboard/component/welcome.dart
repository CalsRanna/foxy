import 'package:flutter/material.dart';
import 'package:foxy/feature/shell/page/component/foxy_logo.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class Welcome extends StatelessWidget {
  final int activityLogCount;
  final int featureCount;
  final bool loading;
  const Welcome({
    super.key,
    required this.activityLogCount,
    required this.featureCount,
    this.loading = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    final config = Database.instance.config;
    final support = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: FoxyTheme.spacingXs,
      children: [
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Text(
              context.t.shell.welcome.welcomeToFoxy,
              style: TextStyle(
                color: colors.foreground,
                fontSize: FoxyTheme.fontSizeTitle,
                fontWeight: FoxyTheme.fontWeightSemibold,
              ),
            ),
            if (config != null)
              Flexible(
                child: FoxyBadge.tinted(
                  config.database,
                  color: colors.primary,
                  size: FoxyBadgeSize.compact,
                ),
              ),
          ],
        ),
        Text(
          'AzerothCore · 3.3.5 (12340) · MySQL 8.x',
          style: TextStyle(
            color: colors.mutedForeground,
            fontSize: FoxyTheme.fontSizeSmall,
          ),
        ),
      ],
    );

    return ShadCard(
      padding: const EdgeInsets.all(FoxyTheme.spacingLg),
      child: Row(
        spacing: FoxyTheme.spacingLg,
        children: [
          const FoxyLogo(size: 38),
          Expanded(child: support),
          _StatBlock(
            label: context.t.shell.welcome.numberOfModules,
            value: loading ? '—' : '$featureCount',
          ),
          const SizedBox(height: 32, child: VerticalDivider(width: 1)),
          _StatBlock(
            label: context.t.shell.welcome.numberOfUses,
            value: loading ? '—' : '$activityLogCount',
          ),
        ],
      ),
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
