import 'dart:io';

import 'package:file_selector/file_selector.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foxy/entity/activity_log_entity.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/page/dashboard/component/activity_log_presentation.dart';
import 'package:foxy/use_case/activity_log/activity_sql_exporter.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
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
  String? _error;
  var _generating = false;
  var _saving = false;
  var _excludeDbc = false;
  var _idempotent = true;
  var _generationToken = 0;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final colors = theme.colorScheme;
    final hasSql = _result != null && !_result!.isEmpty;

    return ShadDialog(
      constraints: BoxConstraints(
        maxWidth: 760,
        maxHeight: MediaQuery.sizeOf(context).height * 0.85,
      ),
      title: const Text('导出 SQL'),
      titlePinned: true,
      descriptionPinned: true,
      actionsAxis: Axis.horizontal,
      actionsMainAxisSize: MainAxisSize.max,
      expandActionsWhenTiny: false,
      actions: [
        ShadButton.outline(
          enabled: hasSql && !_generating && !_saving,
          onPressed: _copySql,
          child: const Text('复制 SQL'),
        ),
        ShadButton(
          enabled: hasSql && !_generating && !_saving,
          onPressed: _saveSqlFile,
          child: Text(_saving ? '保存中…' : '另存为'),
        ),
        const Spacer(),
        ShadButton.outline(
          onPressed: _saving ? null : () => Navigator.of(context).pop(),
          child: const Text('关闭'),
        ),
      ],
      child: Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 12,
          children: [
            _buildOptionBar(),
            if (_error != null)
              _buildErrorBox(theme, colors, _error!)
            else
              SizedBox(height: 400, child: _buildPreviewPanel(theme, colors)),
          ],
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _regenerateSql();
  }

  Widget _buildErrorBox(
    ShadThemeData theme,
    ShadColorScheme colors,
    String message,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: colors.destructive.withValues(alpha: 0.4)),
        color: colors.destructive.withValues(alpha: 0.06),
      ),
      child: Text(
        message,
        style: theme.textTheme.small.copyWith(color: colors.destructive),
      ),
    );
  }

  Widget _buildOptionBar() {
    return Wrap(
      spacing: 16,
      runSpacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        ShadCheckbox(
          value: _excludeDbc,
          onChanged: (value) {
            setState(() => _excludeDbc = value);
            _regenerateSql();
          },
          label: const Text('排除 DBC 表（仅导出世界库）'),
        ),
        ShadCheckbox(
          value: _idempotent,
          onChanged: (value) {
            setState(() => _idempotent = value);
            _regenerateSql();
          },
          label: const Text('新增语句前附带 DELETE（幂等重放）'),
        ),
      ],
    );
  }

  Widget _buildPreviewPanel(ShadThemeData theme, ShadColorScheme colors) {
    final sql = _result?.sql ?? '';
    return Container(
      decoration: BoxDecoration(
        color: colors.muted.withValues(alpha: 0.28),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: colors.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: _generating
          ? const Center(child: FoxyLoadingIndicator())
          : SelectionArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(12),
                child: Text(
                  sql,
                  style: const TextStyle(
                    fontSize: 12,
                    height: 1.5,
                    fontFamily: 'monospace',
                    fontFamilyFallback:
                        ActivityLogPresentation.monospaceFallback,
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

  Future<void> _regenerateSql() async {
    final token = ++_generationToken;
    setState(() {
      _generating = true;
      _error = null;
    });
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
        _error = '生成 SQL 失败：${FoxyExceptions.message(error)}';
      });
    }
  }

  Future<void> _saveSqlFile() async {
    final sql = _result?.sql;
    if (sql == null || sql.isEmpty || _saving) return;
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

    setState(() => _saving = true);
    try {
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
