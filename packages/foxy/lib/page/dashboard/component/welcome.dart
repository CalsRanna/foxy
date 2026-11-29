import 'package:flutter/material.dart';
import 'package:foxy/infrastructure/database/database.dart';
import 'package:foxy/theme/foxy_theme.dart';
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
    final colors = ShadTheme.of(context).colorScheme;
    final config = Database.instance.config;
    final support = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 4,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 8,
          children: [
            Text(
              '欢迎使用 Foxy',
              style: TextStyle(
                color: colors.foreground,
                fontSize: 18,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.2,
              ),
            ),
            if (config != null)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                decoration: BoxDecoration(
                  color: colors.primary.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Text(
                  config.database,
                  style: FoxyTheme.monoStyle.copyWith(
                    color: colors.primary,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
          ],
        ),
        Text(
          'AzerothCore · 3.3.5 (12340) · MySQL 8.x',
          style: TextStyle(color: colors.mutedForeground, fontSize: 12.5),
        ),
      ],
    );

    return ShadCard(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        spacing: 16,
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
          SizedBox(
            height: 32,
            child: VerticalDivider(color: colors.border, thickness: 1),
          ),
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
    final colors = ShadTheme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      spacing: 2,
      children: [
        Text(
          label,
          style: TextStyle(color: colors.mutedForeground, fontSize: 12),
        ),
        Text(
          value,
          style: TextStyle(
            color: colors.foreground,
            fontSize: 22,
            fontWeight: FontWeight.w600,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
      ],
    );
  }
}
