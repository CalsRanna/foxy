import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/shell/page/bootstrap/bootstrap_simulator_form.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  testWidgets('BootstrapSimulatorForm calls onConnect once per submission', (
    tester,
  ) async {
    final host = StringFieldController()..init('127.0.0.1');
    final port = StringFieldController()..init('63306');
    final database = StringFieldController()..init('acore_world');
    final username = StringFieldController()..init('root');
    final password = StringFieldController()..init('secret');
    addTearDown(() {
      host.dispose();
      port.dispose();
      database.dispose();
      username.dispose();
      password.dispose();
    });

    var connected = 0;
    await tester.pumpWidget(
      ShadApp(
        theme: FoxyTheme.light(),
        home: Scaffold(
          body: BootstrapSimulatorForm(
            hostController: host,
            portController: port,
            databaseController: database,
            usernameController: username,
            passwordController: password,
            onConnect: () => connected++,
          ),
        ),
      ),
    );

    await tester.tap(find.widgetWithText(ShadButton, '连接数据库'));
    await tester.pump();
    expect(connected, 1);
  });
}
