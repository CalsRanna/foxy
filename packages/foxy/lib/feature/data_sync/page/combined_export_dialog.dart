import 'package:flutter/material.dart';
import 'package:foxy/feature/data_sync/model/dbc_sync_progress.dart';
import 'package:foxy/feature/data_sync/page/dbc_table_select_list.dart';
import 'package:foxy/feature/data_sync/view_model/combined_export_workflow_view_model.dart';
import 'package:foxy/feature/data_sync/view_model/mpq_export_workflow_view_model.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
import 'package:path/path.dart' as p;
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
  late final _selection = computed(() => _vm.selectionFor(_query.value));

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
        final loadingTables = !_loaded.value && _vm.loadingTables.value;
        final exporting =
            !loadingTables &&
            (workflowStatus == WorkflowStatus.preparing ||
                workflowStatus == WorkflowStatus.running ||
                workflowStatus == WorkflowStatus.cancelling);
        final success = workflowStatus == WorkflowStatus.succeeded;

        if (loadingTables || (!_loaded.value && !exporting)) {
          return FoxyDialog(
            title: '一键导出 DBC + MPQ',
            dismissible: false,
            child: FoxyDialog.loadingPanel(context, label: '正在读取表统计'),
          );
        }

        if (success) {
          final name = p.basename(_vm.fileName.value);
          final result = _vm.result.value;
          final warnings = result?.warnings ?? const <DbcSyncWarning>[];
          return FoxyDialog(
            title: '导出完成',
            actions: [
              FoxyButton(
                onPressed: () => Navigator.of(context).maybePop(),
                child: const Text('确定'),
              ),
            ],
            child: SelectionArea(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: FoxyTheme.spacingLg,
                children: [
                  if ((result?.completed ?? 0) == 0)
                    FoxyDialog.body('所选表均为空，未生成 MPQ 补丁。')
                  else
                    FoxyDialog.body(
                      '已导出 ${result!.completed} 个 DBC 文件'
                      '${result.skipped > 0 ? '，跳过 ${result.skipped} 个空表' : ''}'
                      '，并生成 MPQ 补丁 $name。',
                    ),
                  if (warnings.isNotEmpty)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: FoxyTheme.spacingSm,
                      children: [
                        Icon(
                          HugeIcons.strokeRoundedAlert02,
                          size: FoxyTheme.iconSizeMd,
                          color: FoxyTheme.colorsOf(context).warningAccent,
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

        if (workflowStatus == WorkflowStatus.cancelled) {
          final copied = _vm.result.value?.completed ?? 0;
          return FoxyDialog(
            title: '导出已取消',
            actions: [
              FoxyButton.outline(
                onPressed: _vm.reset,
                child: const Text('重新选择'),
              ),
              FoxyButton(
                onPressed: () => Navigator.of(context).maybePop(),
                child: const Text('确定'),
              ),
            ],
            child: SelectionArea(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: FoxyTheme.spacingSm,
                children: [
                  FoxyDialog.body('一键导出已取消。'),
                  if (copied > 0) FoxyDialog.body('已拷贝 $copied 个 DBC 文件。'),
                ],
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
              FoxyButton.outline(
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

        final selection = _selection.value;
        final hasOutputDirectories =
            _vm.dbcOutputDirectory.value != null &&
            _vm.mpqOutputDirectory.value != null;
        final fileNameBlank = _fileName.value.trim().isEmpty;
        final fileNameReady = _vm.fileName.value.trim().isNotEmpty;

        return FoxyDialog(
          title: '一键导出 DBC + MPQ',
          scrollable: false,
          actions: [
            FoxyButton.outline(
              enabled: selection.canToggle,
              onPressed: () => _vm.setAllSelectableSelected(
                !selection.allVisibleSelected,
                query: _query.value,
              ),
              child: Text(selection.toggleLabel),
            ),
            Expanded(
              child: Text(
                selection.summary,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: FoxyTheme.colorsOf(context).mutedForeground,
                  fontSize: FoxyTheme.fontSizeSmall,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ),
            FoxyButton.outline(
              onPressed: () => Navigator.of(context).maybePop(),
              child: const Text('取消'),
            ),
            FoxyButton(
              enabled:
                  selection.selectedCount > 0 &&
                  hasOutputDirectories &&
                  fileNameReady,
              disabledTooltip: !hasOutputDirectories
                  ? '请先在「设置 → 游戏环境」中配置服务端和客户端目录'
                  : !fileNameReady
                  ? '请输入有效的 MPQ 文件名'
                  : selection.selectedCount == 0
                  ? '请至少选择一张要导出的表'
                  : null,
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
            spacing: FoxyTheme.spacingLg,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: FoxyTheme.spacingXs,
                children: [
                  FoxyFormItem(
                    label: 'MPQ 文件名',
                    child: FoxyStringInput(
                      controller: _fileNameController,
                      placeholder:
                          MpqExportWorkflowViewModel.defaultPatchFileName,
                      onChanged: (value) {
                        _fileName.value = value.trim();
                        _vm.setFileName(value);
                      },
                    ),
                  ),
                  if (fileNameBlank)
                    FoxyDialog.hint(
                      context,
                      '留空将使用默认文件名 ${MpqExportWorkflowViewModel.defaultPatchFileName}',
                    ),
                ],
              ),
              Flexible(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: FoxyTheme.spacingSm,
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
                        items: selection.visible,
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

  void _reset() {
    _searchController.clear();
    _query.value = '';
  }
}
