import 'package:foxy/feature/data_sync/model/dbc_export_item.dart';
import 'package:foxy/feature/data_sync/model/dbc_export_table.dart';
import 'package:foxy/feature/data_sync/model/dbc_sync_progress.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:signals/signals.dart';

mixin DbcExportSelectionMixin {
  final items = signal<List<DbcExportItem>>([]);
  final status = signal(WorkflowStatus.idle);
  final progress = signal<double?>(null);
  final progressLabel = signal('');
  final progressDetail = signal('');
  DbcSyncCount? _lastCount;
  FoxyMessage? _statusText;
  List<DbcExportItem> get selectedExportableItems =>
      items.value.where((item) => item.selected && item.canSelect).toList();

  void applyProgress(DbcSyncProgress event) {
    if (status.value == WorkflowStatus.cancelling) {
      return;
    }
    status.value = WorkflowStatus.running;
    switch (event) {
      case DbcSyncStatus(:final message, :final statusText):
        _statusText = statusText;
        progressLabel.value = message;
      case final DbcSyncCount count:
        _statusText = null;
        _lastCount = count;
        final completedFiles = count.completedFiles;
        final totalFiles = count.totalFiles;
        progress.value = totalFiles > 0 ? completedFiles / totalFiles : null;
        progressLabel.value = count.fileName;
        progressDetail.value = _formatCount(count, FoxyTexts.chinese);
      case DbcSyncResult():
        break;
    }
  }

  String progressText(FoxyTexts texts) {
    final detail = progressDetail.value;
    final event = _lastCount;
    if (event == null || detail.isEmpty) return detail;
    return _formatCount(event, texts);
  }

  String progressTitle(FoxyTexts texts) {
    final current = progressLabel.value;
    final message = _statusText;
    if (message != null && current == FoxyTexts.chinese.resolve(message)) {
      return texts.resolve(message);
    }
    return current;
  }

  /// The query belongs to the dialog. Selection persists across searches.
  ({
    List<DbcExportItem> visible,
    int selectedCount,
    bool canToggle,
    bool allVisibleSelected,
    FoxyMessage toggleLabel,
    String summary,
  })
  selectionFor(String query, {FoxyTexts? texts}) {
    final t = texts ?? FoxyTexts.chinese;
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
    final summary = t.sync.dbcExportSelectionMixin.selectedList(
      selectedCount: '$selectedCount',
      selectableCount: '$selectableCount',
    );
    return (
      visible: visible,
      selectedCount: selectedCount,
      canToggle: visibleSelectable > 0,
      allVisibleSelected: allSelected,
      toggleLabel: query.isEmpty
          ? (allSelected
                ? FoxyMsg.metadataDbcExportSelectionMixinCancelAll
                : FoxyMsg.metadataDbcExportSelectionMixinSelectAll)
          : (allSelected
                ? FoxyMsg.metadataDbcExportSelectionMixinCancelMatch
                : FoxyMsg.metadataDbcExportSelectionMixinSelectMatches),
      summary: query.isEmpty
          ? summary
          : t.sync.dbcExportSelectionMixin.selectionSummaryWithMatches(
              summary: summary,
              value: '${visible.length}',
              visibleSelected: '$visibleSelected',
            ),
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

  void setProgressMessage(FoxyMessage message) {
    _statusText = message;
    progressLabel.value = FoxyTexts.chinese.resolve(message);
  }

  void setTables(List<DbcExportTable> tables) {
    items.value = [
      for (final table in tables)
        DbcExportItem(
          definition: table.definition,
          recordCount: table.recordCount,
          countFailure: switch (table.countError) {
            final error? => FoxyExceptions.describe(error),
            null => null,
          },
          selected: table.countError == null,
        ),
    ];
  }

  String _formatCount(DbcSyncCount event, FoxyTexts texts) {
    final rowText = event.processedRows > 0
        ? texts.sync.dbcExportSelectionMixin.okay('${event.processedRows}')
        : '';
    return texts.sync.dbcExportSelectionMixin.applyProgress(
      completedFiles: '${event.completedFiles}',
      totalFiles: '${event.totalFiles}',
      rowText: rowText,
    );
  }

  bool _matches(DbcExportItem item, String query) =>
      query.isEmpty ||
      item.dbcFileName.toLowerCase().contains(query) ||
      item.tableName.toLowerCase().contains(query);
}
