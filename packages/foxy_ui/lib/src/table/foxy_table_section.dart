import 'package:flutter/material.dart';
import 'package:foxy_ui/src/button/foxy_button.dart';
import 'package:foxy_ui/src/foxy_ui_labels.dart';
import 'package:foxy_ui/src/layout/foxy_list_page_scaffold.dart';
import 'package:foxy_ui/src/layout/foxy_tab.dart';
import 'package:foxy_ui/src/table/foxy_pagination.dart';
import 'package:foxy_ui/src/theme/foxy_theme.dart';

/// Shared table section with a pinned toolbar (create button + pagination)
/// above a bounded scrollable table.
///
/// The section renders no card of its own: the toolbar sits directly on the
/// canvas and only [table] keeps its single frame. Inside a [FoxyTabStyle]
/// scope (detail-page sub-table tabs) it adds vertical padding because the
/// tab style supplies horizontal content padding only; standalone list pages
/// already carry `FoxyListPageScaffold` padding.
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
    final list = FoxyListPageScaffold.maybeOf(context);
    final create = FoxyButton(
      enabled: createEnabled,
      onPressed: onCreate,
      child: Text(createLabel ?? FoxyUiLabels.of(context).create),
    );
    final pagination = FoxyPagination(
      page: page,
      pageSize: pageSize,
      total: total,
      onChange: onPageChange,
    );
    final content = Column(
      spacing: FoxyTheme.spacingLg,
      children: [
        if (list == null)
          Row(
            spacing: FoxyTheme.spacingMd,
            children: [
              create,
              Expanded(
                child: Align(
                  alignment: Alignment.centerRight,
                  child: pagination,
                ),
              ),
            ],
          )
        else
          _FoxyListToolbar(
            create: create,
            filter: list.filterButton,
            conditions: list.conditions,
            pagination: pagination,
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

class _FoxyListToolbar extends StatelessWidget {
  final Widget create;
  final Widget filter;
  final List<Widget> conditions;
  final Widget pagination;

  const _FoxyListToolbar({
    required this.create,
    required this.filter,
    required this.conditions,
    required this.pagination,
  });

  @override
  Widget build(BuildContext context) {
    final buttons = Row(
      mainAxisSize: MainAxisSize.min,
      spacing: FoxyTheme.spacingSm,
      children: [create, filter],
    );
    final applied = Wrap(
      spacing: FoxyTheme.spacingSm,
      runSpacing: FoxyTheme.spacingSm,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: conditions,
    );
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        // Reserve room for paging even when the active values are long.
        final inline = conditions.isNotEmpty && width >= 680;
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
                    child: pagination,
                  ),
                ] else
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: pagination,
                    ),
                  ),
              ],
            ),
            if (!inline && conditions.isNotEmpty) applied,
          ],
        );
      },
    );
  }
}
