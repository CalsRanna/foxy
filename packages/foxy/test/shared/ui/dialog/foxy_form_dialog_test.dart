import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals/signals.dart';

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
}
