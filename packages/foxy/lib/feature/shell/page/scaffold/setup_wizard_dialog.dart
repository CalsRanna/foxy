import 'package:flutter/material.dart';
import 'package:foxy/feature/data_sync/view_model/dbc_import_workflow_view_model.dart';
import 'package:foxy/feature/data_sync/view_model/icon_extract_workflow_view_model.dart';
import 'package:foxy/feature/shell/page/component/directory_setting_row.dart';
import 'package:foxy/feature/shell/view_model/setup_status_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
import 'package:signals/signals_flutter.dart';

/// First-setup wizard for optional game directories and their data tasks.
class SetupWizardDialog extends StatefulWidget {
  final SetupStatusViewModel setupVm;
  final DbcImportWorkflowViewModel importVm;
  final IconExtractWorkflowViewModel iconVm;

  const SetupWizardDialog({
    super.key,
    required this.setupVm,
    required this.importVm,
    required this.iconVm,
  });

  @override
  State<SetupWizardDialog> createState() => _SetupWizardDialogState();
}

enum _SetupTask { checkDbc, importDbc, extractIcons }

class _SetupWizardDialogState extends State<SetupWizardDialog> {
  final _step = signal(0);
  final _checked = signal(false);
  final _saving = signal(false);
  var _clientSkipped = false;

  final _step1FormKey = GlobalKey<DirectoryPathFormState>();

  final _step2FormKey = GlobalKey<DirectoryPathFormState>();

  String? get _dbcImportPath =>
      _setupVm.isServerDirConfigured && !_setupVm.serverSetupSkipped.value
      ? _setupVm.dbcPath.value
      : null;

  String? get _iconExtractPath =>
      _setupVm.isClientDirConfigured &&
          !_clientSkipped &&
          !_setupVm.iconsExtracted.value
      ? _setupVm.clientDir.value
      : null;

