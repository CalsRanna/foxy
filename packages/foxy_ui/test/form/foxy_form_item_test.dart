import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  for (final (description, label, valid) in [
    ('ignore whitespace between six Chinese characters', '一二三 四五六', true),
    ('reject seven Chinese characters', '一二三四五六七', false),
    ('allow twelve ASCII characters', '123456789012', true),
    ('reject thirteen ASCII characters', '1234567890123', false),
    ('allow full-width punctuation at the limit', '贴图（上臂）', true),
    ('count full-width punctuation as two units', '贴图 0（上臂）', false),
  ]) {
    testWidgets('Form labels $description', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: FoxyFormItem(label: label, child: const SizedBox()),
          ),
        ),
      );

      expect(tester.takeException(), valid ? isNull : isA<AssertionError>());
    });
  }

  testWidgets('Fields without semantics render no help popover', (
    tester,
  ) async {
    await tester.pumpWidget(
      ShadApp(
        theme: FoxyTheme.light(),
        home: Scaffold(
          body: FoxyFormHelpScope(
            resolve: (_, _) => null,
            child: const FoxyFormItem(label: '名称', child: SizedBox(height: 36)),
          ),
        ),
      ),
    );

    expect(find.byType(ShadPopover), findsNothing);
    await tester.tap(find.text('名称'));
    await tester.pumpAndSettle();
    expect(find.byType(ShadPopover), findsNothing);
  });

  testWidgets('Annotated field opens help popover on click and hover', (
    tester,
  ) async {
    const help = FoxyFormFieldHelp(
      title: '计时上限（秒）',
      column: 'Timer_time',
      summary: '特殊数值说明',
      details: [(key: '0', value: '不计时')],
    );

    await tester.pumpWidget(
      ShadApp(
        theme: FoxyTheme.light(),
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: 320,
              child: FoxyFormHelpScope(
                resolve: (_, fieldKey) =>
                    fieldKey == 'Timer_time' ? help : null,
                child: const FoxyFormItem(
                  label: '计时上限',
                  fieldKey: 'Timer_time',
                  child: SizedBox(height: 36),
                ),
              ),
            ),
          ),
        ),
      ),
    );

    expect(find.byType(ShadPopover), findsOneWidget);
    expect(find.text('不计时'), findsNothing);

    // Hover opens the popover after the short enter delay.
    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: Offset.zero);
    addTearDown(mouse.removePointer);
    await mouse.moveTo(tester.getCenter(find.text('计时上限')));
    await tester.pump(FoxyTheme.motionNormal);
    await tester.pumpAndSettle();
    expect(find.text('特殊数值说明'), findsOneWidget);
    expect(find.text('不计时'), findsOneWidget);

    // Moving away dismisses an unpinned hover popover.
    await mouse.moveTo(Offset.zero);
    await tester.pump(FoxyTheme.motionFast);
    await tester.pumpAndSettle();
    expect(find.text('不计时'), findsNothing);

    // Clicking pins the popover open; clicking again closes it.
    await tester.tap(find.text('计时上限'));
    await tester.pumpAndSettle();
    expect(find.text('不计时'), findsOneWidget);

    await tester.tap(find.text('计时上限'));
    await tester.pumpAndSettle();
    expect(find.text('不计时'), findsNothing);
  });
}
