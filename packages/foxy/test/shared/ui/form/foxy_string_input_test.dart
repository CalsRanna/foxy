import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  testWidgets('FoxyStringInput submits on Enter', (tester) async {
    final controller = StringFieldController();
    addTearDown(controller.dispose);
    final submitted = <String>[];

    await tester.pumpWidget(
      ShadApp(
        home: Scaffold(
          body: FoxyStringInput(
            controller: controller,
            placeholder: '名称（name）',
            onSubmitted: submitted.add,
          ),
        ),
      ),
    );

    await tester.enterText(find.byType(EditableText), '拉格纳罗斯');
    await tester.pump();

    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pump();
    expect(submitted, ['拉格纳罗斯']);
  });
}
