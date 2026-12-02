import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/view_model/form/field_controller.dart';
import 'package:foxy/widget/form/foxy_string_input.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  testWidgets(
    'FoxyStringInput triggers onSubmitted on Enter and clears text via button',
    (tester) async {
      final controller = StringFieldController();
      addTearDown(controller.dispose);
      final submitted = <String>[];
      final changed = <String>[];

      await tester.pumpWidget(
        ShadApp(
          home: Scaffold(
            body: FoxyStringInput(
              controller: controller,
              placeholder: '名称（name）',
              onChanged: changed.add,
              onSubmitted: submitted.add,
            ),
          ),
        ),
      );

      expect(find.byIcon(LucideIcons.x), findsNothing);

      await tester.enterText(find.byType(EditableText), '拉格纳罗斯');
      await tester.pump();
      expect(find.byIcon(LucideIcons.x), findsOneWidget);

      await tester.testTextInput.receiveAction(TextInputAction.search);
      await tester.pump();
      expect(submitted, ['拉格纳罗斯']);

      await tester.tap(find.byIcon(LucideIcons.x));
      await tester.pump();
      expect(controller.controller.text, isEmpty);
      expect(changed.last, isEmpty);
      expect(find.byIcon(LucideIcons.x), findsNothing);
    },
  );
}
