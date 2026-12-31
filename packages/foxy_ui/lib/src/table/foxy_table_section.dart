import 'package:flutter/material.dart';
import 'package:foxy_ui/src/button/foxy_button.dart';
import 'package:foxy_ui/src/foxy_ui_labels.dart';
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
/// already carry `FoxyListPageLayout` padding.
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
        Row(
          spacing: FoxyTheme.spacingMd,
          children: [
            FoxyButton(
              enabled: createEnabled,
              onPressed: onCreate,
              child: Text(createLabel ?? FoxyUiLabels.of(context).create),
            ),
            Expanded(
              child: Align(
                alignment: Alignment.centerRight,
                child: FoxyPagination(
                  page: page,
                  pageSize: pageSize,
                  total: total,
                  onChange: onPageChange,
                ),
              ),
            ),
          ],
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
