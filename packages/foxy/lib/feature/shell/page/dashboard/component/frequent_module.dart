import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/feature_entity.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/shell/page/component/foxy_feature_card.dart';
import 'package:foxy/feature/shell/page/dashboard/component/dashboard_card.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';

/// Dashboard "frequent modules" grid. Receives only the already-filtered
/// favorite list and depends on no ViewModel; filtering and reactivity are
/// handled by the global Feature state's `computed`.
class FrequentModuleComponent extends StatelessWidget {
  static const _totalColumns = 3;
  static const _tileHeight = 136.0;

  final List<FeatureEntity> features;
  final void Function(RouterMenu menu)? onMenuTap;

  const FrequentModuleComponent({
    super.key,
    required this.features,
    this.onMenuTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);

    if (features.isEmpty) {
      return DashboardCard(
        title: Text(context.t.shell.frequentModule.commonFunctions),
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
                  HugeIcons.strokeRoundedStar,
                  size: FoxyTheme.iconSizeMd,
                  color: colors.mutedForeground.withValues(
                    alpha: FoxyTheme.alphaStrong,
                  ),
                ),
                Text(
                  context.t.shell.frequentModule.noFavorites,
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

    final rows = <Widget>[];
    for (
      var rowIndex = 0;
      rowIndex * _totalColumns < features.length;
      rowIndex++
    ) {
      if (rowIndex > 0) {
        rows.add(const Divider(height: 1));
      }
      final rowChildren = <Widget>[];
      for (var colIndex = 0; colIndex < _totalColumns; colIndex++) {
        final index = rowIndex * _totalColumns + colIndex;
        if (index >= features.length) {
          rowChildren.add(
            Expanded(
              child: SizedBox(
                height: _tileHeight,
                child: colIndex < _totalColumns - 1
                    ? DecoratedBox(
                        decoration: BoxDecoration(
                          border: Border(
                            right: BorderSide(color: colors.border),
                          ),
                        ),
                      )
                    : null,
              ),
            ),
          );
          continue;
        }
        final feature = features[index];
        rowChildren.add(
          Expanded(
            child: SizedBox(
              height: _tileHeight,
              child: FoxyFeatureCard(
                feature: feature,
                seamless: true,
                showStatusIcons: false,
                border: colIndex < _totalColumns - 1
                    ? Border(right: BorderSide(color: colors.border))
                    : null,
                onTap: () => onMenuTap?.call(feature.menu),
              ),
            ),
          ),
        );
      }
      rows.add(Row(children: rowChildren));
    }

    return DashboardCard(
      title: Text(context.t.shell.frequentModule.commonFunctions),
      child: Column(children: rows),
    );
  }
}
