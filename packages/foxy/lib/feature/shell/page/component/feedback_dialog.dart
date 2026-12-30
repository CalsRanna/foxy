import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foxy/feature/shell/model/feedback_report.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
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

  @override
  Widget build(BuildContext context) {
    final l10n = context.t;
    final canSubmit = _canSubmit && !_submitting;
    return FoxyDialog(
      size: DialogSize.large,
      title: l10n.feedback.dialogTitle,
      actions: [
        FoxyButton.outline(
          enabled: !_submitting,
          onPressed: _copyFeedback,
          child: Text(l10n.feedback.copyButton),
        ),
        const Spacer(),
        FoxyButton.outline(
          enabled: !_submitting,
          onPressed: () => Navigator.of(context).maybePop(),
          child: Text(l10n.feedback.cancelButton),
        ),
        FoxyButton(
          enabled: canSubmit,
          disabledTooltip: !_canSubmit ? l10n.feedback.titleRequired : null,
          onPressed: _submitToGitHub,
          child: Text(l10n.feedback.submitButton),
        ),
      ],
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: FoxyTheme.spacingLg,
        children: [
          FoxyFormItem(
            label: l10n.feedback.fields.kindLabel,
            child: Align(
              alignment: Alignment.centerLeft,
              child: FoxySegmentedControl<FeedbackKind>(
                value: _kind,
                options: [
                  for (final kind in FeedbackKind.values)
                    FoxySegmentedOption(
                      value: kind,
                      label: context.t.resolve(kind.label),
                    ),
                ],
                onChanged: (value) => setState(() => _kind = value),
              ),
            ),
          ),
          FoxyFormItem(
            label: l10n.feedback.fields.serverOriginLabel,
            child: Align(
              alignment: Alignment.centerLeft,
              child: FoxySegmentedControl<FeedbackServerOrigin>(
                value: _serverOrigin,
                options: [
                  for (final origin in FeedbackServerOrigin.values)
                    FoxySegmentedOption(
                      value: origin,
                      label: context.t.resolve(origin.label),
                    ),
                ],
                onChanged: (value) => setState(() => _serverOrigin = value),
              ),
            ),
          ),
          FoxyFormItem(
            label: l10n.feedback.fields.titleLabel,
            child: FoxyStringInput(
              controller: _titleController,
              placeholder: context.t.resolve(_kind.titlePlaceholder),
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
                label: l10n.feedback.fields.descriptionLabel,
                child: ShadInput(
                  controller: _descriptionController,
                  placeholder: Text(
                    context.t.resolve(_kind.descriptionPlaceholder),
                  ),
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
                  child: Text(l10n.feedback.fillTemplateButton),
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
    final l10n = context.t;
    final diagnostics = _diagnostics;
    return FoxyFormItem(
      label: l10n.feedback.fields.environmentSection,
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
              FoxyDialog.hint(context, l10n.feedback.environmentLoading)
            else
              Wrap(
                spacing: FoxyTheme.spacingLg,
                runSpacing: FoxyTheme.spacingXs,
                children: [
                  _DiagnosticItem(
                    label: l10n.feedback.appLabel,
                    value: l10n.feedback.appVersionWithChannel(
                      appVersion: l10n.resolve(diagnostics.appVersionLabel),
                      channel: diagnostics.channel,
                    ),
                  ),
                  _DiagnosticItem(
                    label: l10n.feedback.systemLabel,
                    value: diagnostics.operatingSystem,
                  ),
                  _DiagnosticItem(
                    label: l10n.feedback.databaseLabel,
                    value:
                        diagnostics.databaseVersion ??
                        l10n.resolve(diagnostics.databaseLabel),
                  ),
                  _DiagnosticItem(
                    label: l10n.feedback.localeTablesLabel,
                    value: l10n.resolve(diagnostics.localeLabel),
                  ),
                  _DiagnosticItem(
                    label: l10n.feedback.dbcTablesLabel,
                    value: diagnostics.dbcStatus(l10n),
                  ),
                ],
              ),
            FoxyDialog.hint(context, l10n.feedback.environmentHint),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorLogRow(BuildContext context) {
    final l10n = context.t;
    final colors = FoxyTheme.colorsOf(context);
    final diagnostics = _diagnostics;
    final hasLog = diagnostics?.hasErrorLog ?? false;
    final logLabel = _loadingDiagnostics
        ? l10n.feedback.errorLogChecking
        : hasLog
        ? l10n.feedback.errorLogIncluded(diagnostics!.errorLogLineCount)
        : l10n.feedback.errorLogEmpty;
    return FoxyFormItem(
      label: l10n.feedback.fields.errorLogSection,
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

  FeedbackReport _buildReport(FoxyTexts l10n) {
    final diagnostics = _effectiveDiagnostics(l10n);
    return FeedbackReport(
      texts: l10n,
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
    final l10n = context.t;
    setState(() => _submitting = true);
    try {
      final markdown = _buildReport(l10n).buildMarkdown(includeHeading: true);
      final copy = widget.copyToClipboard ?? _defaultCopyToClipboard;
      await copy(markdown);
      if (!mounted) return;
      DialogUtil.instance.success(l10n.feedback.copiedToast);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error(
        l10n.feedback.copyFailed(
          context.t.resolve(FoxyExceptions.describe(error)),
        ),
      );
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  FeedbackDiagnostics _effectiveDiagnostics(FoxyTexts l10n) =>
      _diagnostics ??
      FeedbackDiagnostics(
        channel: ReleaseChannel.installed.name,
        operatingSystem: l10n.feedback.unknownSystem,
        localeEnabled: false,
      );

  void _fillTemplate() {
    _descriptionController.text = context.t.resolve(_kind.template);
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
      final l10n = context.t;
      setState(() {
        _diagnostics = _effectiveDiagnostics(l10n);
        _includeErrorLog = false;
        _loadingDiagnostics = false;
      });
    }
  }

  Future<void> _submitToGitHub() async {
    if (!_canSubmit || _submitting) return;
    final l10n = context.t;
    setState(() => _submitting = true);
    try {
      final uri = _buildReport(l10n).buildGitHubIssueUri();
      final opener = widget.openUrl ?? _defaultOpenUrl;
      final ok = await opener(uri);
      if (!mounted) return;
      if (!ok) {
        DialogUtil.instance.error(
          l10n.feedback.openFailed(l10n.feedback.copyButton),
        );
        return;
      }
      Navigator.of(context).maybePop();
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error(
        l10n.feedback.openPageFailed(
          context.t.resolve(FoxyExceptions.describe(error)),
        ),
      );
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
