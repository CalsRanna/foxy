import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/feature_entity.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/shell/page/component/foxy_feature_card.dart';
import 'package:foxy/feature/shell/page/dashboard/component/dashboard_card.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Dashboard "frequent modules" grid. Receives only the already-filtered
/// favorite list and depends on no ViewModel; filtering and reactivity are
/// handled by the global Feature state's `computed`.
class FrequentModuleComponent extends StatelessWidget {
  final List<FeatureEntity> features;
  final void Function(RouterMenu menu)? onMenuTap;

  const FrequentModuleComponent({
    super.key,
    required this.features,
    this.onMenuTap,
  });

  @override
  Widget build(BuildContext context) {
    const totalColumns = 3;
    final colors = FoxyTheme.colorsOf(context);

    if (features.isEmpty) {
      return DashboardCard(
        title: const Text('常用功能'),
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
                  LucideIcons.star,
                  size: FoxyTheme.iconSizeMd,
                  color: colors.mutedForeground.withValues(
                    alpha: FoxyTheme.alphaStrong,
                  ),
                ),
                Text(
                  '还没有收藏的功能，在「更多功能」中点击星标或右键即可收藏。',
                  style: TextStyle(
                    fontSize: FoxyTheme.fontSizeBody,
                    color: colors.mutedForeground,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final tiles = features.map((feature) {
      return SizedBox(
        height: 120,
        child: FoxyFeatureCard(
          feature: feature,
          showStatusIcons: false,
          onTap: () {
            final menu = RouterMenu.values.byName(feature.routerMenu);
            onMenuTap?.call(menu);
          },
        ),
      );
    }).toList();

    final rows = <Widget>[];
    for (var i = 0; i < tiles.length; i += totalColumns) {
      final end = (i + totalColumns > tiles.length)
          ? tiles.length
          : i + totalColumns;
      final rowWidgets = tiles
          .sublist(i, end)
          .map((t) => Expanded(child: t))
          .toList();
      while (rowWidgets.length < totalColumns) {
        rowWidgets.add(const Expanded(child: SizedBox()));
      }
      rows.add(Row(spacing: FoxyTheme.spacingMd, children: rowWidgets));
    }

    return DashboardCard(
      title: const Text('常用功能'),
      child: Padding(
        padding: const EdgeInsets.all(FoxyTheme.spacingLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: FoxyTheme.spacingMd,
          children: rows,
        ),
      ),
    );
  }
}
