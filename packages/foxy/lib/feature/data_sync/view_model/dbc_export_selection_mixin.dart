import 'package:foxy/feature/data_sync/model/dbc_export_item.dart';
import 'package:foxy/feature/data_sync/model/dbc_export_table.dart';
import 'package:foxy/feature/data_sync/model/dbc_sync_progress.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:signals/signals.dart';

mixin DbcExportSelectionMixin {
  final items = signal<List<DbcExportItem>>([]);
  final status = signal(WorkflowStatus.idle);
  final progress = signal<double?>(null);
  final progressLabel = signal('');
  final progressDetail = signal('');

  List<DbcExportItem> get selectedExportableItems =>
      items.value.where((item) => item.selected && item.canSelect).toList();

  void applyProgress(DbcSyncProgress event) {
    if (status.value == WorkflowStatus.cancelling) {
      return;
    }
    status.value = WorkflowStatus.running;
    switch (event) {
      case DbcSyncStatus(:final message):
        progressLabel.value = message;
      case DbcSyncCount(
        :final fileName,
        :final completedFiles,
        :final totalFiles,
        :final processedRows,
      ):
        progress.value = totalFiles > 0 ? completedFiles / totalFiles : null;
        progressLabel.value = fileName;
        final rowText = processedRows > 0 ? '，$processedRows 行' : '';
        progressDetail.value = '已处理 $completedFiles / $totalFiles 个文件$rowText';
      case DbcSyncResult():
        break;
    }
  }

  /// The query belongs to the dialog. Selection persists across searches.
  ({
    List<DbcExportItem> visible,
    int selectedCount,
    bool canToggle,
    bool allVisibleSelected,
    String toggleLabel,
    String summary,
  })
  selectionFor(String query) {
    final visible = <DbcExportItem>[];
    var selectedCount = 0;
    var selectableCount = 0;
    var visibleSelected = 0;
    var visibleSelectable = 0;
    for (final item in items.value) {
      final matches = _matches(item, query);
      if (matches) visible.add(item);
      if (!item.canSelect) continue;
      selectableCount++;
      if (item.selected) selectedCount++;
      if (matches) {
        visibleSelectable++;
        if (item.selected) visibleSelected++;
      }
    }
    final allSelected =
        visibleSelectable > 0 && visibleSelected == visibleSelectable;
    final summary = '已选 $selectedCount / $selectableCount 张表';
    return (
      visible: visible,
      selectedCount: selectedCount,
      canToggle: visibleSelectable > 0,
      allVisibleSelected: allSelected,
      toggleLabel: query.isEmpty
          ? (allSelected ? '取消全选' : '全选')
          : (allSelected ? '取消匹配项' : '全选匹配项'),
      summary: query.isEmpty
          ? summary
          : '$summary · 匹配 ${visible.length} 张（已选 $visibleSelected）',
    );
  }

  void setAllSelectableSelected(bool selected, {String query = ''}) {
    items.value = [
      for (final item in items.value)
        if (item.canSelect &&
            item.selected != selected &&
            _matches(item, query))
          item.copyWith(selected: selected)
        else
          item,
    ];
  }

  void setItemSelected(String tableName, bool selected) {
    final nextItems = [...items.value];
    final index = nextItems.indexWhere((item) => item.tableName == tableName);
    if (index == -1 || !nextItems[index].canSelect) return;
    nextItems[index] = nextItems[index].copyWith(selected: selected);
    items.value = nextItems;
  }

  void setTables(List<DbcExportTable> tables) {
    items.value = [
      for (final table in tables)
        DbcExportItem(
          definition: table.definition,
          recordCount: table.recordCount,
          countError: switch (table.countError) {
            final error? => FoxyExceptions.message(error),
            null => null,
          },
          selected: table.countError == null,
        ),
    ];
  }

  bool _matches(DbcExportItem item, String query) =>
      query.isEmpty ||
      item.dbcFileName.toLowerCase().contains(query) ||
      item.tableName.toLowerCase().contains(query);
}
