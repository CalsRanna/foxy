import 'package:flutter/material.dart';
import 'package:foxy/feature/data_sync/model/dbc_sync_progress.dart';
import 'package:foxy/feature/data_sync/page/dbc_table_select_list.dart';
import 'package:foxy/feature/data_sync/view_model/mpq_export_workflow_view_model.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
import 'package:path/path.dart' as p;
import 'package:signals/signals_flutter.dart';

class MpqExportDialog extends StatefulWidget {
  final MpqExportWorkflowViewModel vm;
  const MpqExportDialog({super.key, required this.vm});

  @override
  State<MpqExportDialog> createState() => _MpqExportDialogState();
}

class _MpqExportDialogState extends State<MpqExportDialog>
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
  ReadonlySignal<FoxyMessage?> get dialogError => _vm.errorMessage;
  @override
  FoxyMessage? get dialogFailure => _vm.failure;

  MpqExportWorkflowViewModel get _vm => widget.vm;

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
            title: context.t.sync.mpqExportDialog.exportMpqPatch,
            dismissible: false,
            child: FoxyDialog.loadingPanel(
              context,
              label: context.t.sync.mpqExportDialog.readingTableStatistics,
            ),
          );
        }

        if (success) {
          final name = p.basename(_vm.fileName.value);
          final result = _vm.result.value;
          final warnings = result?.warnings ?? const <DbcSyncWarning>[];
          return FoxyDialog(
            title: context.t.sync.mpqExportDialog.exportComplete,
            actions: [
              FoxyButton(
                onPressed: () => Navigator.of(context).maybePop(),
                child: Text(context.t.common.confirm),
              ),
            ],
            child: SelectionArea(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: FoxyTheme.spacingLg,
                children: [
                  if ((result?.completed ?? 0) == 0)
                    FoxyDialog.body(
                      context.t.sync.mpqExportDialog.emptySelection,
                    )
                  else
                    FoxyDialog.body(
                      context.t.sync.mpqExportDialog.patchCreated(
                        name: name,
                        completed: '${result!.completed}',
                        skipped: result.skipped > 0
                            ? context.t.sync.skipped.emptyTables(result.skipped)
                            : '',
                      ),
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
                            warnings
                                .map(
                                  (w) => w.warningText == null
                                      ? w.message
                                      : context.t.resolve(w.warningText!),
                                )
                                .join('\n\n'),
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
          return FoxyDialog(
            title: context.t.sync.mpqExportDialog.exportCancelled,
            actions: [
              FoxyButton.outline(
                onPressed: _vm.reset,
                child: Text(context.t.sync.mpqExportDialog.reselect),
              ),
              FoxyButton(
                onPressed: () => Navigator.of(context).maybePop(),
                child: Text(context.t.common.confirm),
              ),
            ],
            child: SelectionArea(
              child: FoxyDialog.body(
                context.t.sync.mpqExportDialog.patchCancelled,
              ),
            ),
          );
        }

        if (exporting) {
          // Block Esc/back while a task is in flight: closing mid-run would
          // leave the export running in the background with no visible
          // state. Cancel (the only exit shown here) is in-dialog.
          return FoxyDialog(
            title: context.t.sync.mpqExportDialog.exportingMpqPatches,
            dismissible: false,
            actions: [
              FoxyButton.outline(
                enabled: workflowStatus != WorkflowStatus.cancelling,
                onPressed: _vm.cancel,
                child: Text(
                  workflowStatus == WorkflowStatus.cancelling
                      ? context.t.common.canceling
                      : context.t.common.cancelExport,
                ),
              ),
            ],
            child: FoxyDialog.progressPanel(
              context,
              ratio: _vm.progress.value,
              label: _vm.progressTitle(context.t),
              detail: _vm.progressText(context.t),
            ),
          );
        }

        final selection = _vm.selectionFor(_query.value, texts: context.t);
        final hasOutputDirectory = _vm.outputDirectory.value != null;
        final fileNameBlank = _fileName.value.trim().isEmpty;
        final fileNameReady = _vm.fileName.value.trim().isNotEmpty;

        return FoxyDialog(
          title: context.t.sync.mpqExportDialog.exportMpqPatch,
          scrollable: false,
          actions: [
            FoxyButton.outline(
              enabled: selection.canToggle,
              onPressed: () => _vm.setAllSelectableSelected(
                !selection.allVisibleSelected,
                query: _query.value,
              ),
              child: Text(context.t.resolve(selection.toggleLabel)),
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
              child: Text(context.t.common.cancel),
            ),
            FoxyButton(
              enabled:
                  selection.selectedCount > 0 &&
                  hasOutputDirectory &&
                  fileNameReady,
              disabledTooltip: !hasOutputDirectory
                  ? context.t.sync.mpqExportDialog.configureClient
                  : !fileNameReady
                  ? context.t.sync.mpqExportDialog.invalidFilename
                  : selection.selectedCount == 0
                  ? context.t.sync.mpqExportDialog.selectTables
                  : null,
              onPressed: () async {
                _vm.setFileName(_fileName.value);
                try {
                  await _vm.start();
                } catch (_) {
                  // The workflow exposes the failure through errorMessage.
                }
              },
              child: Text(context.t.sync.mpqExportDialog.export),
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
                    label: context.t.sync.mpqExportDialog.fields.mpqFilename,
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
                      context.t.sync.mpqExportDialog.defaultFilename(
                        MpqExportWorkflowViewModel.defaultPatchFileName,
                      ),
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
                          placeholder: context.t.sync.mpqExportDialog.table,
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
                        emptyText: _query.value.isEmpty
                            ? FoxyTexts
                                  .msg
                                  .sync
                                  .mpqExportDialog
                                  .noTablesToExport
                            : FoxyTexts
                                  .msg
                                  .sync
                                  .mpqExportDialog
                                  .noMatchingTables,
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
