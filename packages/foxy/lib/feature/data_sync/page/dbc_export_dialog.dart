import 'package:flutter/material.dart';
import 'package:foxy/app/theme/foxy_theme.dart';
import 'package:foxy/feature/data_sync/model/dbc_export_item.dart';
import 'package:foxy/feature/data_sync/model/dbc_sync_progress.dart';
import 'package:foxy/feature/data_sync/page/dbc_table_select_list.dart';
import 'package:foxy/feature/data_sync/view_model/dbc_export_workflow_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals/signals_flutter.dart';

class DbcExportDialog extends StatefulWidget {
  final DbcExportWorkflowViewModel vm;
  const DbcExportDialog({super.key, required this.vm});

  @override
  State<DbcExportDialog> createState() => _DbcExportDialogState();
}

class _DbcExportDialogState extends State<DbcExportDialog>
    with DialogErrorState {
  final _searchController = TextEditingController();

  /// The following states use signals: SignalBuilder subscribes directly, avoiding
  /// a parent setState rebuilding the SignalBuilder and triggering signals_flutter's
  /// didUpdateWidget→recompute chain that would break the subscription.
  final _loaded = signal(false);
  final _query = signal('');

  @override
  ReadonlySignal<String?> get dialogError => _vm.errorMessage;

  DbcExportWorkflowViewModel get _vm => widget.vm;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        // Explicitly subscribe to the list signal so select-all/deselect
        // refreshes the whole table.
        final allItems = _vm.items.value;
        final workflowStatus = _vm.status.value;
        final exporting =
            workflowStatus == WorkflowStatus.preparing ||
            workflowStatus == WorkflowStatus.running ||
            workflowStatus == WorkflowStatus.cancelling;
        final success = workflowStatus == WorkflowStatus.succeeded;

        if (!_loaded.value && !exporting) {
          return FoxyDialog(
            title: '导出 DBC',
            dismissible: false,
            child: FoxyDialog.loadingPanel(context, label: '正在读取表统计'),
          );
        }

        if (success) {
          final result = _vm.result.value;
          final warnings = result?.warnings ?? const <DbcSyncWarning>[];
          return FoxyDialog(
            title: '导出完成',
            actions: [
              ShadButton(
                onPressed: () => Navigator.of(context).maybePop(),
                child: const Text('确定'),
              ),
            ],
            child: SelectionArea(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: FoxySpacing.md,
                children: [
                  FoxyDialog.body(
                    '成功导出 ${result?.completed ?? 0} 个文件'
                    '${(result?.skipped ?? 0) > 0 ? '，跳过 ${result!.skipped} 个空表' : ''}。',
                  ),
                  if (warnings.isNotEmpty)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: FoxySpacing.sm,
                      children: [
                        Icon(
                          LucideIcons.alertTriangle,
                          size: FoxyIconSize.md,
                          color: FoxyTheme.warningAccentOf(context),
                        ),
                        Expanded(
                          child: FoxyDialog.body(
                            warnings.map((w) => w.message).join('\n\n'),
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          );
        }

        if (exporting) {
          // While a task is in flight, block every way out (Esc, back
          // gesture): closing the dialog mid-run would leave the task
          // running in the background with no visible state. Cancel (the
          // only exit shown here) is in-dialog.
          return FoxyDialog(
            title: '正在导出 DBC',
            dismissible: false,
            actions: [
              ShadButton.outline(
                enabled: workflowStatus != WorkflowStatus.cancelling,
                onPressed: _vm.cancel,
                child: Text(
                  workflowStatus == WorkflowStatus.cancelling ? '正在取消' : '取消导出',
                ),
              ),
            ],
            child: FoxyDialog.progressPanel(
              context,
              ratio: _vm.progress.value,
              label: _vm.progressLabel.value,
              detail: _vm.progressDetail.value,
            ),
          );
        }

        final items = _filterItems(allItems);
        final selectedCount = allItems
            .where((item) => item.selected && item.canSelect)
            .length;
        final selectableCount = allItems.where((item) => item.canSelect).length;
        final allSelected =
            selectableCount > 0 &&
            allItems
                .where((item) => item.canSelect)
                .every((item) => item.selected);
        final hasOutputDirectory = _vm.outputDirectory.value != null;

        return FoxyDialog(
          title: '导出 DBC',
          scrollable: false,
          actions: [
            ShadButton.outline(
              enabled: selectableCount > 0,
              onPressed: () => _vm.setAllSelectableSelected(!allSelected),
              child: Text(allSelected ? '取消全选' : '全选'),
            ),
            if (workflowStatus == WorkflowStatus.failed)
              ShadButton.outline(
                enabled: hasOutputDirectory,
                onPressed: () async {
                  try {
                    await _vm.retry();
                  } catch (_) {
                    // The workflow reports through errorMessage.
                  }
                },
                child: const Text('重试'),
              ),
            const Spacer(),
            ShadButton.outline(
              onPressed: () => Navigator.of(context).maybePop(),
              child: const Text('取消'),
            ),
            ShadButton(
              enabled: selectedCount > 0 && hasOutputDirectory,
              onPressed: () async {
                try {
                  await _vm.start();
                } catch (_) {
                  // The workflow exposes the failure through errorMessage.
                }
              },
              child: const Text('导出'),
            ),
          ],
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: FoxySpacing.md,
            children: [
              if (!hasOutputDirectory)
                FoxyDialog.hint(context, '请在「设置 → 游戏环境」中配置服务端目录。'),
              Flexible(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: FoxySpacing.sm,
                  children: [
                    FoxyDialog.filterBar(
                      fields: [
                        FoxyDialog.filterInput(
                          controller: _searchController,
                          placeholder: '表名',
                          onSubmitted: _doSearch,
                        ),
                      ],
                      onSearch: _doSearch,
                      onReset: _reset,
                    ),
                    Flexible(
                      child: DbcTableSelectList(
                        items: items,
                        totalCount: allItems.length,
                        emptyText: _query.value.isEmpty ? '没有可导出的表' : '没有匹配的表',
                        onToggle: (item) =>
                            _vm.setItemSelected(item.tableName, !item.selected),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    // signals_flutter 7's SignalBuilder marks itself dirty synchronously from
    // its subscription callback, so a signal written during this widget's
    // first build throws "setState() called during build". Prepare after the
    // frame so the work runs outside the build phase.
    WidgetsBinding.instance.addPostFrameCallback((_) => _bootstrap());
  }

  Future<void> _bootstrap() async {
    try {
      await _vm.prepare();
    } catch (_) {
      // The workflow exposes the failure through errorMessage.
    }
    if (!mounted) return;
    _loaded.value = true;
    if (_vm.errorMessage.value == null) {
      DbcTableSelectList.reportCountErrors(_vm.items.value);
    }
  }

  void _doSearch() {
    _query.value = _searchController.text.trim().toLowerCase();
  }

  List<DbcExportItem> _filterItems(List<DbcExportItem> items) {
    final query = _query.value;
    if (query.isEmpty) return items;
    return items
        .where(
          (item) =>
              item.dbcFileName.toLowerCase().contains(query) ||
              item.tableName.toLowerCase().contains(query),
        )
        .toList();
  }

  void _reset() {
    _searchController.clear();
    _query.value = '';
  }
}
