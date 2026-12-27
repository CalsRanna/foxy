import 'dart:io';

import 'package:file_selector/file_selector.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foxy/feature/activity_log/use_case/activity_sql_exporter.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy_core/foxy_core.dart';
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
        ? '正在生成 SQL'
        : !hasSql
        ? '当前没有可导出的 SQL 语句'
        : null;

    return FoxyDialog(
      title: '导出 SQL',
      scrollable: false,
      dismissible: !_saving,
      actions: [
        FoxyButton.outline(
          enabled: hasSql && !_generating && !_saving,
          disabledTooltip: exportDisabledTooltip,
          onPressed: _copySql,
          child: const Text('复制 SQL'),
        ),
        const Spacer(),
        FoxyButton.outline(
          enabled: !_saving,
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('关闭'),
        ),
        FoxyButton(
          enabled: hasSql && !_generating && !_saving,
          disabledTooltip: exportDisabledTooltip,
          onPressed: _saveSqlFile,
          child: Text(_saving ? '保存中' : '另存为'),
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
  void initState() {
    super.initState();
    _regenerateSql(initial: true);
  }

  Widget _buildNoticeSection(
    BuildContext context,
    ActivitySqlExportResult result,
  ) {
    final colors = FoxyTheme.colorsOf(context);
    final summary = result.skippedCount > 0
        ? result.statementCount > 0
              ? '已跳过 ${result.skippedCount} 条记录（已生成 ${result.statementCount} 条 SQL 语句）'
              : '已跳过 ${result.skippedCount} 条记录，没有可导出的 SQL 语句'
        : '导出包含 ${result.warnings.length} 条警告';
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
          label: const Text('排除 DBC 表（仅导出世界库）'),
        ),
        ShadCheckbox(
          icon: FoxyTheme.checkboxIcon(context),
          value: _idempotent,
          enabled: enabled,
          onChanged: (value) {
            setState(() => _idempotent = value);
            _regenerateSql();
          },
          label: const Text('新增语句前附带 DELETE（幂等重放）'),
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
                      ? 'SQL 生成失败，请关闭后重试。'
                      : result.skippedCount > 0
                      ? '所有变更均已跳过，当前没有可导出的 SQL 语句。'
                      : _excludeDbc
                      ? '当前条件下没有可导出的世界库 SQL 语句。'
                      : '当前记录没有可导出的 SQL 语句。',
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
    DialogUtil.instance.success('已复制 SQL 到剪贴板');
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
      DialogUtil.instance.error('生成 SQL 失败：${FoxyExceptions.message(error)}');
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
        acceptedTypeGroups: const [
          XTypeGroup(label: 'SQL 脚本', extensions: ['sql']),
        ],
      );
      if (location == null) return;
      final targetPath = location.path.toLowerCase().endsWith('.sql')
          ? location.path
          : '${location.path}.sql';
      await File(targetPath).writeAsString('$sql\n');
      if (!mounted) return;
      DialogUtil.instance.success('SQL 文件已保存');
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('保存失败：${FoxyExceptions.message(error)}');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }
}
