import 'package:flutter/material.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy_agent/foxy_agent.dart';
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
      title: '模型服务商',
      description: '支持任意兼容 Responses 协议的服务商，请求发往 {Base URL}/responses。',
      actions: [
        ShadButton.outline(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('取消'),
        ),
        ShadButton(onPressed: _submit, child: const Text('保存')),
      ],
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: FoxyTheme.spacingLg,
        children: [
          FoxyFormItem(
            label: 'Base URL',
            child: FoxyStringInput(
              controller: _baseUrlController,
              placeholder: 'https://api.openai.com/v1',
              onSubmitted: (_) => _submit(),
            ),
          ),
          FoxyFormItem(
            label: '模型名称',
            child: FoxyStringInput(
              controller: _modelController,
              placeholder: '例如 gpt-4o',
              onSubmitted: (_) => _submit(),
            ),
          ),
          FoxyFormItem(
            label: 'API Key',
            child: FoxyStringInput(
              controller: _apiKeyController,
              placeholder: '本地服务可留空',
              obscureText: true,
              onSubmitted: (_) => _submit(),
            ),
          ),
          FoxyFormItem(
            label: '推理摘要',
            child: Align(
              alignment: Alignment.centerLeft,
              child: ShadSwitch(
                value: _requestReasoningSummary,
                onChanged: (value) =>
                    setState(() => _requestReasoningSummary = value),
                label: FoxyDialog.hint(context, '请求推理摘要（仅支持的模型）'),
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
      DialogUtil.instance.error('请填写 Base URL 和模型名称');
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
      DialogUtil.instance.error('Base URL 必须以 http:// 或 https:// 开头并包含有效地址');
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
