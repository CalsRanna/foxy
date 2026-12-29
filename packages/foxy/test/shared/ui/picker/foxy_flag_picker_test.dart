import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  testWidgets(
    'Checkbox changes edit only the draft and confirmation commits the combined mask',
    (tester) async {
      final controller = FlagFieldController()..init(4);
      await _openPicker(tester, controller);

      await tester.tap(find.byType(ShadCheckbox).at(0));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(ShadCheckbox).at(1));
      await tester.pumpAndSettle();
      expect(controller.collect(), 4);

      await tester.tap(find.text('确定'));
      await tester.pumpAndSettle();
      expect(controller.collect(), 7);
    },
  );

  testWidgets(
    'Rapidly tapping a row twice toggles it without closing or clearing other flags',
    (tester) async {
      final controller = FlagFieldController()..init(4);
      await _openPicker(tester, controller);

      await tester.tap(find.text('标志一'));
      await tester.pump(const Duration(milliseconds: 120));
      await tester.tap(find.text('标志一'));
      await tester.pumpAndSettle();

      expect(find.byType(ShadDialog), findsOneWidget);
      expect(controller.collect(), 4);

      await tester.tap(find.text('确定'));
      await tester.pumpAndSettle();
      expect(controller.collect(), 4);
      expect(find.byType(ShadDialog), findsNothing);
    },
  );

  testWidgets('Search filters flags by label and value', (tester) async {
    final controller = FlagFieldController()..init(5);
    await _openPicker(tester, controller);

    final table = find.byType(FoxyDataTable<FlagItem>);
    Iterable<String> results() => tester
        .widget<FoxyDataTable<FlagItem>>(table)
        .rows
        .map((flag) => FoxyTexts.chinese.resolve(flag.label));

    await tester.enterText(find.byType(EditableText).last, '标志三');
    await tester.tap(find.widgetWithText(ShadButton, '查询'));
    await tester.pumpAndSettle();
    expect(results(), ['标志三']);

    await tester.enterText(find.byType(EditableText).last, '2');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pumpAndSettle();
    expect(results(), ['标志二']);

    await tester.enterText(find.byType(EditableText).last, '不存在的标志');
    await tester.tap(find.widgetWithText(ShadButton, '查询'));
    await tester.pumpAndSettle();
    expect(find.text('无匹配标志'), findsOneWidget);

    await tester.tap(find.widgetWithText(ShadButton, '重置'));
    await tester.pumpAndSettle();
    expect(results(), ['标志一', '标志二', '标志三']);
  });

  testWidgets('The trigger disables text selection', (tester) async {
    final controller = FlagFieldController()..init(5);
    await _pumpPicker(tester, controller);
    final input = tester.widget<ShadInput>(find.byType(ShadInput));
    expect(input.enableInteractiveSelection, isFalse);
  });

  testWidgets('Cancel discards the Select All draft in a narrow window', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(500, 700);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final controller = FlagFieldController()..init(1);
    await _openPicker(tester, controller);
    await tester.tap(find.widgetWithText(ShadButton, '全选'));
    await tester.pumpAndSettle();
    final boxes = tester.widgetList<ShadCheckbox>(find.byType(ShadCheckbox));
    expect(boxes.map((box) => box.value), [true, true, true]);
    await tester.tap(find.widgetWithText(ShadButton, '取消'));
    await tester.pumpAndSettle();
    expect(find.byType(ShadDialog), findsNothing);
    expect(controller.collect(), 1);
  });
}

Future<void> _openPicker(
  WidgetTester tester,
  FlagFieldController controller,
) async {
  await _pumpPicker(tester, controller);
  await tester.tap(find.byIcon(HugeIcons.strokeRoundedSlidersHorizontal));
  await tester.pumpAndSettle();
}

Future<void> _pumpPicker(
  WidgetTester tester,
  FlagFieldController controller,
) async {
  addTearDown(() async {
    await tester.pumpWidget(const SizedBox());
    controller.dispose();
  });
  await tester.pumpWidget(
    ShadApp(
      home: Scaffold(
        body: FoxyFlagPicker(
          controller: controller,
          title: '选择标志',
          flags: const [
            FlagItem(1, FoxyMessage.literal('标志一')),
            FlagItem(2, FoxyMessage.literal('标志二')),
            FlagItem(4, FoxyMessage.literal('标志三')),
          ],
        ),
      ),
    ),
  );
}
