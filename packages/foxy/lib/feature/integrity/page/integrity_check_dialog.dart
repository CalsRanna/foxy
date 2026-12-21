import 'package:flutter/material.dart';
import 'package:foxy/feature/integrity/model/integrity_models.dart';
import 'package:foxy/feature/integrity/view_model/integrity_check_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals/signals_flutter.dart';

class IntegrityCheckDialog extends StatefulWidget {
  final IntegrityCheckViewModel vm;

  const IntegrityCheckDialog({super.key, required this.vm});

  @override
  State<IntegrityCheckDialog> createState() => _IntegrityCheckDialogState();
}

class _IntegrityCheckDialogState extends State<IntegrityCheckDialog> {
  /// Use signals so SignalBuilder subscribes directly without triggering a
  /// parent setState rebuild of SignalBuilder.
  final _phase = signal(_ScanDialogPhase.running);
  final _result = signal<IntegrityReport?>(null);

  IntegrityCheckViewModel get _vm => widget.vm;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        final phase = _phase.value;

        if (phase == _ScanDialogPhase.cancelled) {
          return FoxyDialog(
            size: DialogSize.medium,
            title: '体检已取消',
            actions: [
              ShadButton(
                onPressed: () => Navigator.of(context).maybePop(),
                child: const Text('确定'),
              ),
            ],
            child: SelectionArea(child: FoxyDialog.body('数据体检已取消。')),
          );
        }

        if (phase == _ScanDialogPhase.failed) {
          return DialogUtil.errorDialog(
            context,
            _vm.errorMessage.value ?? '数据体检失败。',
          );
        }

        if (phase == _ScanDialogPhase.succeeded) {
          final report = _result.value;
          final summary = report == null ? '数据体检已完成。' : _formatSummary(report);
          return FoxyDialog(
            size: DialogSize.medium,
            title: '体检完成',
            actions: [
              ShadButton(
                onPressed: () => Navigator.of(context).maybePop(),
                child: const Text('确定'),
              ),
            ],
            child: SelectionArea(child: FoxyDialog.body(summary)),
          );
        }

        final progress = _vm.progress.value;
        final cancelling = _vm.cancelling.value;
        final ratio = progress?.ratio ?? 0.0;
        final label = cancelling
            ? '正在取消扫描…'
            : progress == null
            ? '正在准备扫描…'
            : progress.skipped
            ? '跳过 ${progress.currentRuleLabel}（DBC 未导入）'
            : '正在扫描 ${progress.currentRuleLabel}…';
        final detail = progress == null
            ? '已完成 0 / ${_vm.totalRuleCount} 条规则 · 已发现 0 个问题'
            : '已完成 ${progress.completedRules} / ${progress.totalRules} 条规则 · '
                  '扫描 ${progress.tablesScanned} 张表 · 已发现 ${progress.issuesFound} 个问题'
                  '（${progress.errorCount} 错误 ${progress.warningCount} 警告）';

        // Block Esc/back while a scan is in flight: closing mid-run would leave
        // the scan running in the background with no visible state. Cancel (the
        // only exit shown here) is in-dialog.
        return FoxyDialog(
          size: DialogSize.medium,
          title: '正在体检',
          dismissible: false,
          actions: [
            ShadButton.outline(
              enabled: !cancelling,
              onPressed: _vm.cancelScan,
              child: Text(cancelling ? '正在取消' : '取消体检'),
            ),
          ],
          child: FoxyDialog.progressPanel(
            context,
            ratio: ratio,
            label: label,
            detail: detail,
          ),
        );
      },
    );
  }

  @override
  void initState() {
    super.initState();
    // Start after the first frame so signal writes do not land during the
    // build phase.
    WidgetsBinding.instance.addPostFrameCallback((_) => _runScan());
  }

  Future<void> _runScan() async {
    if (!mounted) return;
    final result = await _vm.startScan();
    if (!mounted) return;
    if (result != null) {
      _result.value = result;
      _phase.value = _ScanDialogPhase.succeeded;
      return;
    }
    _phase.value = _vm.errorMessage.value != null
        ? _ScanDialogPhase.failed
        : _ScanDialogPhase.cancelled;
  }

  static String _formatSummary(IntegrityReport report) {
    final skipped = report.skippedDbcTables.length;
    final skippedText = skipped > 0 ? '，跳过 $skipped 张未导入的 DBC 表' : '';
    if (!report.hasIssues) {
      return '已检查 ${report.scannedTableCount} 张表并运行 ${report.scannedRuleCount} 条规则$skippedText，未发现数据问题。';
    }
    return '已检查 ${report.scannedTableCount} 张表并运行 ${report.scannedRuleCount} 条规则$skippedText，'
        '发现 ${report.errorCount} 个错误、${report.warningCount} 个警告。';
  }
}

enum _ScanDialogPhase { running, succeeded, cancelled, failed }
