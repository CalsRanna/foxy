import 'package:flutter/material.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class Welcome extends StatelessWidget {
  final int activityLogCount;
  final int featureCount;
  const Welcome({
    super.key,
    required this.activityLogCount,
    required this.featureCount,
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
          mainAxisSize: MainAxisSize.min,
          spacing: FoxyTheme.spacingSm,
          children: [
            Text(
              '欢迎使用 Foxy',
              style: TextStyle(
                color: colors.foreground,
                fontSize: FoxyTheme.fontSizeTitle,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.2,
              ),
            ),
            if (config != null)
              FoxyBadge.tinted(
                config.database,
                color: colors.primary,
                size: FoxyBadgeSize.compact,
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
          Image.asset(
            'asset/image/logo.png',
            width: 38,
            height: 38,
            fit: BoxFit.contain,
          ),
          support,
          const Spacer(),
          _StatBlock(label: '模块数', value: '$featureCount'),
          const SizedBox(height: 32, child: VerticalDivider(width: 1)),
          _StatBlock(label: '使用次数', value: '$activityLogCount'),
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
            fontWeight: FontWeight.w600,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
      ],
    );
  }
}
