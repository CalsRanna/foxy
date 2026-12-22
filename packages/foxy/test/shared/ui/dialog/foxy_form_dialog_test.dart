import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/shared/ui/dialog/foxy_form_dialog.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals/signals.dart';

void main() {
  Widget wrap(Widget Function(BuildContext) build) {
    return ShadApp(
      home: Scaffold(body: Builder(builder: (context) => build(context))),
    );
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
}
