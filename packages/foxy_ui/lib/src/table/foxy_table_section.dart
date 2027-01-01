import 'package:flutter/material.dart';
import 'package:foxy_ui/src/button/foxy_button.dart';
import 'package:foxy_ui/src/foxy_ui_labels.dart';
import 'package:foxy_ui/src/layout/foxy_tab.dart';
import 'package:foxy_ui/src/table/foxy_pagination.dart';
import 'package:foxy_ui/src/theme/foxy_theme.dart';

/// Keeps filters beside the page actions, with paging or categories on the right.
class FoxyListToolbar extends StatelessWidget {
  final Widget? leading;
  final Widget trailing;

  const FoxyListToolbar({super.key, this.leading, required this.trailing});

  @override
  Widget build(BuildContext context) {
    final scope = FoxyListToolbarScope.maybeOf(context);
    final end = Expanded(
      child: Align(alignment: Alignment.centerRight, child: trailing),
    );
    if (scope == null) {
      return Row(spacing: FoxyTheme.spacingMd, children: [?leading, end]);
    }
    final buttons = Row(
      mainAxisSize: MainAxisSize.min,
      spacing: FoxyTheme.spacingSm,
      children: [?leading, scope.filterButton],
    );
    final applied = Wrap(
      spacing: FoxyTheme.spacingSm,
      runSpacing: FoxyTheme.spacingSm,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: scope.conditions,
    );
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        // Reserve room for the trailing controls even when values are long.
        final inline = scope.conditions.isNotEmpty && width >= 680;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: FoxyTheme.spacingMd,
          children: [
            Row(
              spacing: FoxyTheme.spacingLg,
              children: [
                buttons,
                if (inline) ...[
                  Expanded(child: applied),
                  ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: width / 2),
                    child: trailing,
                  ),
                ] else
                  end,
              ],
            ),
            if (!inline && scope.conditions.isNotEmpty) applied,
          ],
        );
      },
    );
  }
}

/// Supplies the filter controls to a standalone page's [FoxyListToolbar].
class FoxyListToolbarScope extends InheritedWidget {
  final Widget filterButton;
  final List<Widget> conditions;

  const FoxyListToolbarScope({
    super.key,
    required this.filterButton,
    required this.conditions,
    required super.child,
  });

  @override
  bool updateShouldNotify(FoxyListToolbarScope oldWidget) =>
      filterButton != oldWidget.filterButton ||
      conditions != oldWidget.conditions;

  static FoxyListToolbarScope? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<FoxyListToolbarScope>();
}

/// Shared table section with a pinned toolbar (create button + pagination)
/// above a bounded scrollable table.
///
/// The section renders no card of its own: the toolbar sits directly on the
/// canvas and only [table] keeps its single frame. Inside a [FoxyTabStyle]
/// scope (detail-page sub-table tabs) it adds vertical padding because the
/// tab style supplies only horizontal padding. Standalone lists provide
/// their own page padding.
class FoxyTableSection extends StatelessWidget {
  final VoidCallback onCreate;
  final String? createLabel;
  final bool createEnabled;
  final int page;
  final int pageSize;
  final int total;
  final ValueChanged<int> onPageChange;
  final Widget table;

  const FoxyTableSection({
    super.key,
    required this.onCreate,
    this.createLabel,
    this.createEnabled = true,
    required this.page,
    this.pageSize = FoxyPagination.defaultPageSize,
    required this.total,
    required this.onPageChange,
    required this.table,
  });

  @override
  Widget build(BuildContext context) {
    final content = Column(
      spacing: FoxyTheme.spacingLg,
      children: [
        FoxyListToolbar(
          leading: FoxyButton(
            enabled: createEnabled,
            onPressed: onCreate,
            child: Text(createLabel ?? FoxyUiLabels.of(context).create),
          ),
          trailing: FoxyPagination(
            page: page,
            pageSize: pageSize,
            total: total,
            onChange: onPageChange,
          ),
        ),
        Expanded(child: table),
      ],
    );
    if (FoxyTabStyle.maybeOf(context) != null) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: FoxyTheme.spacingLg),
        child: content,
      );
    }
    return content;
  }
}
