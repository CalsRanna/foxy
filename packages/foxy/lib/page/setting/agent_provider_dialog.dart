import 'package:flutter/material.dart';
import 'package:foxy/view_model/form/field_controller.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/dialog/setting_dialog_shell.dart';
import 'package:foxy/widget/form/foxy_string_input.dart';
import 'package:foxy_agent/foxy_agent.dart';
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
    return SettingDialogShell(
      size: DialogSize.medium,
      title: '模型服务商',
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
        spacing: 12,
        children: [
          SettingDialogShell.mutedHint(
            context,
            '支持任意兼容 Responses 协议的服务商，请求发往 {Base URL}/responses。',
          ),
          FoxyStringInput(
            controller: _baseUrlController,
            placeholder: 'Base URL，例如 https://api.openai.com/v1',
          ),
          FoxyStringInput(controller: _modelController, placeholder: '模型名称'),
          FoxyStringInput(
            controller: _apiKeyController,
            placeholder: 'API Key（本地服务可留空）',
            obscureText: true,
          ),
          Row(
            spacing: 12,
            children: [
              const Expanded(child: Text('请求推理摘要（仅支持的模型）')),
              ShadSwitch(
                value: _requestReasoningSummary,
                onChanged: (value) =>
                    setState(() => _requestReasoningSummary = value),
              ),
            ],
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
