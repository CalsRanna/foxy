import 'dart:io';

import 'package:file_selector/file_selector.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foxy/feature/activity_log/use_case/activity_sql_exporter.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Dialog for previewing, copying, and saving a SQL patch script generated
/// from a single [ActivityLogEntity].
class ActivitySqlExportDialog extends StatefulWidget {
  final ActivityLogEntity activity;

  const ActivitySqlExportDialog({super.key, required this.activity});

  @override
  State<ActivitySqlExportDialog> createState() =>
      _ActivitySqlExportDialogState();
}

class _ActivitySqlExportDialogState extends State<ActivitySqlExportDialog> {
  ActivitySqlExportResult? _result;
  var _generating = false;
  var _failed = false;
  var _saving = false;
  var _excludeDbc = false;
  var _idempotent = true;
  var _generationToken = 0;
  FoxyTexts? _texts;

  @override
  Widget build(BuildContext context) {
    final result = _result;
    final hasSql = result != null && !result.isEmpty;
    final hasNotice =
        !_generating &&
        result != null &&
        (result.skippedCount > 0 || result.warnings.isNotEmpty);
    final exportDisabledTooltip = _saving
        ? null
        : _generating
        ? context.t.activity.activitySqlExportDialog.generatingSql
        : !hasSql
        ? context
              .t
              .activity
              .activitySqlExportDialog
              .thereIsCurrentlyNoSqlStatement
        : null;

    return FoxyDialog(
      title: context.t.activity.activitySqlExportDialog.exportSql,
      scrollable: false,
      dismissible: !_saving,
      actions: [
        FoxyButton.outline(
          enabled: hasSql && !_generating && !_saving,
          disabledTooltip: exportDisabledTooltip,
          onPressed: _copySql,
          child: Text(context.t.activity.activitySqlExportDialog.copySql),
        ),
        const Spacer(),
        FoxyButton.outline(
          enabled: !_saving,
          onPressed: () => Navigator.of(context).pop(),
          child: Text(context.t.common.close),
        ),
        FoxyButton(
          enabled: hasSql && !_generating && !_saving,
          disabledTooltip: exportDisabledTooltip,
          onPressed: _saveSqlFile,
          child: Text(
            _saving
                ? context.t.common.saving
                : context.t.activity.activitySqlExportDialog.saveAs,
          ),
        ),
      ],
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: FoxyTheme.spacingLg,
        children: [
          _buildOptionBar(),
          if (hasNotice) _buildNoticeSection(context, result),
          Flexible(child: _buildPreviewPanel(context)),
        ],
      ),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_texts == context.t) return;
    _texts = context.t;
    _regenerateSql(initial: true);
  }

  Widget _buildNoticeSection(
    BuildContext context,
    ActivitySqlExportResult result,
  ) {
    final colors = FoxyTheme.colorsOf(context);
    final summary = result.skippedCount > 0
        ? result.statementCount > 0
              ? context.t.activity.activitySqlExportDialog.buildNoticeSection(
                  skippedCount: '${result.skippedCount}',
                  statementCount: '${result.statementCount}',
                )
              : context.t.activity.activitySqlExportDialog.buildNoticeSection2(
                  '${result.skippedCount}',
                )
        : context.t.activity.activitySqlExportDialog.exportContainsWarning(
            '${result.warnings.length}',
          );
    return SelectionArea(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: FoxyTheme.spacingSm,
        children: [
          Icon(
            HugeIcons.strokeRoundedAlert02,
            size: FoxyTheme.iconSizeMd,
            color: colors.warningAccent,
          ),
          Expanded(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxHeight: DialogContentHeight.small,
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: FoxyTheme.spacingXs,
                  children: [
                    Text(
                      summary,
                      style: TextStyle(
                        fontSize: FoxyTheme.fontSizeSmall,
                        fontWeight: FoxyTheme.fontWeightMedium,
                        color: colors.foreground,
                      ),
                    ),
                    ...result.warnings.map(
                      (warning) => FoxyDialog.hint(context, warning),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOptionBar() {
    final enabled = !_saving && !_generating && !_failed;
    return Wrap(
      spacing: FoxyTheme.spacingLg,
      runSpacing: FoxyTheme.spacingSm,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        ShadCheckbox(
          icon: FoxyTheme.checkboxIcon(context),
          value: _excludeDbc,
          enabled: enabled,
          onChanged: (value) {
            setState(() => _excludeDbc = value);
            _regenerateSql();
          },
          label: Text(
            context.t.activity.activitySqlExportDialog.buildOptionBarLabel,
          ),
        ),
        ShadCheckbox(
          icon: FoxyTheme.checkboxIcon(context),
          value: _idempotent,
          enabled: enabled,
          onChanged: (value) {
            setState(() => _idempotent = value);
            _regenerateSql();
          },
          label: Text(
            context.t.activity.activitySqlExportDialog.buildOptionBarLabel2,
          ),
        ),
      ],
    );
  }

  Widget _buildPreviewPanel(BuildContext context) {
    final result = _result;
    final sql = result?.sql ?? '';
    return FoxyDialog.panel(
      context,
      readOnly: true,
      height: DialogContentHeight.large,
      child: _generating
          ? const Center(child: FoxyLoadingIndicator())
          : result == null || result.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(FoxyTheme.spacingLg),
                child: FoxyDialog.hint(
                  context,
                  result == null
                      ? context
                            .t
                            .activity
                            .activitySqlExportDialog
                            .buildPreviewPanelChild
                      : result.skippedCount > 0
                      ? context
                            .t
                            .activity
                            .activitySqlExportDialog
                            .buildPreviewPanelChild2
                      : _excludeDbc
                      ? context
                            .t
                            .activity
                            .activitySqlExportDialog
                            .buildPreviewPanelChild3
                      : context
                            .t
                            .activity
                            .activitySqlExportDialog
                            .buildPreviewPanelChild4,
                ),
              ),
            )
          : SelectionArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(FoxyTheme.spacingLg),
                child: Text(
                  sql,
                  style: const TextStyle(
                    fontSize: FoxyTheme.fontSizeSmall,
                    height: FoxyTheme.lineHeightBody,
                  ),
                ),
              ),
            ),
    );
  }

  Future<void> _copySql() async {
    final sql = _result?.sql;
    if (sql == null || sql.isEmpty) return;
    await Clipboard.setData(ClipboardData(text: sql));
    if (!mounted) return;
    DialogUtil.instance.successMessage(
      FoxyTexts.msg.activity.activitySqlExportDialog.copyedSqlToClipboard,
    );
  }

  Future<void> _regenerateSql({bool initial = false}) async {
    final token = ++_generationToken;
    if (initial) {
      _generating = true;
      _failed = false;
      _result = null;
    } else {
      setState(() {
        _generating = true;
        _failed = false;
        _result = null;
      });
    }
    try {
      final useCase = GetIt.instance.get<ExportActivitySqlUseCase>();
      final result = await useCase.execute(
        [widget.activity],
        options: ActivitySqlExportOptions(
          texts: _texts,
          excludeDbc: _excludeDbc,
          idempotent: _idempotent,
        ),
      );
      if (!mounted || token != _generationToken) return;
      setState(() {
        _result = result;
        _generating = false;
      });
    } catch (error) {
      if (!mounted || token != _generationToken) return;
      setState(() {
        _generating = false;
        _failed = true;
      });
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.activity.activitySqlExportDialog.failedToGenerateSql(
          FoxyExceptions.describe(error),
        ),
      );
    }
  }

  Future<void> _saveSqlFile() async {
    final sql = _result?.sql;
    if (sql == null || sql.isEmpty || _saving) return;
    setState(() => _saving = true);
    try {
      final now = DateTime.now();
      String pad(int n) => n.toString().padLeft(2, '0');
      final suggestedName =
          'foxy_patch_${now.year}${pad(now.month)}${pad(now.day)}_'
          '${pad(now.hour)}${pad(now.minute)}.sql';
      final location = await getSaveLocation(
        suggestedName: suggestedName,
        acceptedTypeGroups: [
          XTypeGroup(
            label: context.t.activity.activitySqlExportDialog.sqlScript,
            extensions: ['sql'],
          ),
        ],
      );
      if (location == null) return;
      final targetPath = location.path.toLowerCase().endsWith('.sql')
          ? location.path
          : '${location.path}.sql';
      await File(targetPath).writeAsString('$sql\n');
      if (!mounted) return;
      DialogUtil.instance.successMessage(
        FoxyTexts.msg.activity.activitySqlExportDialog.sqlFileSaved,
      );
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.saveFailed(FoxyExceptions.describe(error)),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }
}
