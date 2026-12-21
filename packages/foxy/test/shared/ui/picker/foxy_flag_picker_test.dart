import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';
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

  testWidgets('Cancel discards the checkbox draft', (tester) async {
    final controller = FlagFieldController()..init(4);
    await _openPicker(tester, controller);

    await tester.tap(find.text('标志一'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('取消'));
    await tester.pumpAndSettle();

    expect(controller.collect(), 4);
  });

  testWidgets('Search filters flags by label and value', (tester) async {
    final controller = FlagFieldController()..init(5);
    await _openPicker(tester, controller);

    final table = find.byType(FoxyDataTable<FlagItem>);
    await tester.enterText(find.byType(EditableText).last, '标志三');
    await tester.tap(find.widgetWithText(ShadButton, '查询'));
    await tester.pumpAndSettle();
    expect(
      find.descendant(of: table, matching: find.text('标志一')),
      findsNothing,
    );
    expect(
      find.descendant(of: table, matching: find.text('标志三')),
      findsOneWidget,
    );

    await tester.enterText(find.byType(EditableText).last, '2');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pumpAndSettle();
    expect(
      find.descendant(of: table, matching: find.text('标志二')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: table, matching: find.text('标志三')),
      findsNothing,
    );

    await tester.enterText(find.byType(EditableText).last, '不存在的标志');
    await tester.tap(find.widgetWithText(ShadButton, '查询'));
    await tester.pumpAndSettle();
    expect(table, findsOneWidget);
    expect(find.text('无匹配标志'), findsOneWidget);

    await tester.tap(find.widgetWithText(ShadButton, '重置'));
    await tester.pumpAndSettle();
    expect(
      find.descendant(of: table, matching: find.text('标志一')),
      findsOneWidget,
    );
  });

  testWidgets(
    'Trigger matches plain ShadInput height and disables text selection',
    (tester) async {
      final controller = FlagFieldController()..init(5);
      addTearDown(() async {
        await tester.pumpWidget(const SizedBox());
        controller.dispose();
      });
      await tester.pumpWidget(
        ShadApp(
          home: Scaffold(
            body: Row(
              children: [
                const Expanded(child: ShadInput(key: ValueKey('plain-input'))),
                Expanded(
                  child: FoxyFlagPicker(
                    key: const ValueKey('flag-picker'),
                    controller: controller,
                    title: '选择标志',
                    flags: const [FlagItem(1, '标志一')],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final plainHeight = tester
          .getSize(find.byKey(const ValueKey('plain-input')))
          .height;
      final pickerHeight = tester
          .getSize(find.byKey(const ValueKey('flag-picker')))
          .height;
      expect(pickerHeight, plainHeight);

      final pickerInput = tester.widget<ShadInput>(
        find.descendant(
          of: find.byKey(const ValueKey('flag-picker')),
          matching: find.byType(ShadInput),
        ),
      );
      expect(pickerInput.enableInteractiveSelection, isFalse);
    },
  );

  testWidgets(
    'Dialog actions align in height and stay layout-safe in narrow windows',
    (tester) async {
      tester.view.physicalSize = const Size(500, 700);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final controller = FlagFieldController()..init(1);
      await _openPicker(tester, controller);
      expect(tester.takeException(), isNull);

      final selectAllHeight = tester
          .getSize(find.widgetWithText(ShadButton, '全选'))
          .height;
      final cancelHeight = tester
          .getSize(find.widgetWithText(ShadButton, '取消'))
          .height;
      expect(selectAllHeight, cancelHeight);
    },
  );
}

Future<void> _openPicker(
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
            FlagItem(1, '标志一'),
            FlagItem(2, '标志二'),
            FlagItem(4, '标志三'),
          ],
        ),
      ),
    ),
  );
  await tester.tap(find.byIcon(LucideIcons.settings2));
  await tester.pumpAndSettle();
}
