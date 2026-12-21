import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals/signals.dart';

/// Guards the dialog footer invariant: sub-table dialogs put their buttons in
/// [ShadDialog.actions] (right-aligned, pinned while the content scrolls)
/// instead of at the end of `child`, where they scroll out of view.
void main() {
  Widget wrap(Widget Function(BuildContext) build) {
    return ShadApp(
      home: Scaffold(body: Builder(builder: (context) => build(context))),
    );
  }

  testWidgets('Narrow dialogs keep labels beside inputs without overflow', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(600, 600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      wrap(
        (_) => const FoxyFormDialog(
          title: '新增记录',
          child: Row(
            spacing: FoxyTheme.spacingSm,
            children: [
              Expanded(
                child: FoxyFormItem(label: '名称', child: Text('示例')),
              ),
              Expanded(child: SizedBox()),
              Expanded(child: SizedBox()),
            ],
          ),
        ),
      ),
    );
    final label = find.text('名称');
    final input = find.text('示例');
    expect(tester.getCenter(label).dy, closeTo(tester.getCenter(input).dy, 1));
    expect(tester.getTopRight(label).dx, lessThan(tester.getTopLeft(input).dx));
  });

  testWidgets('The create dialog offers Cancel and Save in the footer', (
    tester,
  ) async {
    final submitting = signal(false);

    await tester.pumpWidget(
      wrap(
        (context) => FoxyFormDialog(
          title: '新增记录',
          actions: FoxyFormDialog.saveActions(
            context: context,
            submitting: submitting,
            onSubmit: () async {},
          ),
          child: const SizedBox(height: 40),
        ),
      ),
    );
    await tester.pump();

    expect(find.widgetWithText(ShadButton, '取消'), findsOneWidget);
    expect(find.widgetWithText(ShadButton, '保存'), findsOneWidget);
  });

  testWidgets('The edit dialog labels its primary button Update', (
    tester,
  ) async {
    final submitting = signal(false);

    await tester.pumpWidget(
      wrap(
        (context) => FoxyFormDialog(
          title: '编辑记录',
          actions: FoxyFormDialog.saveActions(
            context: context,
            submitting: submitting,
            onSubmit: () async {},
            editing: true,
          ),
          child: const SizedBox(height: 40),
        ),
      ),
    );
    await tester.pump();

    expect(find.widgetWithText(ShadButton, '更新'), findsOneWidget);
    expect(find.widgetWithText(ShadButton, '保存'), findsNothing);
  });

  testWidgets(
    'Submitting disables Save with busy label and resetting re-enables it',
    (tester) async {
      final submitting = signal(true);

      await tester.pumpWidget(
        wrap(
          (context) => FoxyFormDialog(
            title: '新增记录',
            actions: FoxyFormDialog.saveActions(
              context: context,
              submitting: submitting,
              onSubmit: () async {},
            ),
            child: const SizedBox(height: 40),
          ),
        ),
      );
      await tester.pump();

      expect(
        tester
            .widget<ShadButton>(find.widgetWithText(ShadButton, '保存中'))
            .enabled,
        isFalse,
      );

      submitting.value = false;
      await tester.pump();

      expect(
        tester
            .widget<ShadButton>(find.widgetWithText(ShadButton, '保存'))
            .enabled,
        isTrue,
      );
    },
  );

  testWidgets('Submitting in edit mode disables primary button with Updating', (
    tester,
  ) async {
    final submitting = signal(true);

    await tester.pumpWidget(
      wrap(
        (context) => FoxyFormDialog(
          title: '编辑记录',
          actions: FoxyFormDialog.saveActions(
            context: context,
            submitting: submitting,
            onSubmit: () async {},
            editing: true,
          ),
          child: const SizedBox(height: 40),
        ),
      ),
    );
    await tester.pump();

    expect(
      tester.widget<ShadButton>(find.widgetWithText(ShadButton, '更新中')).enabled,
      isFalse,
    );
  });

  // The save path itself is not unit-tested here: `onSubmit` success reports
  // through `DialogUtil.instance.success`, which resolves its context from the
  // app-level router (`FoxyRouter.router.navigatorKey`) and therefore has no
  // host in a bare widget test. The button wiring (text, enabled state) is
  // covered above; the save sequence is covered by the view/dialog tests that
  // mount the real router.
}
