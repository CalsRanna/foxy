import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foxy/feature/shell/model/feedback_report.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:url_launcher/url_launcher.dart';

/// In-app feedback dialog that collects non-sensitive runtime diagnostics and
/// lets the user open a prefilled GitHub issue or copy the Markdown report.
class FeedbackDialog extends StatefulWidget {
  final Future<FeedbackDiagnostics> Function() loadDiagnostics;
  final Future<bool> Function(Uri uri)? openUrl;
  final Future<void> Function(String text)? copyToClipboard;

  const FeedbackDialog({
    super.key,
    required this.loadDiagnostics,
    this.openUrl,
    this.copyToClipboard,
  });

  @override
  State<FeedbackDialog> createState() => _FeedbackDialogState();
}

class _DiagnosticItem extends StatelessWidget {
  final String label;
  final String value;

  const _DiagnosticItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    return Text.rich(
      TextSpan(
        style: TextStyle(
          fontSize: FoxyTheme.fontSizeSmall,
          color: colors.mutedForeground,
        ),
        children: [
          TextSpan(text: '$label '),
          TextSpan(
            text: value,
            style: TextStyle(
              color: colors.foreground,
              fontWeight: FoxyTheme.fontWeightMedium,
            ),
          ),
        ],
      ),
    );
  }
}

class _FeedbackDialogState extends State<FeedbackDialog> {
  static const _maxTitleLength = 100;

  final _titleController = StringFieldController();
  final _descriptionController = TextEditingController();

  var _kind = FeedbackKind.bug;
  var _serverOrigin = FeedbackServerOrigin.oneClick;
  var _title = '';
  var _includeErrorLog = true;
  var _loadingDiagnostics = true;
  var _submitting = false;
  FeedbackDiagnostics? _diagnostics;

  bool get _canSubmit => _title.trim().isNotEmpty;

  FeedbackDiagnostics get _effectiveDiagnostics =>
      _diagnostics ??
      FeedbackDiagnostics(
        appVersion: '未知版本',
        channel: ReleaseChannel.installed.name,
        operatingSystem: '未知系统',
        localeEnabled: false,
      );

