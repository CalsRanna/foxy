import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/form/foxy_int_filter_input.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  testWidgets(
    'FoxyIntFilterInput submits the text and collects the fallback after clear',
    (tester) async {
      final controller = IntFilterFieldController(fallback: -1);
      addTearDown(controller.dispose);
      final submitted = <String>[];

      await tester.pumpWidget(
        ShadApp(
          home: Scaffold(
            body: FoxyIntFilterInput(
              controller: controller,
              placeholder: '编号（ID）',
              onSubmitted: submitted.add,
            ),
          ),
        ),
      );

      await tester.enterText(find.byType(EditableText), '42');
      await tester.pump();
      expect(controller.collect(), 42);

      await tester.testTextInput.receiveAction(TextInputAction.search);
      await tester.pump();
      expect(submitted, ['42']);

      await tester.tap(find.byIcon(HugeIcons.strokeRoundedCancel01));
      await tester.pump();
      expect(controller.controller.text, isEmpty);
      expect(controller.collect(), -1);
    },
  );
}
