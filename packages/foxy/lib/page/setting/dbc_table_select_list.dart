import 'package:flutter/material.dart';
import 'package:foxy/page/setting/dbc_export_table_row.dart';
import 'package:foxy/view_model/workflow/dbc_export_item.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Table-picker list shared by the DBC-export and MPQ-export dialogs:
/// file and record-count headers, an empty state, and one row per item.
class DbcTableSelectList extends StatelessWidget {
  final List<DbcExportItem> items;
  final ValueChanged<DbcExportItem> onToggle;

  /// Total unfiltered item count used to lock the list height so search
  /// filtering does not resize the enclosing dialog. Defaults to [items.length].
  final int? totalCount;

  /// Shown when [items] is empty (search with no hits vs. nothing at all).
  final String emptyText;

  const DbcTableSelectList({
    super.key,
    required this.items,
    required this.onToggle,
    this.totalCount,
    this.emptyText = '没有可导出的表',
  });

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    return Container(
      height: DialogUtil.listHeight(
        totalCount ?? items.length,
        rowHeight: 37,
        headerHeight: 34,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: theme.colorScheme.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: theme.colorScheme.muted.withValues(alpha: 0.72),
              border: Border(
                bottom: BorderSide(color: theme.colorScheme.border),
              ),
            ),
            child: Row(
              children: [
                // Matches checkbox outer width (16 + 2px border) + row spacing (10).
                const SizedBox(width: 28),
                Expanded(
                  child: Text(
                    '文件',
                    style: theme.textTheme.muted.copyWith(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                SizedBox(
                  width: 96,
                  child: Text(
                    '记录数',
                    textAlign: TextAlign.end,
                    style: theme.textTheme.muted.copyWith(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: items.isEmpty
                ? Center(child: Text(emptyText, style: theme.textTheme.muted))
                : ListView.separated(
                    itemCount: items.length,
                    separatorBuilder: (_, _) => Divider(
                      height: 1,
                      color: theme.colorScheme.border.withValues(alpha: 0.6),
                    ),
                    itemBuilder: (context, index) {
                      final item = items[index];
                      return DbcExportTableRow(
                        key: ValueKey(
                          '${item.tableName}:${item.selected}:${item.recordCountLabel}',
                        ),
                        item: item,
                        onChanged: (value) => onToggle(item),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  static void reportCountErrors(List<DbcExportItem> items) {
    final failed = items.where((item) => item.countFailed).toList();
    if (failed.isEmpty) return;
    final details = failed
        .map((item) => '${item.dbcFileName}：${item.countError}')
        .join('\n');
    DialogUtil.instance.error('${failed.length} 张表统计失败，已禁用勾选。\n$details');
  }
}
