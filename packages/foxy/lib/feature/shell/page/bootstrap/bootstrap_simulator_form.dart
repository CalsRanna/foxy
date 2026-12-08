import 'package:flutter/material.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class BootstrapSimulatorForm extends StatelessWidget {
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
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 48),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 380),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            spacing: FoxyTheme.spacingMd,
            children: [
              Row(
                spacing: FoxyTheme.spacingSm,
                children: [
                  Image.asset(
                    'asset/image/logo.png',
                    width: 40,
                    height: 40,
                    fit: BoxFit.contain,
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: FoxyTheme.spacingXs,
                      children: [
                        Text(
                          '欢迎使用 Foxy',
                          style: TextStyle(
                            fontSize: FoxyTheme.fontSizeTitle,
                            fontWeight: FontWeight.w600,
                            letterSpacing: -0.3,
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
                spacing: FoxyTheme.spacingMd,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: FoxyTheme.spacingSm,
                    children: [
                      Expanded(
                        child: _BootstrapField(
                          label: '主机地址',
                          child: FoxyStringInput(
                            controller: hostController,
                            placeholder: '127.0.0.1',
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 112,
                        child: _BootstrapField(
                          label: '端口',
                          child: FoxyStringInput(
                            controller: portController,
                            placeholder: '3306',
                          ),
                        ),
                      ),
                    ],
                  ),
                  _BootstrapField(
                    label: '世界数据库',
                    child: FoxyStringInput(
                      controller: databaseController,
                      placeholder: 'acore_world',
                    ),
                  ),
                  _BootstrapField(
                    label: '用户名',
                    child: FoxyStringInput(
                      controller: usernameController,
                      placeholder: 'root',
                    ),
                  ),
                  _BootstrapField(
                    label: '密码',
                    child: FoxyStringInput(
                      controller: passwordController,
                      placeholder: '输入数据库密码',
                      obscureText: true,
                      onSubmitted: (_) => onConnect?.call(),
                    ),
                  ),
                ],
              ),
              ShadButton(
                width: double.infinity,
                enabled: onConnect != null,
                onPressed: onConnect,
                child: const Text('连接数据库'),
              ),
            ],
          ),
        ),
      ),
    );
  }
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
            fontWeight: FontWeight.w500,
            color: colors.foreground,
          ),
        ),
        child,
      ],
    );
  }
}
