import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  testWidgets('Long inline labels clamp to two lines with an ellipsis', (
    tester,
  ) async {
    const label = '很长的表单字段标签用于验证两行截断行为';
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: 400,
              child: FoxyFormItem(
                label: label,
                child: const SizedBox(height: 36),
              ),
            ),
          ),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
    final text = tester.widget<Text>(find.text(label));
    expect(text.maxLines, 2);
    expect(text.overflow, TextOverflow.ellipsis);
    final paragraph = tester.renderObject<RenderParagraph>(find.text(label));
    expect(paragraph.didExceedMaxLines, isTrue);
    expect(tester.getSize(find.text(label)).width, 80);
    expect(find.byType(Tooltip), findsNothing);
    expect(find.byType(ShadTooltip), findsNothing);
  });

  testWidgets('Long stacked labels clamp to two lines with an ellipsis', (
    tester,
  ) async {
    const label = '很长的表单字段标签用于验证窄布局下的两行截断以及溢出省略行为';
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: 150,
              child: FoxyFormItem(
                label: label,
                child: const SizedBox(height: 36),
              ),
            ),
          ),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
    final text = tester.widget<Text>(find.text(label));
    expect(text.maxLines, 2);
    expect(text.overflow, TextOverflow.ellipsis);
    final paragraph = tester.renderObject<RenderParagraph>(find.text(label));
    expect(paragraph.didExceedMaxLines, isTrue);
    expect(find.byType(Tooltip), findsNothing);
    expect(find.byType(ShadTooltip), findsNothing);
  });

  testWidgets('Long annotated labels clamp to two lines and keep help', (
    tester,
  ) async {
    const label = '很长的带说明的表单字段标签用于验证两行截断行为';
    const help = FoxyFormFieldHelp(
      title: '说明标题',
      column: 'Long_column',
      summary: '说明正文',
      details: [],
    );

    await tester.pumpWidget(
      ShadApp(
        theme: FoxyTheme.light(),
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: 400,
              child: FoxyFormHelpScope(
                resolve: (_, fieldKey) =>
                    fieldKey == 'Long_column' ? help : null,
                child: const FoxyFormItem(
                  label: label,
                  fieldKey: 'Long_column',
                  child: SizedBox(height: 36),
                ),
              ),
            ),
          ),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
    final text = tester.widget<Text>(find.text(label));
    expect(text.maxLines, 2);
    expect(text.overflow, TextOverflow.ellipsis);
    final paragraph = tester.renderObject<RenderParagraph>(find.text(label));
    expect(paragraph.didExceedMaxLines, isTrue);
    expect(find.byType(Tooltip), findsNothing);
    expect(find.byType(ShadTooltip), findsNothing);

    await tester.tap(find.text(label));
    await tester.pumpAndSettle();
    expect(find.text('说明正文'), findsOneWidget);
  });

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
