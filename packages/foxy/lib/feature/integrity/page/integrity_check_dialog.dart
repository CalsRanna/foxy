import 'package:flutter/material.dart';
import 'package:foxy/feature/integrity/model/integrity_models.dart';
import 'package:foxy/feature/integrity/view_model/integrity_check_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_ui/foxy_ui.dart';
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
            title: context
                .t
                .integrity
                .integrityCheckDialog
                .medicalCheckUpsAreCancelled,
            actions: [
              FoxyButton(
                onPressed: () => Navigator.of(context).maybePop(),
                child: Text(context.t.common.confirm),
              ),
            ],
            child: SelectionArea(
              child: FoxyDialog.body(
                context
                    .t
                    .integrity
                    .integrityCheckDialog
                    .theDataCheckHasBeenCancelled,
              ),
            ),
          );
        }

        if (phase == _ScanDialogPhase.failed) {
          return DialogUtil.errorDialog(
            context,
            _vm.errorMessage.value != null
                ? context.t.resolve(_vm.errorMessage.value!)
                : context
                      .t
                      .integrity
                      .integrityCheckDialog
                      .dataMedicalExaminationFailed,
          );
        }

        if (phase == _ScanDialogPhase.succeeded) {
          final report = _result.value;
          final summary = report == null
              ? context
                    .t
                    .integrity
                    .integrityCheckDialog
                    .dataExaminationCompleted
              : _formatSummary(report);
          return FoxyDialog(
            size: DialogSize.medium,
            title: context.t.integrity.integrityCheckDialog.scanComplete,
            actions: [
              FoxyButton(
                onPressed: () => Navigator.of(context).maybePop(),
                child: Text(context.t.common.confirm),
              ),
            ],
            child: SelectionArea(child: FoxyDialog.body(summary)),
          );
        }

        final progress = _vm.progress.value;
        final cancelling = _vm.cancelling.value;
        final ratio = progress?.ratio ?? 0.0;
        final label = cancelling
            ? context.t.integrity.integrityCheckDialog.unscanning
            : progress == null
            ? context.t.integrity.integrityCheckDialog.preparingScan
            : progress.skipped
            ? context.t.integrity.integrityCheckDialog.skipDbcNotImported(
                context.t.metadata(progress.currentRuleLabel),
              )
            : context.t.integrity.integrityCheckDialog.scanning(
                context.t.metadata(progress.currentRuleLabel),
              );
        final detail = progress == null
            ? context.t.integrity.integrityCheckDialog
                  .completed0Rule0ProblemsDetected('${_vm.totalRuleCount}')
            : context.t.integrity.integrityCheckDialog
                  .completedValueAWatchFoundIt(
                    completedRules: '${progress.completedRules}',
                    totalRules: '${progress.totalRules}',
                    tablesScanned: '${progress.tablesScanned}',
                    issuesFound: '${progress.issuesFound}',
                    errorCount: '${progress.errorCount}',
                    warningCount: '${progress.warningCount}',
                  );

        // Block Esc/back while a scan is in flight: closing mid-run would leave
        // the scan running in the background with no visible state. Cancel (the
        // only exit shown here) is in-dialog.
        return FoxyDialog(
          size: DialogSize.medium,
          title: context.t.integrity.integrityCheckDialog.scanning2,
          dismissible: false,
          actions: [
            FoxyButton.outline(
              enabled: !cancelling,
              onPressed: _vm.cancelScan,
              child: Text(
                cancelling
                    ? context.t.common.canceling
                    : context.t.integrity.integrityCheckDialog.cancelScan,
              ),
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

  String _formatSummary(IntegrityReport report) {
    final skipped = report.skippedDbcTables.length;
    final skippedText = skipped > 0
        ? context.t.integrity.integrityCheckDialog.formatSummary('$skipped')
        : '';
    if (!report.hasIssues) {
      return context.t.integrity.integrityCheckDialog.formatSummary2(
        scannedTableCount: '${report.scannedTableCount}',
        scannedRuleCount: '${report.scannedRuleCount}',
        skippedText: skippedText,
      );
    }
    return context.t.integrity.integrityCheckDialog.formatSummary3(
      scannedTableCount: '${report.scannedTableCount}',
      scannedRuleCount: '${report.scannedRuleCount}',
      skippedText: skippedText,
      errorCount: '${report.errorCount}',
      warningCount: '${report.warningCount}',
    );
  }

  Future<void> _runScan() async {
    if (!mounted) return;
    final result = await _vm.startScan(texts: context.t);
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
}

enum _ScanDialogPhase { running, succeeded, cancelled, failed }
