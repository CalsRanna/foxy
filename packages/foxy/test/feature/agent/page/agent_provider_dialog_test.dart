import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/router/router.dart';
import 'package:foxy/feature/agent/page/agent_provider_dialog.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  Future<AgentProviderConfig?> openDialog(
    WidgetTester tester, {
    AgentProviderConfig? initial,
    FoxyTexts? texts,
    required Future<void> Function() interact,
  }) async {
    AgentProviderConfig? result;
    await tester.pumpWidget(
      ShadApp(
        builder: (context, child) =>
            FoxyTextScope(texts: texts ?? FoxyTexts.chinese, child: child!),
        theme: FoxyTheme.light(),
        materialThemeBuilder: FoxyTheme.materialTheme,
        navigatorKey: FoxyRouter.router.navigatorKey,
        home: Scaffold(
          body: Builder(
            builder: (context) => Center(
              child: ShadButton(
                onPressed: () async {
                  result = await DialogUtil.show<AgentProviderConfig>(
                    context: context,
                    builder: (_) => AgentProviderDialog(initial: initial),
                  );
                },
                child: const Text('打开弹窗'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('打开弹窗'));
    await tester.pumpAndSettle();
    await interact();
    return result;
  }

  Finder inputsInDialog() => find.descendant(
    of: find.byType(AgentProviderDialog),
    matching: find.byType(ShadInput),
  );

  testWidgets(
    'English provider settings explain the reasoning summary switch',
    (tester) async {
      await openDialog(
        tester,
        texts: FoxyTexts.english,
        interact: () async {
          expect(find.text('Reasoning'), findsOneWidget);
          expect(
            find.text('Request a reasoning summary if the model supports it'),
            findsOneWidget,
          );
          await tester.tap(find.text('Cancel'));
          await tester.pumpAndSettle();
        },
      );
    },
  );

  testWidgets('Clicking the reasoning summary label toggles the switch', (
    tester,
  ) async {
    final config = await openDialog(
      tester,
      initial: const AgentProviderConfig(
        baseUrl: 'https://example.test/v1',
        apiKey: '',
        model: 'demo-model',
      ),
      interact: () async {
        final toggle = find.descendant(
          of: find.byType(AgentProviderDialog),
          matching: find.byType(ShadSwitch),
        );
        final label = find.text('请求推理摘要（仅支持的模型）');
        expect(tester.widget<ShadSwitch>(toggle).value, isFalse);

        await tester.tap(label);
        await tester.pumpAndSettle();
        expect(tester.widget<ShadSwitch>(toggle).value, isTrue);

        await tester.tap(label);
        await tester.pumpAndSettle();
        expect(tester.widget<ShadSwitch>(toggle).value, isFalse);

        await tester.tap(label);
        await tester.pumpAndSettle();
        await tester.tap(find.widgetWithText(ShadButton, '保存'));
        await tester.pumpAndSettle();
      },
    );

    expect(config, isNotNull);
    expect(config!.requestReasoningSummary, isTrue);
  });

  testWidgets('Pressing Enter in any field submits valid provider settings', (
    tester,
  ) async {
    for (final fieldIndex in [0, 1, 2]) {
      final config = await openDialog(
        tester,
        interact: () async {
          final inputs = inputsInDialog();
          await tester.enterText(inputs.at(0), 'http://localhost:11434/v1');
          await tester.enterText(inputs.at(1), 'local-model');
          await tester.enterText(inputs.at(2), '');
          await tester.tap(inputs.at(fieldIndex));
          await tester.pump();
          await tester.testTextInput.receiveAction(TextInputAction.done);
          await tester.pumpAndSettle();
        },
      );

      expect(
        config,
        isNotNull,
        reason: 'Field index $fieldIndex should submit on Enter',
      );
      expect(config!.baseUrl, 'http://localhost:11434/v1');
      expect(config.model, 'local-model');
      expect(config.apiKey, isEmpty);
      expect(find.byType(AgentProviderDialog), findsNothing);
    }
  });

  testWidgets(
    'Invalid Base URL schemes and malformed addresses are rejected with an error dialog',
    (tester) async {
      final invalidUrls = [
        'api.example.test/v1',
        'ftp://example.test/v1',
        'javascript:alert(1)',
        'file:///etc/hosts',
        'https://',
        'http:///v1',
        'https://example.test/v 1',
      ];

      final config = await openDialog(
        tester,
        interact: () async {
          final inputs = inputsInDialog();
          await tester.enterText(inputs.at(1), 'demo-model');

          for (final badUrl in invalidUrls) {
            await tester.enterText(inputs.at(0), badUrl);
            await tester.tap(find.widgetWithText(ShadButton, '保存'));
            await tester.pumpAndSettle();

            expect(
              find.text('Base URL 必须以 http:// 或 https:// 开头并包含有效地址'),
              findsOneWidget,
              reason: 'Invalid URL should be rejected: $badUrl',
            );
            expect(find.byType(AgentProviderDialog), findsOneWidget);
            await tester.tap(find.widgetWithText(ShadButton, '确定'));
            await tester.pumpAndSettle();
          }

          await tester.tap(find.widgetWithText(ShadButton, '取消'));
          await tester.pumpAndSettle();
        },
      );

      expect(config, isNull);
    },
  );
}
