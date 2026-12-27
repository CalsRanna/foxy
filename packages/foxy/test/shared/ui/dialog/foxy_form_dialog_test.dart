import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/router/router.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals/signals.dart';

void main() {
  Widget wrap(Widget Function(BuildContext) build) {
    return ShadApp(
      home: Scaffold(body: Builder(builder: (context) => build(context))),
    );
  }

  Future<void> openFormDialog(
    WidgetTester tester, {
    required Signal<bool> submitting,
    required Future<void> Function() onSubmit,
    bool editing = false,
  }) async {
    await tester.pumpWidget(
      ShadApp(
        navigatorKey: FoxyRouter.router.navigatorKey,
        home: const Scaffold(),
      ),
    );
    unawaited(
      DialogUtil.show<void>(
        context: tester.element(find.byType(Scaffold)),
        builder: (dialogContext) => FoxyFormDialog(
          title: editing ? '编辑记录' : '新增记录',
          actions: FoxyFormDialog.saveActions(
            context: dialogContext,
            submitting: submitting,
            onSubmit: onSubmit,
            editing: editing,
          ),
          child: const SizedBox(height: 80, child: Text('表单正文')),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  for (final editing in [false, true]) {
    final action = editing ? '更新' : '保存';
    testWidgets(
      '${editing ? 'Edit' : 'Create'} dialog disables actions while submitting',
      (tester) async {
        final submitting = signal(false);
        await tester.pumpWidget(
          wrap(
            (context) => FoxyFormDialog(
              title: editing ? '编辑记录' : '新增记录',
              actions: FoxyFormDialog.saveActions(
                context: context,
                submitting: submitting,
                onSubmit: () async {},
                editing: editing,
              ),
              child: const SizedBox(height: 40),
            ),
          ),
        );

        bool enabled(String label) => tester
            .widget<ShadButton>(find.widgetWithText(ShadButton, label))
            .enabled;

        expect(enabled(action), isTrue);
        expect(enabled('取消'), isTrue);
        submitting.value = true;
        await tester.pump();
        expect(enabled('$action中'), isFalse);
        expect(enabled('取消'), isFalse);

        submitting.value = false;
        await tester.pump();
        expect(enabled(action), isTrue);
        expect(enabled('取消'), isTrue);
      },
    );
  }

  testWidgets(
    'FoxyFormDialog blocks duplicate submit, barrier tap, Escape, and close while submitting, then closes on success',
    (tester) async {
      final submitting = signal(false);
      var submitCount = 0;
      final completer = Completer<void>();

      await openFormDialog(
        tester,
        submitting: submitting,
        onSubmit: () {
          submitCount++;
          return completer.future;
        },
      );

      expect(find.byType(FoxyFormDialog), findsOneWidget);
      expect(find.byIcon(HugeIcons.strokeRoundedCancel01), findsOneWidget);

      // Start submission; note submitting signal stays false to also verify the
      // local in-flight lock prevents duplicate calls before external updates.
      await tester.tap(find.widgetWithText(ShadButton, '保存'));
      await tester.pump();
      expect(submitCount, 1);
      expect(find.byIcon(HugeIcons.strokeRoundedCancel01), findsNothing);
      expect(
        tester
            .widget<ShadButton>(find.widgetWithText(ShadButton, '保存中'))
            .enabled,
        isFalse,
      );
      expect(
        tester
            .widget<ShadButton>(find.widgetWithText(ShadButton, '取消'))
            .enabled,
        isFalse,
      );

      // Duplicate tap while submitting does not re-trigger onSubmit.
      await tester.tap(
        find.widgetWithText(ShadButton, '保存中'),
        warnIfMissed: false,
      );
      await tester.pump();
      expect(submitCount, 1);

      // Barrier tap, Escape, system back, and Cancel must not close the dialog.
      await tester.tapAt(const Offset(5, 5));
      await tester.pump();
      expect(find.byType(FoxyFormDialog), findsOneWidget);

      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pump();
      expect(find.byType(FoxyFormDialog), findsOneWidget);

      await tester.binding.handlePopRoute();
      await tester.pump();
      expect(find.byType(FoxyFormDialog), findsOneWidget);

      await tester.tap(
        find.widgetWithText(ShadButton, '取消'),
        warnIfMissed: false,
      );
      await tester.pump();
      expect(find.byType(FoxyFormDialog), findsOneWidget);

      // Complete submission successfully -> toast and dialog closes.
      completer.complete();
      await tester.pumpAndSettle();
      expect(find.byType(FoxyFormDialog), findsNothing);
      expect(find.text('保存成功'), findsOneWidget);
    },
  );

  testWidgets(
    'FoxyFormDialog recovers dismissal and actions after a failed submit',
    (tester) async {
      final submitting = signal(false);
      var attempts = 0;
      Completer<void>? pending;

      await openFormDialog(
        tester,
        submitting: submitting,
        editing: true,
        onSubmit: () async {
          attempts++;
          submitting.value = true;
          try {
            pending = Completer<void>();
            await pending!.future;
          } finally {
            submitting.value = false;
          }
        },
      );

      await tester.tap(find.widgetWithText(ShadButton, '更新'));
      await tester.pump();
      expect(attempts, 1);
      expect(find.byIcon(HugeIcons.strokeRoundedCancel01), findsNothing);

      // Fail the save -> error modal appears.
      pending!.completeError(const ValidationException('Invalid value'));
      await tester.pumpAndSettle();
      expect(find.text('错误'), findsOneWidget);

      // Dismiss the blocking error modal.
      await tester.tap(find.widgetWithText(ShadButton, '确定'));
      await tester.pumpAndSettle();

      // Dialog remains open and fully recovered: buttons enabled and close icon
      // restored.
      expect(find.byType(FoxyFormDialog), findsOneWidget);
      expect(find.byIcon(HugeIcons.strokeRoundedCancel01), findsOneWidget);
      expect(
        tester
            .widget<ShadButton>(find.widgetWithText(ShadButton, '更新'))
            .enabled,
        isTrue,
      );
      expect(
        tester
            .widget<ShadButton>(find.widgetWithText(ShadButton, '取消'))
            .enabled,
        isTrue,
      );

      // Escape now dismisses the recovered dialog cleanly.
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(find.byType(FoxyFormDialog), findsNothing);
    },
  );

  testWidgets(
    'FoxyFormDialog allows retry after failure and closes on retry success',
    (tester) async {
      final submitting = signal(false);
      var attempts = 0;

      await openFormDialog(
        tester,
        submitting: submitting,
        onSubmit: () async {
          attempts++;
          if (attempts == 1) {
            throw const ValidationException('Invalid value');
          }
        },
      );

      await tester.tap(find.widgetWithText(ShadButton, '保存'));
      await tester.pumpAndSettle();
      expect(find.text('错误'), findsOneWidget);

      await tester.tap(find.widgetWithText(ShadButton, '确定'));
      await tester.pumpAndSettle();
      expect(find.byType(FoxyFormDialog), findsOneWidget);

      await tester.tap(find.widgetWithText(ShadButton, '保存'));
      await tester.pumpAndSettle();
      expect(attempts, 2);
      expect(find.byType(FoxyFormDialog), findsNothing);
      expect(find.text('保存成功'), findsOneWidget);
    },
  );
}
