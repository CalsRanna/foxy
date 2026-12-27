import 'package:flutter/material.dart';
import 'package:foxy/feature/shell/page/component/foxy_logo.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class BootstrapSimulatorForm extends StatefulWidget {
  final void Function()? onConnect;
  final StringFieldController hostController;
  final StringFieldController portController;
  final StringFieldController databaseController;
  final StringFieldController usernameController;
  final StringFieldController passwordController;

  const BootstrapSimulatorForm({
    super.key,
    this.onConnect,
    required this.hostController,
    required this.portController,
    required this.databaseController,
    required this.usernameController,
    required this.passwordController,
  });

  @override
  State<BootstrapSimulatorForm> createState() => _BootstrapSimulatorFormState();
}

class _BootstrapField extends StatelessWidget {
  final String label;
  final Widget child;

  const _BootstrapField({required this.label, required this.child});

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      spacing: FoxyTheme.spacingXs,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: FoxyTheme.fontSizeSmall,
            fontWeight: FoxyTheme.fontWeightMedium,
            color: colors.foreground,
          ),
        ),
        child,
      ],
    );
  }
}

class _BootstrapSimulatorFormState extends State<BootstrapSimulatorForm> {
  final _hostFocusNode = FocusNode();
  final _portFocusNode = FocusNode();
  final _databaseFocusNode = FocusNode();
  final _usernameFocusNode = FocusNode();
  final _passwordFocusNode = FocusNode();
  var _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(FoxyTheme.spacing2xl),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 380),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            spacing: FoxyTheme.spacingLg,
            children: [
              Row(
                spacing: FoxyTheme.spacingSm,
                children: [
                  const FoxyLogo(size: 40),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: FoxyTheme.spacingXs,
                      children: [
                        Text(
                          '欢迎使用 Foxy',
                          style: TextStyle(
                            fontSize: FoxyTheme.fontSizeTitle,
                            fontWeight: FoxyTheme.fontWeightSemibold,
                            color: colors.foreground,
                          ),
                        ),
                        Text(
                          '连接到 AzerothCore MySQL 数据库',
                          style: TextStyle(
                            fontSize: FoxyTheme.fontSizeSmall,
                            color: colors.mutedForeground,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                spacing: FoxyTheme.spacingLg,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: FoxyTheme.spacingSm,
                    children: [
                      Expanded(
                        child: _BootstrapField(
                          label: '主机地址',
                          child: FoxyStringInput(
                            controller: widget.hostController,
                            focusNode: _hostFocusNode,
                            placeholder: '127.0.0.1',
                            textInputAction: TextInputAction.next,
                            onSubmitted: (_) => _portFocusNode.requestFocus(),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 112,
                        child: _BootstrapField(
                          label: '端口',
                          child: FoxyStringInput(
                            controller: widget.portController,
                            focusNode: _portFocusNode,
                            placeholder: '3306',
                            textInputAction: TextInputAction.next,
                            onSubmitted: (_) =>
                                _databaseFocusNode.requestFocus(),
                          ),
                        ),
                      ),
                    ],
                  ),
                  _BootstrapField(
                    label: '世界数据库',
                    child: FoxyStringInput(
                      controller: widget.databaseController,
                      focusNode: _databaseFocusNode,
                      placeholder: 'acore_world',
                      textInputAction: TextInputAction.next,
                      onSubmitted: (_) => _usernameFocusNode.requestFocus(),
                    ),
                  ),
                  _BootstrapField(
                    label: '用户名',
                    child: FoxyStringInput(
                      controller: widget.usernameController,
                      focusNode: _usernameFocusNode,
                      placeholder: 'root',
                      textInputAction: TextInputAction.next,
                      onSubmitted: (_) => _passwordFocusNode.requestFocus(),
                    ),
                  ),
                  _BootstrapField(
                    label: '密码',
                    child: FoxyStringInput(
                      controller: widget.passwordController,
                      focusNode: _passwordFocusNode,
                      placeholder: '输入数据库密码',
                      obscureText: _obscurePassword,
                      textInputAction: TextInputAction.done,
                      onSubmitted: (_) => widget.onConnect?.call(),
                      trailing: FoxyIconButton.ghost(
                        icon: _obscurePassword
                            ? HugeIcons.strokeRoundedEye
                            : HugeIcons.strokeRoundedEyeOff,
                        size: FoxyIconButtonSize.xs,
                        semanticLabel: _obscurePassword ? '显示密码' : '隐藏密码',
                        foregroundColor: colors.mutedForeground,
                        onPressed: _togglePasswordVisibility,
                      ),
                    ),
                  ),
                ],
              ),
              ShadButton(
                width: double.infinity,
                enabled: widget.onConnect != null,
                onPressed: widget.onConnect,
                child: const Text('连接数据库'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _hostFocusNode.dispose();
    _portFocusNode.dispose();
    _databaseFocusNode.dispose();
    _usernameFocusNode.dispose();
    _passwordFocusNode.dispose();
    super.dispose();
  }

  void _togglePasswordVisibility() {
    setState(() => _obscurePassword = !_obscurePassword);
  }
}
