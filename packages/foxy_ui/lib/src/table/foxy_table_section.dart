import 'package:flutter/material.dart';
import 'package:foxy_ui/src/button/foxy_button.dart';
import 'package:foxy_ui/src/foxy_ui_defaults.dart';
import 'package:foxy_ui/src/foxy_ui_labels.dart';
import 'package:foxy_ui/src/table/foxy_pagination.dart';
import 'package:foxy_ui/src/theme/foxy_theme.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Shared table section with a pinned toolbar (create button + pagination)
/// above a bounded scrollable table.
///
/// Standalone list pages keep the default [card] (`true`) to wrap the section
/// in a [ShadCard]; detail-page sub-table tabs set [card] to `false` to sit
/// directly on the tab canvas with vertical padding.
class FoxyTableSection extends StatelessWidget {
  final VoidCallback onCreate;
  final String? createLabel;
  final bool createEnabled;
  final int page;
  final int pageSize;
  final int total;
  final ValueChanged<int> onPageChange;
  final bool card;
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
    this.card = true,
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
              child: Text(
                createLabel ??
                    FoxyUiLabels.maybeOf(context)?.create ??
                    FoxyUiDefaults.commonCreate,
              ),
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
    if (card) {
      return ShadCard(
        padding: const EdgeInsets.all(FoxyTheme.spacingLg),
        child: content,
      );
    }
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: FoxyTheme.spacingLg),
      child: content,
    );
  }
}
