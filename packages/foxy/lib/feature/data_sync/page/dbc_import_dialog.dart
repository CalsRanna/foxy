import 'package:flutter/material.dart';
import 'package:foxy/feature/data_sync/view_model/dbc_import_workflow_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:signals/signals_flutter.dart';

class DbcImportDialog extends StatefulWidget {
  final DbcImportWorkflowViewModel vm;
  const DbcImportDialog({super.key, required this.vm});

  @override
  State<DbcImportDialog> createState() => _DbcImportDialogState();
}

class _DbcImportDialogState extends State<DbcImportDialog> {
  /// The ready flag uses a signal: SignalBuilder subscribes directly, avoiding a
  /// parent setState rebuilding the SignalBuilder and triggering signals_flutter's
  /// didUpdateWidget→recompute chain that would break the subscription.
  final _ready = signal(false);

  DbcImportWorkflowViewModel get _vm => widget.vm;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        if (!_ready.value) {
          return FoxyDialog(
            size: DialogSize.medium,
            title: context.t.sync.dbcImportDialog.importingDbc,
            dismissible: false,
            child: FoxyDialog.loadingPanel(context),
          );
        }

        final workflowStatus = _vm.status.value;
        final importing =
            workflowStatus == WorkflowStatus.preparing ||
            workflowStatus == WorkflowStatus.running ||
            workflowStatus == WorkflowStatus.cancelling;
        final success = workflowStatus == WorkflowStatus.succeeded;

        if (workflowStatus == WorkflowStatus.cancelled) {
          return FoxyDialog(
            size: DialogSize.medium,
            title: context.t.sync.dbcImportDialog.importCancelled,
            actions: [
              FoxyButton(
                onPressed: () => Navigator.of(context).maybePop(),
                child: Text(context.t.common.confirm),
              ),
            ],
            child: SelectionArea(
              child: FoxyDialog.body(
                context.t.sync.dbcImportDialog.dbcImportCancelled,
              ),
            ),
          );
        }

        if (workflowStatus == WorkflowStatus.failed) {
          final message = _vm.failure ?? _vm.errorMessage.value;
          return DialogUtil.errorDialog(
            context,
            message == null
                ? context.t.sync.dbcImportDialog.importFailed
                : context.t.resolve(message),
          );
        }

        if (success) {
          return FoxyDialog(
            size: DialogSize.medium,
            title: context.t.sync.dbcImportDialog.importComplete,
            actions: [
              FoxyButton(
                onPressed: () => Navigator.of(context).maybePop(),
                child: Text(context.t.common.confirm),
              ),
            ],
            child: SelectionArea(
              child: FoxyDialog.body(
                context.t.sync.dbcImportDialog.importCompletedWriteFiles(
                  completed: '${_vm.result.value?.completed ?? 0}',
                  skipped: (_vm.result.value?.skipped ?? 0) > 0
                      ? context.t.sync.skipped.files(_vm.result.value!.skipped)
                      : '',
                ),
              ),
            ),
          );
        }
        if (importing) {
          // Block Esc/back while a task is in flight: closing mid-run would
          // leave the import running in the background with no visible
          // state. Cancel (the only exit shown here) is in-dialog.
          return FoxyDialog(
            size: DialogSize.medium,
            title: context.t.sync.dbcImportDialog.importingDbc,
            dismissible: false,
            actions: [
              FoxyButton.outline(
                enabled: workflowStatus != WorkflowStatus.cancelling,
                onPressed: _vm.cancel,
                child: Text(
                  workflowStatus == WorkflowStatus.cancelling
                      ? context.t.common.canceling
                      : context.t.common.cancelImport,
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
        return FoxyDialog(
          size: DialogSize.medium,
          title: context.t.sync.dbcImportDialog.noServerDbcDirectoryConfigured,
          actions: [
            FoxyButton(
              onPressed: () => Navigator.of(context).maybePop(),
              child: Text(context.t.common.confirm),
            ),
          ],
          child: SelectionArea(
            child: FoxyDialog.body(
              context.t.sync.dbcImportDialog.chooseServerDirectory,
            ),
          ),
        );
      },
    );
  }

  @override
  void initState() {
    super.initState();
    // Prepare after the first frame so signal writes do not land during
    // the build phase.
    WidgetsBinding.instance.addPostFrameCallback((_) => _prepareAndStart());
  }

  Future<void> _prepareAndStart() async {
    if (!mounted) return;
    _ready.value = false;
    try {
      await _vm.prepare();
      if (!mounted) return;
      _ready.value = true;
      if (_vm.path.value != null) await _vm.start();
    } catch (_) {
      // The workflow exposes the failure through errorMessage.
      if (mounted) _ready.value = true;
    }
  }
}
