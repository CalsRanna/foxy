import 'package:flutter/material.dart';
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
    final avatar = Container(
      width: 64,
      height: 64,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: colors.border),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(13),
        child: Image.asset(
          'asset/image/icon.png',
          fit: BoxFit.cover,
          height: 64,
          width: 64,
        ),
      ),
    );
    final support = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 4,
      children: [
        Text(
          '欢迎使用 Foxy！',
          style: TextStyle(
            color: colors.foreground,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          '支持 AzerothCore · 3.3.5 (12340) · MySQL 8.x',
          style: TextStyle(color: colors.mutedForeground, fontSize: 13),
        ),
      ],
    );

    return ShadCard(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        spacing: 16,
        children: [
          avatar,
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
