import 'package:flutter/material.dart';
import 'package:foxy_ui/src/layout/foxy_header.dart';
import 'package:foxy_ui/src/theme/foxy_theme.dart';

/// [actions] sit at the end of the fixed-height title row. [trailing] is
/// centered alongside both the title row and the optional [bottom] content.
///
/// Bordered headers have equal vertical insets, including the bottom border.
/// Detail headers leave a smaller gap above the tab bar that follows.
class FoxyPageHeader extends StatelessWidget {
  static const double _titleRowHeight = FoxyTheme.buttonSizeMd;
  static const double _borderWidth = 1.0;

  final String title;
  final List<Widget> badges;
  final List<Widget> actions;
  final Widget? bottom;
  final Widget? trailing;
  final bool showBottomBorder;

  const FoxyPageHeader({
    super.key,
    required this.title,
    this.badges = const [],
    this.actions = const [],
    this.bottom,
    this.trailing,
    this.showBottomBorder = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    final titleRow = SizedBox(
      height: _titleRowHeight,
      child: Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(
            child: Row(
              spacing: FoxyTheme.spacingSm,
              children: [FoxyHeader(title), ...badges],
            ),
          ),
          ...actions,
        ],
      ),
    );
    return Container(
      padding: EdgeInsets.fromLTRB(
        FoxyTheme.spacingLg,
        FoxyTheme.spacingLg,
        FoxyTheme.spacingLg,
        showBottomBorder
            ? FoxyTheme.spacingLg - _borderWidth
            : FoxyTheme.spacingXs,
      ),
      decoration: BoxDecoration(
        color: colors.card,
        border: showBottomBorder
            ? Border(
                bottom: BorderSide(color: colors.border, width: _borderWidth),
              )
            : null,
      ),
      child: Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: FoxyTheme.spacingSm,
              children: [titleRow, ?bottom],
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}