  IconExtractWorkflowViewModel get _iconVm => widget.iconVm;
  DbcImportWorkflowViewModel get _importVm => widget.importVm;
  SetupStatusViewModel get _setupVm => widget.setupVm;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (_) {
        if (!_checked.value) {
          return FoxyDialog(
            title: context.t.shell.setupWizardDialog.firstTimeSetup,
            dismissible: false,
            child: FoxyDialog.loadingPanel(context),
          );
        }
        return FoxyDialog(
          title: context.t.shell.setupWizardDialog.firstTimeSetup,
          dismissible: false,
          actions: _buildActions(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: FoxyTheme.spacingLg,
            children: [
              _buildStepIndicator(),
              switch (_step.value) {
                0 => _buildDirectoryStep(0),
                1 => _buildDirectoryStep(1),
                _ => _buildStep3(),
              },
            ],
          ),
        );
      },
    );
  }

  @override
  void initState() {
    super.initState();
    _check();
  }

  List<Widget> _buildActions() {
    final step = _step.value;
    final saving = _saving.value;
    if (step == 2) {
      return [
        FoxyButton.outline(
          enabled: !saving,
          onPressed: () => _step.value = 1,
          child: Text(context.t.shell.setupWizardDialog.back),
        ),
        const Spacer(),
        FoxyButton(
          enabled: !saving,
          onPressed: _enterApp,
          child: Text(context.t.shell.setupWizardDialog.openFoxy),
        ),
      ];
    }
    if (step == 0) {
      return [
        FoxyButton.outline(
          enabled: !saving,
          onPressed: () => _saveAndAdvance(0, skip: true),
          child: Text(context.t.shell.setupWizardDialog.skip),
        ),
        FoxyButton(
          enabled: !saving,
          onPressed: () => _saveAndAdvance(0),
          child: Text(
            saving
                ? context.t.common.saving
                : context.t.shell.setupWizardDialog.next,
          ),
        ),
      ];
    }
    return [
      FoxyButton.outline(
        enabled: !saving,
        onPressed: () => _step.value = 0,
        child: Text(context.t.shell.setupWizardDialog.back),
      ),
      const Spacer(),
      FoxyButton.outline(
        enabled: !saving,
        onPressed: () => _saveAndAdvance(1, skip: true),
        child: Text(context.t.shell.setupWizardDialog.skip),
      ),
      FoxyButton(
        enabled: !saving,
        onPressed: () => _saveAndAdvance(1),
        child: Text(
          saving
              ? context.t.common.saving
              : context.t.shell.setupWizardDialog.next,
        ),
      ),
    ];
  }

  Widget _buildDirectoryStep(int stepIndex) {
    final target = stepIndex == 0
        ? DirectoryConfigTarget.clientDir
        : DirectoryConfigTarget.serverDir;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: FoxyTheme.spacingSm,
      children: [
        FoxyDialog.sectionTitle(
          context,
          context.t.shell.setupWizardDialog.ruleStepSettings(
            stepIndex: '${stepIndex + 1}',
            title: context.t.metadata(target.title),
          ),
        ),
        DirectoryPathForm(
          key: stepIndex == 0 ? _step1FormKey : _step2FormKey,
          vm: _setupVm,
          target: target,
        ),
      ],
    );
  }

  Widget _buildProgressDialog(Signal<_SetupTask> task) {
    return SignalBuilder(
      builder: (context) {
        if (task.value == _SetupTask.checkDbc) {
          return FoxyDialog(
            size: DialogSize.medium,
            title: context.t.shell.setupWizardDialog.checkingDbcData,
            dismissible: false,
            child: FoxyDialog.loadingPanel(context),
          );
        }
        final importing = task.value == _SetupTask.importDbc;
        final status = importing
            ? _importVm.status.value
            : _iconVm.status.value;
        final cancelling = status == WorkflowStatus.cancelling;
        return FoxyDialog(
          size: DialogSize.medium,
          title: importing
              ? context.t.shell.setupWizardDialog.importingDbc
              : context.t.shell.setupWizardDialog.extractingIcons,
          dismissible: false,
          actions: [
            FoxyButton.outline(
              enabled: !cancelling,
              onPressed: importing ? _importVm.cancel : _iconVm.cancel,
              child: Text(
                cancelling
                    ? context.t.common.canceling
                    : importing
                    ? context.t.common.cancelImport
                    : context.t.common.cancelExtraction,
              ),
            ),
          ],
          child: FoxyDialog.progressPanel(
            context,
            ratio: importing
                ? _importVm.progress.value
                : _iconVm.progress.value,
            label: importing
                ? _importVm.progressTitle(context.t)
                : _iconVm.progressTitle(context.t),
            detail: importing
                ? _importVm.progressText(context.t)
                : _iconVm.progressText(context.t),
          ),
        );
      },
    );
  }

  Widget _buildStep3() {
    final importsDbc = _dbcImportPath != null;
    final extractsIcons = _iconExtractPath != null;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: FoxyTheme.spacingSm,
      children: [
        FoxyDialog.sectionTitle(
          context,
          context.t.shell.setupWizardDialog.step3CompleteSettings,
        ),
        if (importsDbc)
          FoxyDialog.hint(
            context,
            context.t.shell.setupWizardDialog.buildStep3Children,
          ),
        if (extractsIcons)
          FoxyDialog.hint(
            context,
            context.t.shell.setupWizardDialog.drawsTheGameIconFromThe,
          ),
        if (!importsDbc && !extractsIcons)
          FoxyDialog.hint(
            context,
            context.t.shell.setupWizardDialog.buildStep3Children2,
          ),
      ],
    );
  }

  Widget _buildStepIndicator() {
    final theme = FoxyTheme.of(context);
    final labels = [
      context.t.shell.setupWizardDialog.clientDirectory,
      context.t.shell.setupWizardDialog.serverDirectory,
      context.t.shell.setupWizardDialog.finishSetup,
    ];
    return Row(
      children: [
        for (var i = 0; i < labels.length; i++) ...[
          if (i > 0)
            Expanded(
              child: Container(
                height: 1,
                margin: const EdgeInsets.symmetric(
                  horizontal: FoxyTheme.spacingSm,
                ),
                color: theme.colors.border,
              ),
            ),
          _StepChip(
            index: i,
            label: labels[i],
            done: _isStepDone(i),
            active: _step.value == i,
          ),
        ],
      ],
    );
  }

  /// Loads the config, determines each step's completion, and locates the
  /// first incomplete step.
  Future<void> _check() async {
    try {
      await _setupVm.prepare();
    } catch (_) {
      // A config read failure counts as unconfigured; the wizard starts
      // from the beginning.
    }
    if (!mounted) return;
    _clientSkipped = _setupVm.clientSetupSkipped.value;
    if (!_setupVm.isClientDirConfigured && !_clientSkipped) {
      _step.value = 0;
    } else if (!_setupVm.isServerSetupComplete) {
      _step.value = 1;
    } else {
      _step.value = 2;
    }
    _checked.value = true;
  }

  Future<void> _enterApp() async {
    if (_saving.value) return;
    _saving.value = true;
    try {
      final dbcPath = _dbcImportPath;
      final clientDir = _iconExtractPath;
      if (dbcPath != null || clientDir != null) {
        await _prepareGameData(dbcPath, clientDir);
      }
      if (mounted) Navigator.of(context).pop();
    } finally {
      _saving.value = false;
    }
  }

  bool _isStepDone(int index) => switch (index) {
    0 => _setupVm.isClientDirConfigured || _setupVm.clientSetupSkipped.value,
    1 => _setupVm.isServerSetupComplete,
    _ => false,
  };

  Future<void> _prepareGameData(String? dbcPath, String? clientDir) async {
    final task = signal(
      dbcPath != null ? _SetupTask.checkDbc : _SetupTask.extractIcons,
    );
    final progressToken = Object();
    final navigator = Navigator.of(context, rootNavigator: true);
    BuildContext? progressContext;
    final progressDialog = DialogUtil.show<void>(
      context: context,
      barrierDismissible: false,
      routeSettings: RouteSettings(arguments: progressToken),
      builder: (dialogContext) {
        progressContext = dialogContext;
        return _buildProgressDialog(task);
      },
    );
    final errors = <FoxyMessage>[];
    try {
      if (dbcPath != null) {
        await _importVm.checkTables();
        if (mounted &&
            _importVm.errorMessage.value == null &&
            !_importVm.tablesReady) {
          task.value = _SetupTask.importDbc;
          _importVm.setPath(dbcPath);
          try {
            await _importVm.start();
          } catch (_) {
            // The workflow exposes the failure through errorMessage.
          }
        }
        if (_importVm.errorMessage.value case final message?) {
          errors.add(_importVm.failure ?? FoxyTexts.msg.errors.detail(message));
        }
      }
      if (mounted && clientDir != null) {
        task.value = _SetupTask.extractIcons;
        _iconVm.setPath(clientDir);
        try {
          await _iconVm.start();
        } catch (_) {
          // The workflow exposes the failure through errorMessage.
        }
        if (_iconVm.errorMessage.value case final message?) {
          errors.add(_iconVm.failure ?? FoxyTexts.msg.errors.detail(message));
        }
      }
    } finally {
      if (navigator.mounted) {
        final dialogContext = progressContext;
        final route = dialogContext != null && dialogContext.mounted
            ? ModalRoute.of(dialogContext)
            : null;
        if (route != null && route.isActive && !route.isCurrent) {
          navigator.removeRoute(route);
        } else {
          navigator.popUntil(
            (r) => !identical(r.settings.arguments, progressToken),
          );
        }
      }
      await progressDialog;
    }
    if (mounted && errors.isNotEmpty) {
      await DialogUtil.show<void>(
        context: context,
        barrierDismissible: false,
        builder: (context) => DialogUtil.errorDialog(
          context,
          context.t.shell.setupWizardDialog.prepareGameDataBuilder(
            errors.map(context.t.resolve).join('\n\n'),
          ),
        ),
      );
    }
  }

  Future<void> _saveAndAdvance(int stepIndex, {bool skip = false}) async {
    if (_saving.value) return;
    _saving.value = true;
    try {
      if (skip) {
        await _saveSkip(
          stepIndex == 0 ? _setupVm.skipClientSetup : _setupVm.skipServerSetup,
        );
      } else {
        final formKey = stepIndex == 0 ? _step1FormKey : _step2FormKey;
        if (await formKey.currentState?.save() != true) return;
      }
      if (!mounted) return;
      if (stepIndex == 0) _clientSkipped = skip;
      _step.value = stepIndex + 1;
    } finally {
      _saving.value = false;
    }
  }

  Future<void> _saveSkip(Future<void> Function() save) async {
    try {
      await save();
    } catch (_) {
      // The in-memory choice still applies if the config is read-only.
    }
  }
}

