import 'package:flutter/material.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Provider settings form for the AI agent.
///
/// Pops with the submitted [AgentProviderConfig], or `null` when cancelled;
/// persistence and error display stay with the page.
class AgentProviderDialog extends StatefulWidget {
  final AgentProviderConfig? initial;

  const AgentProviderDialog({super.key, this.initial});

  @override
  State<AgentProviderDialog> createState() => _AgentProviderDialogState();
}

class _AgentProviderDialogState extends State<AgentProviderDialog> {
  final _baseUrlController = StringFieldController();
  final _modelController = StringFieldController();
  final _apiKeyController = StringFieldController();
  late bool _requestReasoningSummary =
      widget.initial?.requestReasoningSummary ?? false;

  @override
  Widget build(BuildContext context) {
    return FoxyDialog(
      size: DialogSize.medium,
      title: context.t.assistant.agentProviderDialog.modelProvider,
      description: context.t.assistant.agentProviderDialog.responsesApiHint(
        '{Base URL}',
      ),
      actions: [
        FoxyButton.outline(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(context.t.common.cancel),
        ),
        FoxyButton(onPressed: _submit, child: Text(context.t.common.save)),
      ],
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: FoxyTheme.spacingLg,
        children: [
          FoxyFormItem(
            label: context.t.assistant.agentProviderDialog.fields.baseUrl,
            child: FoxyStringInput(
              controller: _baseUrlController,
              placeholder: 'https://api.openai.com/v1',
              onSubmitted: (_) => _submit(),
            ),
          ),
          FoxyFormItem(
            label: context.t.assistant.agentProviderDialog.fields.modelName,
            child: FoxyStringInput(
              controller: _modelController,
              placeholder: context.t.assistant.agentProviderDialog.modelExample,
              onSubmitted: (_) => _submit(),
            ),
          ),
          FoxyFormItem(
            label: context.t.assistant.agentProviderDialog.fields.apiKey,
            child: FoxyStringInput(
              controller: _apiKeyController,
              placeholder:
                  context.t.assistant.agentProviderDialog.localServiceOptional,
              obscureText: true,
              onSubmitted: (_) => _submit(),
            ),
          ),
          FoxyFormItem(
            label:
                context.t.assistant.agentProviderDialog.fields.reasoningSummary,
            child: Align(
              alignment: Alignment.centerLeft,
              child: ShadSwitch(
                value: _requestReasoningSummary,
                onChanged: (value) =>
                    setState(() => _requestReasoningSummary = value),
                label: FoxyDialog.hint(
                  context,
                  context.t.assistant.agentProviderDialog.reasoningSummary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _baseUrlController.dispose();
    _modelController.dispose();
    _apiKeyController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _baseUrlController.init(widget.initial?.baseUrl ?? '');
    _modelController.init(widget.initial?.model ?? '');
    _apiKeyController.init(widget.initial?.apiKey ?? '');
  }

  void _submit() {
    final baseUrl = _baseUrlController.collect().trim();
    final model = _modelController.collect().trim();
    if (baseUrl.isEmpty || model.isEmpty) {
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.assistant.agentProviderDialog.missingRequiredFields,
      );
      return;
    }
    final uri = Uri.tryParse(baseUrl);
    final validBaseUrl =
        uri != null &&
        !baseUrl.contains(RegExp(r'\s')) &&
        (uri.scheme == 'http' || uri.scheme == 'https') &&
        uri.hasAuthority &&
        uri.host.isNotEmpty;
    if (!validBaseUrl) {
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.assistant.agentProviderDialog.invalidBaseUrl,
      );
      return;
    }
    Navigator.of(context).pop(
      AgentProviderConfig(
        baseUrl: baseUrl,
        apiKey: _apiKeyController.collect().trim(),
        model: model,
        requestReasoningSummary: _requestReasoningSummary,
      ),
    );
  }
}
