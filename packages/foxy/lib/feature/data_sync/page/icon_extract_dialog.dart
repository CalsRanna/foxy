import 'package:flutter/material.dart';
import 'package:foxy/feature/data_sync/view_model/icon_extract_workflow_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals/signals_flutter.dart';

class IconExtractDialog extends StatefulWidget {
  final IconExtractWorkflowViewModel vm;
  const IconExtractDialog({super.key, required this.vm});

  @override
  State<IconExtractDialog> createState() => _IconExtractDialogState();
}

class _IconExtractDialogState extends State<IconExtractDialog> {
  /// The ready flag uses a signal: SignalBuilder subscribes directly, avoiding a
  /// parent setState rebuilding the SignalBuilder and triggering signals_flutter's
  /// didUpdateWidget→recompute chain that would break the subscription.
  final _ready = signal(false);

  IconExtractWorkflowViewModel get _vm => widget.vm;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        if (!_ready.value) {
          return FoxyDialog(
            size: DialogSize.medium,
            title: '正在提取图标',
            dismissible: false,
            child: FoxyDialog.loadingPanel(context),
          );
        }

        final workflowStatus = _vm.status.value;
        final extracting =
            workflowStatus == WorkflowStatus.preparing ||
            workflowStatus == WorkflowStatus.running ||
            workflowStatus == WorkflowStatus.cancelling;
        final success = workflowStatus == WorkflowStatus.succeeded;

        if (workflowStatus == WorkflowStatus.cancelled) {
          return FoxyDialog(
            size: DialogSize.medium,
            title: '提取已取消',
            actions: [
              ShadButton(
                onPressed: () => Navigator.of(context).maybePop(),
                child: const Text('确定'),
              ),
            ],
            child: SelectionArea(child: FoxyDialog.body('游戏图标提取已取消。')),
          );
        }

        if (workflowStatus == WorkflowStatus.failed) {
          return DialogUtil.errorDialog(
            context,
            _vm.errorMessage.value ?? '图标提取失败。',
          );
        }

        if (success) {
          final result = _vm.result.value;
          return FoxyDialog(
            size: DialogSize.medium,
            title: '提取完成',
            actions: [
              ShadButton(
                onPressed: () => Navigator.of(context).maybePop(),
                child: const Text('确定'),
              ),
            ],
            child: SelectionArea(
              child: FoxyDialog.body(
                '提取完成：成功 ${result?.extracted ?? 0} 个'
                '${(result?.skipped ?? 0) > 0 ? '，跳过已存在 ${result!.skipped} 个' : ''}。'
                '图标已缓存到应用数据目录，直接显示在列表页。',
              ),
            ),
          );
        }
        if (extracting) {
          // Block Esc/back while a task is in flight: closing mid-run would
          // leave the extraction running in the background with no visible
          // state. Cancel (the only exit shown here) is in-dialog.
          return FoxyDialog(
            size: DialogSize.medium,
            title: '正在提取图标',
            dismissible: false,
            actions: [
              ShadButton.outline(
                enabled: workflowStatus != WorkflowStatus.cancelling,
                onPressed: _vm.cancel,
                child: Text(
                  workflowStatus == WorkflowStatus.cancelling ? '正在取消' : '取消提取',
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
          title: '未配置客户端目录',
          actions: [
            ShadButton(
              onPressed: () => Navigator.of(context).maybePop(),
              child: const Text('确定'),
            ),
          ],
          child: SelectionArea(
            child: FoxyDialog.body('请先在「设置 → 游戏环境」中配置客户端目录。'),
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
