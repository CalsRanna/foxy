import 'package:flutter/material.dart';
import 'package:foxy/feature/data_sync/view_model/dbc_import_workflow_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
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
            title: '正在导入 DBC',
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
            title: '导入已取消',
            actions: [
              ShadButton(
                onPressed: () => Navigator.of(context).maybePop(),
                child: const Text('确定'),
              ),
            ],
            child: SelectionArea(child: FoxyDialog.body('DBC 导入已取消。')),
          );
        }

        if (workflowStatus == WorkflowStatus.failed) {
          return DialogUtil.errorDialog(
            context,
            _vm.errorMessage.value ?? 'DBC 导入失败。',
          );
        }

        if (success) {
          return FoxyDialog(
            size: DialogSize.medium,
            title: '导入完成',
            actions: [
              ShadButton(
                onPressed: () => Navigator.of(context).maybePop(),
                child: const Text('确定'),
              ),
            ],
            child: SelectionArea(
              child: FoxyDialog.body(
                '导入完成：写入 ${_vm.result.value?.completed ?? 0} 个文件'
                '${(_vm.result.value?.skipped ?? 0) > 0 ? '，跳过 ${_vm.result.value!.skipped} 个' : ''}。',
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
            title: '正在导入 DBC',
            dismissible: false,
            actions: [
              ShadButton.outline(
                enabled: workflowStatus != WorkflowStatus.cancelling,
                onPressed: _vm.cancel,
                child: Text(
                  workflowStatus == WorkflowStatus.cancelling ? '正在取消' : '取消导入',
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
        return FoxyDialog(
          size: DialogSize.medium,
          title: '未配置服务端 DBC 目录',
          actions: [
            ShadButton(
              onPressed: () => Navigator.of(context).maybePop(),
              child: const Text('确定'),
            ),
          ],
          child: SelectionArea(
            child: FoxyDialog.body('请在「设置 → 游戏环境」中选择包含 DBC 文件的服务端目录。'),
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