class _StepChip extends StatelessWidget {
  final int index;
  final String label;
  final bool done;
  final bool active;

  const _StepChip({
    required this.index,
    required this.label,
    required this.done,
    required this.active,
  });

  @override
  Widget build(BuildContext context) {
    final theme = FoxyTheme.of(context);
    final colors = theme.colors;
    final Color badgeColor;
    final Color badgeForeground;
    if (done) {
      badgeColor = colors.primary;
      badgeForeground = colors.primaryForeground;
    } else if (active) {
      badgeColor = colors.primary.withValues(alpha: FoxyTheme.alphaSubtle);
      badgeForeground = colors.primary;
    } else {
      badgeColor = colors.muted;
      badgeForeground = colors.mutedForeground;
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: FoxyTheme.spacingXs,
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(color: badgeColor, shape: BoxShape.circle),
          alignment: Alignment.center,
          child: done
              ? Icon(
                  HugeIcons.strokeRoundedTick01,
                  size: FoxyTheme.iconSizeSm,
                  color: badgeForeground,
                )
              : Text(
                  '${index + 1}',
                  style: TextStyle(
                    fontSize: FoxyTheme.fontSizeSmall,
                    fontWeight: FoxyTheme.fontWeightSemibold,
                    color: badgeForeground,
                  ),
                ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: FoxyTheme.fontSizeSmall,
            color: active ? colors.foreground : colors.mutedForeground,
            fontWeight: FoxyTheme.fontWeightMedium,
          ),
        ),
      ],
    );
  }
}
