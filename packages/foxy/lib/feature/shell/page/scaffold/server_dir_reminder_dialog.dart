import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/setting_section.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';

/// Startup reminder shown when the server directory is not configured
/// (e.g. an existing installation upgraded before `server_dir`/`dbc_dir`
/// existed).
///
/// Guides the user to the settings page's directory section, where picking
/// the server root auto-detects the DBC directory. A lighter alternative to
/// the first-setup wizard, which keeps covering brand-new installations.
class ServerDirReminderDialog extends StatelessWidget {
  const ServerDirReminderDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return FoxyDialog(
      size: DialogSize.medium,
      title: context.t.shell.serverDirReminderDialog.serverDirectoryMissing,
      description: context
          .t
          .shell
          .serverDirReminderDialog
          .goToTheSettingsGameEnvironment,
      actions: [
        FoxyButton.outline(
          onPressed: () => Navigator.of(context).maybePop(),
          child: Text(context.t.shell.serverDirReminderDialog.remindMeLater),
        ),
        FoxyButton(
          onPressed: () {
            Navigator.of(context).maybePop();
            GetIt.instance.get<RouterFacade>().navigateToSettings(
              SettingSection.environment,
            );
          },
          child: Text(context.t.common.openSettings),
        ),
      ],
      child: SelectionArea(
        child: FoxyDialog.body(
          context
              .t
              .shell
              .serverDirReminderDialog
              .theServerDbcDirectoryConfigurationHas,
        ),
      ),
    );
  }
}
