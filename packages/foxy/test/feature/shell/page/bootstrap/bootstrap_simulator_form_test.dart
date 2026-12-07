import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/theme/foxy_theme.dart';
import 'package:foxy/feature/shell/page/bootstrap/bootstrap_simulator_form.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  testWidgets(
    'BootstrapSimulatorForm renders Chinese labels and triggers connect',
    (tester) async {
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

      expect(find.text('欢迎使用 Foxy'), findsOneWidget);
      expect(find.text('主机地址'), findsOneWidget);
      expect(find.text('端口'), findsOneWidget);
      expect(find.text('世界数据库'), findsOneWidget);
      expect(find.text('用户名'), findsOneWidget);
      expect(find.text('密码'), findsOneWidget);

      await tester.tap(find.widgetWithText(ShadButton, '连接数据库'));
      await tester.pump();
      expect(connected, 1);
    },
  );
}
