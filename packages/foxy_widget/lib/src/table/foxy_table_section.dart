import 'package:flutter/material.dart';
import 'package:foxy_widget/src/table/foxy_pagination.dart';
import 'package:foxy_widget/src/token/foxy_spacing.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Shared table section with a pinned toolbar (create button + pagination)
/// above a bounded scrollable table.
///
/// Standalone list pages keep the default [card] (`true`) to wrap the section
/// in a [ShadCard]; detail-page sub-table tabs set [card] to `false` to sit
/// directly on the tab canvas with vertical padding.
class FoxyTableSection extends StatelessWidget {
  final VoidCallback onCreate;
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
    this.createEnabled = true,
    required this.page,
    this.pageSize = 50,
    required this.total,
    required this.onPageChange,
    this.card = true,
    required this.table,
  });

  @override
  Widget build(BuildContext context) {
    final content = Column(
      spacing: FoxySpacing.md,
      children: [
        Row(
          children: [
            ShadButton(
              enabled: createEnabled,
              onPressed: onCreate,
              child: const Text('新增'),
            ),
            const Spacer(),
            FoxyPagination(
              page: page,
              pageSize: pageSize,
              total: total,
              onChange: onPageChange,
            ),
          ],
        ),
        Expanded(child: table),
      ],
    );
    if (card) {
      return ShadCard(padding: const EdgeInsets.all(16), child: content);
    }
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: content,
    );
  }
}