  @override
  Widget build(BuildContext context) {
    final canSubmit = _canSubmit && !_submitting;
    return FoxyDialog(
      size: DialogSize.large,
      title: '问题反馈',
      actions: [
        FoxyButton.outline(
          enabled: !_submitting,
          onPressed: _copyFeedback,
          child: const Text('复制反馈内容'),
        ),
        const Spacer(),
        FoxyButton.outline(
          enabled: !_submitting,
          onPressed: () => Navigator.of(context).maybePop(),
          child: const Text('取消'),
        ),
        FoxyButton(
          enabled: canSubmit,
          disabledTooltip: !_canSubmit ? '请先填写问题标题' : null,
          onPressed: _submitToGitHub,
          child: const Text('在 GitHub 提交'),
        ),
      ],
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: FoxyTheme.spacingLg,
        children: [
          FoxyFormItem(
            label: '反馈类型',
            child: Align(
              alignment: Alignment.centerLeft,
              child: FoxySegmentedControl<FeedbackKind>(
                value: _kind,
                options: [
                  for (final kind in FeedbackKind.values)
                    FoxySegmentedOption(value: kind, label: kind.label),
                ],
                onChanged: (value) => setState(() => _kind = value),
              ),
            ),
          ),
          FoxyFormItem(
            label: '服务端来源',
            child: Align(
              alignment: Alignment.centerLeft,
              child: FoxySegmentedControl<FeedbackServerOrigin>(
                value: _serverOrigin,
                options: [
                  for (final origin in FeedbackServerOrigin.values)
                    FoxySegmentedOption(value: origin, label: origin.label),
                ],
                onChanged: (value) => setState(() => _serverOrigin = value),
              ),
            ),
          ),
          FoxyFormItem(
            label: '问题标题',
            child: FoxyStringInput(
              controller: _titleController,
              placeholder: _kind.titlePlaceholder,
              maxLength: _maxTitleLength,
              onChanged: (value) => setState(() => _title = value),
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: FoxyTheme.spacingXs,
            children: [
              FoxyFormItem(
                label: '详细描述',
                child: ShadInput(
                  controller: _descriptionController,
                  placeholder: Text(_kind.descriptionPlaceholder),
                  minLines: 4,
                  maxLines: 6,
                  keyboardType: TextInputType.multiline,
                ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: FoxyButton.ghost(
                  size: FoxyButtonSize.sm,
                  onPressed: _fillTemplate,
                  child: const Text('填入建议格式'),
                ),
              ),
            ],
          ),
          _buildDiagnosticsRow(context),
          _buildErrorLogRow(context),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _loadDiagnostics();
  }

  Widget _buildDiagnosticsRow(BuildContext context) {
    final diagnostics = _diagnostics;
    return FoxyFormItem(
      label: '环境信息',
      child: FoxyDialog.panel(
        context,
        readOnly: true,
        padding: const EdgeInsets.symmetric(
          horizontal: FoxyTheme.spacingMd,
          vertical: FoxyTheme.spacingSm,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: FoxyTheme.spacingXs,
          children: [
            if (_loadingDiagnostics || diagnostics == null)
              FoxyDialog.hint(context, '正在采集环境信息…')
            else
              Wrap(
                spacing: FoxyTheme.spacingLg,
                runSpacing: FoxyTheme.spacingXs,
                children: [
                  _DiagnosticItem(
                    label: 'Foxy',
                    value: '${diagnostics.appVersion}（${diagnostics.channel}）',
                  ),
                  _DiagnosticItem(
                    label: '系统',
                    value: diagnostics.operatingSystem,
                  ),
                  _DiagnosticItem(
                    label: '数据库',
                    value: diagnostics.databaseLabel,
                  ),
                  _DiagnosticItem(
                    label: '本地化表',
                    value: diagnostics.localeLabel,
                  ),
                  _DiagnosticItem(
                    label: 'DBC 表',
                    value: diagnostics.dbcStatusLabel,
                  ),
                ],
              ),
            FoxyDialog.hint(context, '自动采集，不含密码、IP 与 API Key'),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorLogRow(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    final diagnostics = _diagnostics;
    final hasLog = diagnostics?.hasErrorLog ?? false;
    final logLabel = _loadingDiagnostics
        ? '正在检查本次运行错误日志（data/error.log）…'
        : hasLog
        ? '附带本次运行错误日志（data/error.log，共 ${diagnostics!.errorLogLineCount} 行，已脱敏路径）'
        : '本次运行暂无警告或错误日志（data/error.log 为空）';
    return FoxyFormItem(
      label: '错误日志',
      child: Align(
        alignment: Alignment.centerLeft,
        child: ShadCheckbox(
          icon: FoxyTheme.checkboxIcon(context),
          value: hasLog && _includeErrorLog,
          enabled: !_loadingDiagnostics && hasLog,
          onChanged: (value) => setState(() => _includeErrorLog = value),
          label: Text(
            logLabel,
            style: TextStyle(
              fontSize: FoxyTheme.fontSizeSmall,
              color: hasLog ? colors.foreground : colors.mutedForeground,
            ),
          ),
        ),
      ),
    );
  }

  FeedbackReport _buildReport() {
    final diagnostics = _effectiveDiagnostics;
    return FeedbackReport(
      kind: _kind,
      serverOrigin: _serverOrigin,
      title: _title,
      description: _descriptionController.text,
      diagnostics: diagnostics,
      includeErrorLog: _includeErrorLog && diagnostics.hasErrorLog,
    );
  }

  Future<void> _copyFeedback() async {
    if (_submitting) return;
    setState(() => _submitting = true);
    try {
      final markdown = _buildReport().buildMarkdown(includeHeading: true);
      final copy = widget.copyToClipboard ?? _defaultCopyToClipboard;
      await copy(markdown);
      if (!mounted) return;
      DialogUtil.instance.success('已复制反馈内容');
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('复制反馈内容失败：${FoxyExceptions.message(error)}');
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  void _fillTemplate() {
    _descriptionController.text = _kind.template;
    _descriptionController.selection = TextSelection.collapsed(
      offset: _descriptionController.text.length,
    );
  }

  Future<void> _loadDiagnostics() async {
    try {
      final result = await widget.loadDiagnostics();
      if (!mounted) return;
      setState(() {
        _diagnostics = result;
        _includeErrorLog = result.hasErrorLog;
        _loadingDiagnostics = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _diagnostics = _effectiveDiagnostics;
        _includeErrorLog = false;
        _loadingDiagnostics = false;
      });
    }
  }

  Future<void> _submitToGitHub() async {
    if (!_canSubmit || _submitting) return;
    setState(() => _submitting = true);
    try {
      final uri = _buildReport().buildGitHubIssueUri();
      final opener = widget.openUrl ?? _defaultOpenUrl;
      final ok = await opener(uri);
      if (!mounted) return;
      if (!ok) {
        DialogUtil.instance.error('无法打开 GitHub 提交页面，可点击「复制反馈内容」手动提交');
        return;
      }
      Navigator.of(context).maybePop();
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('打开反馈页面失败：${FoxyExceptions.message(error)}');
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  static Future<void> _defaultCopyToClipboard(String text) {
    return Clipboard.setData(ClipboardData(text: text));
  }

  static Future<bool> _defaultOpenUrl(Uri uri) {
    return launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}
