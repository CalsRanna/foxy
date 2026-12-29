import 'package:flutter/material.dart';
import 'package:foxy/feature/data_sync/model/dbc_export_item.dart';
import 'package:foxy/feature/data_sync/page/dbc_export_table_row.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';

/// Table-picker list shared by the DBC-export and MPQ-export dialogs:
/// file and record-count headers, an empty state, and one row per item.
class DbcTableSelectList extends StatelessWidget {
  final List<DbcExportItem> items;
  final ValueChanged<DbcExportItem> onToggle;

  /// Total unfiltered item count used to lock the list height so search
  /// filtering does not resize the enclosing dialog. Defaults to [items.length].
  final int? totalCount;

  /// Shown when [items] is empty (search with no hits vs. nothing at all).
  final FoxyMessage emptyText;

  const DbcTableSelectList({
    super.key,
    required this.items,
    required this.onToggle,
    this.totalCount,
    this.emptyText = FoxyMsg.metadataDbcTableSelectListNoTablesToExport,
  });

  @override
  Widget build(BuildContext context) {
    final theme = FoxyTheme.of(context);
    final itemIndexByTableName = {
      for (final (index, item) in items.indexed) item.tableName: index,
    };
    return FoxyDialog.panel(
      context,
      height: DialogUtil.listHeight(
        totalCount ?? items.length,
        rowHeight: 37,
        headerHeight: 34,
      ),
      child: Column(
        children: [
          FoxyDialog.tableHeader(
            context,
            child: Row(
              children: [
                // Matches checkbox outer width (16 + 2px border) + row spacing (8).
                // ignore: foxy_lint/no_sized_box_spacing
                SizedBox(width: 26),
                Expanded(child: Text(context.t.sync.dbcTableSelectList.file)),
                SizedBox(
                  width: 96,
                  child: Text(
                    context.t.sync.dbcTableSelectList.records,
                    textAlign: TextAlign.end,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: items.isEmpty
                ? Center(
                    child: Text(
                      context.t.resolve(emptyText),
                      style: TextStyle(
                        fontSize: FoxyTheme.fontSizeBody,
                        color: theme.colors.mutedForeground,
                      ),
                    ),
                  )
                : ListView.separated(
                    itemCount: items.length,
                    findItemIndexCallback: (key) {
                      if (key is! ValueKey<String>) return null;
                      return itemIndexByTableName[key.value];
                    },
                    separatorBuilder: (_, _) => const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final item = items[index];
                      return DbcExportTableRow(
                        key: ValueKey<String>(item.tableName),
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
    final summary = FoxyTexts.msg.sync.dbcSyncSummary;
    final details = failed
        .map(
          (item) => summary.sourceError(
            source: item.dbcFileName,
            failure:
                item.countFailure ??
                FoxyTexts.msg.errors.detail(item.countError!),
          ),
        )
        .reduce((first, second) => summary.join(first: first, second: second));
    DialogUtil.instance.errorMessage(
      FoxyTexts.msg.sync.dbcTableSelectList.reportCountErrors(
        value: '${failed.length}',
        details: details,
      ),
    );
  }
}
