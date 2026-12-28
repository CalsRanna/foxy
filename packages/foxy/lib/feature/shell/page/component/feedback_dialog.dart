import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foxy/feature/shell/model/feedback_report.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/l10n/generated/app_localizations.g.dart';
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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final canSubmit = _canSubmit && !_submitting;
    return FoxyDialog(
      size: DialogSize.large,
      title: l10n.feedbackDialogTitle,
      actions: [
        FoxyButton.outline(
          enabled: !_submitting,
          onPressed: _copyFeedback,
          child: Text(l10n.feedbackCopyButton),
        ),
        const Spacer(),
        FoxyButton.outline(
          enabled: !_submitting,
          onPressed: () => Navigator.of(context).maybePop(),
          child: Text(l10n.feedbackCancelButton),
        ),
        FoxyButton(
          enabled: canSubmit,
          disabledTooltip: !_canSubmit ? l10n.feedbackTitleRequired : null,
          onPressed: _submitToGitHub,
          child: Text(l10n.feedbackSubmitButton),
        ),
      ],
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: FoxyTheme.spacingLg,
        children: [
          FoxyFormItem(
            label: l10n.feedbackKindLabel,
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
            label: l10n.feedbackServerOriginLabel,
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
            label: l10n.feedbackTitleLabel,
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
                label: l10n.feedbackDescriptionLabel,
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
                  child: Text(l10n.feedbackFillTemplateButton),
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
    final l10n = AppLocalizations.of(context);
    final diagnostics = _diagnostics;
    return FoxyFormItem(
      label: l10n.feedbackEnvironmentSection,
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
              FoxyDialog.hint(context, l10n.feedbackEnvironmentLoading)
            else
              Wrap(
                spacing: FoxyTheme.spacingLg,
                runSpacing: FoxyTheme.spacingXs,
                children: [
                  _DiagnosticItem(
                    label: l10n.feedbackAppLabel,
                    value: '${diagnostics.appVersion}（${diagnostics.channel}）',
                  ),
                  _DiagnosticItem(
                    label: l10n.feedbackSystemLabel,
                    value: diagnostics.operatingSystem,
                  ),
                  _DiagnosticItem(
                    label: l10n.feedbackDatabaseLabel,
                    value: diagnostics.databaseLabel,
                  ),
                  _DiagnosticItem(
                    label: l10n.feedbackLocaleTablesLabel,
                    value: diagnostics.localeLabel,
                  ),
                  _DiagnosticItem(
                    label: l10n.feedbackDbcTablesLabel,
                    value: diagnostics.dbcStatusLabel,
                  ),
                ],
              ),
            FoxyDialog.hint(context, l10n.feedbackEnvironmentHint),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorLogRow(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = FoxyTheme.colorsOf(context);
    final diagnostics = _diagnostics;
    final hasLog = diagnostics?.hasErrorLog ?? false;
    final logLabel = _loadingDiagnostics
        ? l10n.feedbackErrorLogChecking
        : hasLog
        ? l10n.feedbackErrorLogIncluded(diagnostics!.errorLogLineCount)
        : l10n.feedbackErrorLogEmpty;
    return FoxyFormItem(
      label: l10n.feedbackErrorLogSection,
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

  FeedbackReport _buildReport(AppLocalizations l10n) {
    final diagnostics = _effectiveDiagnostics(l10n);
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
    final l10n = AppLocalizations.of(context);
    setState(() => _submitting = true);
    try {
      final markdown = _buildReport(l10n).buildMarkdown(includeHeading: true);
      final copy = widget.copyToClipboard ?? _defaultCopyToClipboard;
      await copy(markdown);
      if (!mounted) return;
      DialogUtil.instance.success(l10n.feedbackCopiedToast);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error(
        l10n.feedbackCopyFailed(FoxyExceptions.message(error)),
      );
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  FeedbackDiagnostics _effectiveDiagnostics(AppLocalizations l10n) =>
      _diagnostics ??
      FeedbackDiagnostics(
        appVersion: l10n.feedbackUnknownVersion,
        channel: ReleaseChannel.installed.name,
        operatingSystem: l10n.feedbackUnknownSystem,
        localeEnabled: false,
      );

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
      final l10n = AppLocalizations.of(context);
      setState(() {
        _diagnostics = _effectiveDiagnostics(l10n);
        _includeErrorLog = false;
        _loadingDiagnostics = false;
      });
    }
  }

  Future<void> _submitToGitHub() async {
    if (!_canSubmit || _submitting) return;
    final l10n = AppLocalizations.of(context);
    setState(() => _submitting = true);
    try {
      final uri = _buildReport(l10n).buildGitHubIssueUri();
      final opener = widget.openUrl ?? _defaultOpenUrl;
      final ok = await opener(uri);
      if (!mounted) return;
      if (!ok) {
        DialogUtil.instance.error(
          l10n.feedbackOpenFailed(l10n.feedbackCopyButton),
        );
        return;
      }
      Navigator.of(context).maybePop();
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error(
        l10n.feedbackOpenPageFailed(FoxyExceptions.message(error)),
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
