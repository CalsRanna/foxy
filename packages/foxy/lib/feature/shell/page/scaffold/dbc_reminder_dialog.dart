import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/setting_section.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/feature/data_sync/use_case/check_dbc_reminder_use_case.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy_ui/foxy_ui.dart';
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
          spacing: FoxyTheme.spacingLg,
          children: [
            FoxyDialog.body(
              '检测到 ${result.missingTables.length} 张 DBC 表尚未导入数据库，'
              '相关模块可能无法正常使用。',
            ),
            Text(
              shown + suffix,
              style: const TextStyle(height: FoxyTheme.lineHeightBody),
            ),
          ],
        ),
      ),
    );
  }
}
