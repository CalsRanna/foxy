import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/setting_section.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/feature/data_sync/use_case/check_dbc_reminder_use_case.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';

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
        ? context.t.shell.dbcReminderDialog.waitTable(
            '${result.missingTables.length}',
          )
        : '';
    return FoxyDialog(
      size: DialogSize.medium,
      title: context.t.shell.dbcReminderDialog.unimportedDbcDataFound,
      description: context.t.shell.dbcReminderDialog.goToSetupDataToolTo,
      actions: [
        FoxyButton.outline(
          onPressed: () => Navigator.of(context).maybePop(),
          child: Text(context.t.shell.dbcReminderDialog.remindMeLater),
        ),
        FoxyButton(
          onPressed: () {
            Navigator.of(context).maybePop();
            GetIt.instance.get<RouterFacade>().navigateToSettings(
              SettingSection.data,
            );
          },
          child: Text(context.t.shell.dbcReminderDialog.goToImport),
        ),
      ],
      child: SelectionArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: FoxyTheme.spacingLg,
          children: [
            FoxyDialog.body(
              context.t.shell.dbcReminderDialog.theDbcTableHasNotBeen(
                '${result.missingTables.length}',
              ),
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
