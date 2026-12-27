import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/shell/page/bootstrap/bootstrap_simulator_form.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  ({
    StringFieldController host,
    StringFieldController port,
    StringFieldController database,
    StringFieldController username,
    StringFieldController password,
  })
  createControllers() {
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
    return (
      host: host,
      port: port,
      database: database,
      username: username,
      password: password,
    );
  }

  testWidgets('BootstrapSimulatorForm calls onConnect once per submission', (
    tester,
  ) async {
    final c = createControllers();
    var connected = 0;
    await tester.pumpWidget(
      ShadApp(
        theme: FoxyTheme.light(),
        home: Scaffold(
          body: BootstrapSimulatorForm(
            hostController: c.host,
            portController: c.port,
            databaseController: c.database,
            usernameController: c.username,
            passwordController: c.password,
            onConnect: () => connected++,
          ),
        ),
      ),
    );

    await tester.tap(find.widgetWithText(ShadButton, '连接数据库'));
    await tester.pump();
    expect(connected, 1);
  });

  testWidgets(
    'BootstrapSimulatorForm advances focus with Next and submits once on password Enter',
    (tester) async {
      final c = createControllers();
      var connected = 0;
      await tester.pumpWidget(
        ShadApp(
          theme: FoxyTheme.light(),
          home: Scaffold(
            body: BootstrapSimulatorForm(
              hostController: c.host,
              portController: c.port,
              databaseController: c.database,
              usernameController: c.username,
              passwordController: c.password,
              onConnect: () => connected++,
            ),
          ),
        ),
      );

      final inputs = tester
          .widgetList<ShadInput>(find.byType(ShadInput))
          .toList();
      expect(inputs.length, 5);
      expect(inputs[0].textInputAction, TextInputAction.next);
      expect(inputs[1].textInputAction, TextInputAction.next);
      expect(inputs[2].textInputAction, TextInputAction.next);
      expect(inputs[3].textInputAction, TextInputAction.next);
      expect(inputs[4].textInputAction, TextInputAction.done);

      // Advance host -> port -> database -> username -> password via Next.
      await tester.tap(find.byType(ShadInput).at(0));
      await tester.pump();
      expect(inputs[0].focusNode!.hasFocus, isTrue);

      for (var i = 0; i < 4; i++) {
        await tester.testTextInput.receiveAction(TextInputAction.next);
        await tester.pump();
        expect(inputs[i + 1].focusNode!.hasFocus, isTrue);
        expect(connected, 0);
      }

      // Pressing Enter/Done on password triggers onConnect once.
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pump();
      expect(connected, 1);
    },
  );

  testWidgets(
    'BootstrapSimulatorForm toggles password visibility by click and keyboard without connecting',
    (tester) async {
      final c = createControllers();
      var connected = 0;
      await tester.pumpWidget(
        ShadApp(
          theme: FoxyTheme.light(),
          home: Scaffold(
            body: BootstrapSimulatorForm(
              hostController: c.host,
              portController: c.port,
              databaseController: c.database,
              usernameController: c.username,
              passwordController: c.password,
              onConnect: () => connected++,
            ),
          ),
        ),
      );

      ShadInput passwordInput() =>
          tester.widgetList<ShadInput>(find.byType(ShadInput)).last;

      expect(passwordInput().obscureText, isTrue);
      expect(find.byIcon(HugeIcons.strokeRoundedEye), findsOneWidget);
      expect(
        find.byWidgetPredicate(
          (w) => w is FoxyIconButton && w.semanticLabel == '显示密码',
        ),
        findsOneWidget,
      );

      // Click toggle reveals the password.
      await tester.tap(find.byType(FoxyIconButton));
      await tester.pump();
      expect(passwordInput().obscureText, isFalse);
      expect(find.byIcon(HugeIcons.strokeRoundedEyeOff), findsOneWidget);
      expect(
        find.byWidgetPredicate(
          (w) => w is FoxyIconButton && w.semanticLabel == '隐藏密码',
        ),
        findsOneWidget,
      );
      expect(connected, 0);

      // Tab from password input to the visibility toggle and press Space to hide again.
      passwordInput().focusNode!.requestFocus();
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.space);
      await tester.pump();
      expect(passwordInput().obscureText, isTrue);
      expect(connected, 0);
    },
  );
}
