import 'package:flutter/material.dart';
import 'package:foxy/page/setting/dbc_table_select_list.dart';
import 'package:foxy/view_model/form/field_controller.dart';
import 'package:foxy/view_model/workflow/combined_export_workflow_view_model.dart';
import 'package:foxy/view_model/workflow/dbc_export_item.dart';
import 'package:foxy/view_model/workflow/mpq_export_workflow_view_model.dart';
import 'package:foxy/view_model/workflow/workflow_status.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/dialog/foxy_dialog.dart';
import 'package:foxy/widget/form/foxy_string_input.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:path/path.dart' as p;
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals/signals_flutter.dart';

class CombinedExportDialog extends StatefulWidget {
  final CombinedExportWorkflowViewModel vm;
  const CombinedExportDialog({super.key, required this.vm});

  @override
  State<CombinedExportDialog> createState() => _CombinedExportDialogState();
}

class _CombinedExportDialogState extends State<CombinedExportDialog>
    with DialogErrorState {
  final _fileNameController = StringFieldController();
  final _searchController = TextEditingController();

  /// The following states use signals: SignalBuilder subscribes directly, avoiding
  /// a parent setState rebuilding the SignalBuilder and triggering signals_flutter's
  /// didUpdateWidget→recompute chain that would break the subscription.
  final _fileName = signal('');
  final _loaded = signal(false);
  final _query = signal('');

  @override
  ReadonlySignal<String?> get dialogError => _vm.errorMessage;

  CombinedExportWorkflowViewModel get _vm => widget.vm;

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
            title: '一键导出 DBC + MPQ',
            child: FoxyDialog.loadingPanel(context, label: '正在读取表统计…'),
          );
        }

        if (success) {
          final name = p.basename(_vm.fileName.value);
          final result = _vm.result.value;
          return FoxyDialog(
            title: '导出完成',
            actions: [
              ShadButton(
                onPressed: () => Navigator.of(context).maybePop(),
                child: const Text('确定'),
              ),
            ],
            child: SelectionArea(
              child: FoxyDialog.body(
                '已导出 ${result?.completed ?? 0} 个 DBC 文件'
                '${(result?.skipped ?? 0) > 0 ? '，跳过 ${result!.skipped} 个空表' : ''}'
                '，并生成 MPQ 补丁 $name。',
              ),
            ),
          );
        }

        if (exporting) {
          // Block Esc/back while a task is in flight: closing mid-run would
          // leave the export running in the background with no visible
          // state. Cancel (the only exit shown here) is in-dialog.
          return FoxyDialog(
            title: '正在一键导出 DBC + MPQ',
            dismissible: false,
            actions: [
              ShadButton.outline(
                enabled: workflowStatus != WorkflowStatus.cancelling,
                onPressed: _vm.cancel,
                child: Text(
                  workflowStatus == WorkflowStatus.cancelling
                      ? '正在取消…'
                      : '取消导出',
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
        final hasOutputDirectories =
            _vm.dbcOutputDirectory.value != null &&
            _vm.mpqOutputDirectory.value != null;
        final fileNameReady = _fileName.value.trim().isNotEmpty;

        return FoxyDialog(
          title: '一键导出 DBC + MPQ',
          description:
              '同时导出 DBC 文件并打包 MPQ 补丁，全程只读取一次数据库。已选 $selectedCount / $selectableCount。',
          scrollable: false,
          actions: [
            ShadButton.outline(
              enabled: selectableCount > 0,
              onPressed: () => _vm.setAllSelectableSelected(!allSelected),
              child: Text(allSelected ? '取消全选' : '全选'),
            ),
            if (workflowStatus == WorkflowStatus.failed)
              ShadButton.outline(
                enabled: hasOutputDirectories,
                onPressed: () async {
                  _vm.setFileName(_fileName.value);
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
              enabled:
                  selectedCount > 0 && hasOutputDirectories && fileNameReady,
              onPressed: () async {
                _vm.setFileName(_fileName.value);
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
            spacing: 16,
            children: [
              if (!hasOutputDirectories)
                FoxyDialog.hint(context, '请在「设置 → 游戏环境」中配置服务端和客户端目录。'),
              FoxyFormItem(
                label: 'MPQ 文件名',
                child: FoxyStringInput(
                  controller: _fileNameController,
                  placeholder: MpqExportWorkflowViewModel.defaultPatchFileName,
                  onChanged: (value) {
                    final trimmed = value.trim();
                    _fileName.value = trimmed.isEmpty ? '' : trimmed;
                    _vm.setFileName(value);
                  },
                ),
              ),
              Flexible(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: 8,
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
    _fileNameController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    // Prepare outside the build phase; see DbcExportDialog.initState.
    WidgetsBinding.instance.addPostFrameCallback((_) => _bootstrap());
  }

  Future<void> _bootstrap() async {
    try {
      await _vm.prepare();
    } catch (_) {
      // The workflow exposes the failure through errorMessage.
    }
    if (!mounted) return;
    _fileNameController.init(_vm.fileName.value);
    _fileName.value = _vm.fileName.value;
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
