import 'package:flutter/material.dart';
import 'package:foxy/router/router_facade.dart';
import 'package:foxy/router/setting_section.dart';
import 'package:foxy/theme/foxy_theme.dart';
import 'package:foxy/use_case/dbc/check_dbc_reminder_use_case.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/dialog/foxy_dialog.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Startup reminder shown when registered DBC tables were never imported.
///
/// Guides the user to the settings page's DBC management section; the
/// [DbcImportDialog] opened there performs the actual import.
class DbcReminderDialog extends StatelessWidget {
  final DbcReminderCheckResult result;

  const DbcReminderDialog({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    final shown = result.missingTables.take(5).join('\n');
    final suffix = result.missingTables.length > 5
        ? '\n等 ${result.missingTables.length} 张表'
        : '';
    return FoxyDialog(
      size: DialogSize.medium,
      title: '发现未导入的 DBC 数据',
      description: '请前往「设置 → 数据工具」导入最新的 DBC 文件。',
      actions: [
        ShadButton.outline(
          onPressed: () => Navigator.of(context).maybePop(),
          child: const Text('稍后提醒'),
        ),
        ShadButton(
          onPressed: () {
            Navigator.of(context).maybePop();
            GetIt.instance.get<RouterFacade>().navigateToSettings(
              SettingSection.data,
            );
          },
          child: const Text('前往导入'),
        ),
      ],
      child: SelectionArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: FoxySpacing.md,
          children: [
            FoxyDialog.body(
              '检测到 ${result.missingTables.length} 张 DBC 表尚未导入数据库，'
              '相关模块可能无法正常使用。',
            ),
            Text(
              shown + suffix,
              style: FoxyTheme.monoStyle.copyWith(height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}
