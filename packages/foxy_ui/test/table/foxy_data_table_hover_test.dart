import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  Widget buildTable({bool disableAnimations = false}) {
    final table = FoxyDataTable<int>(
      shrinkWrap: true,
      rows: const [0, 1, 2],
      columns: [
        FoxyTableColumn.fixed(
          label: '编号',
          width: 120,
          cell: (_, value) => Text('行$value'),
        ),
      ],
    );
    return ShadApp(
      home: Scaffold(
        body: Align(
          alignment: Alignment.topLeft,
          child: SizedBox(
            width: 240,
            child: disableAnimations
                ? Builder(
                    builder: (context) => MediaQuery(
                      data: MediaQuery.of(context)
                          .copyWith(disableAnimations: true),
                      child: table,
                    ),
                  )
                : table,
          ),
        ),
      ),
    );
  }

  /// Highlight opacity currently painted for [tableRow] (header is row 0).
  double hoverAlpha(WidgetTester tester, int tableRow) {
    final table = tester.widget<ShadTable>(find.byType(ShadTable));
    final color = table.rowSpanBackgroundDecoration!(tableRow)?.color;
    return color?.a ?? 0;
  }

  testWidgets('row hover highlight fades in and out', (tester) async {
    await tester.pumpWidget(buildTable());

    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: const Offset(600, 400));
    addTearDown(mouse.removePointer);

    // Data row 1 is table row 2 because the header occupies row 0.
    await mouse.moveTo(tester.getCenter(find.text('行1')));
    await tester.pump();
    expect(hoverAlpha(tester, 2), 0);

    await tester.pump(const Duration(milliseconds: 60));
    final fadingIn = hoverAlpha(tester, 2);
    expect(fadingIn, greaterThan(0));
    expect(fadingIn, lessThan(FoxyTheme.alphaStrong));

    await tester.pump(const Duration(milliseconds: 60));
    expect(hoverAlpha(tester, 2), closeTo(FoxyTheme.alphaStrong, 0.001));

    await mouse.moveTo(const Offset(600, 400));
    await tester.pump();
    expect(hoverAlpha(tester, 2), closeTo(FoxyTheme.alphaStrong, 0.001));

    await tester.pump(const Duration(milliseconds: 60));
    final fadingOut = hoverAlpha(tester, 2);
    expect(fadingOut, greaterThan(0));
    expect(fadingOut, lessThan(FoxyTheme.alphaStrong));

    await tester.pump(const Duration(milliseconds: 60));
    expect(hoverAlpha(tester, 2), 0);
  });

  testWidgets('hover highlight cross-fades between rows', (tester) async {
    await tester.pumpWidget(buildTable());

    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: const Offset(600, 400));
    addTearDown(mouse.removePointer);

    await mouse.moveTo(tester.getCenter(find.text('行0')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 120));
    expect(hoverAlpha(tester, 1), closeTo(FoxyTheme.alphaStrong, 0.001));

    await mouse.moveTo(tester.getCenter(find.text('行1')));
    await tester.pump();
    expect(hoverAlpha(tester, 1), closeTo(FoxyTheme.alphaStrong, 0.001));
    expect(hoverAlpha(tester, 2), 0);

    await tester.pump(const Duration(milliseconds: 60));
    final outgoing = hoverAlpha(tester, 1);
    final incoming = hoverAlpha(tester, 2);
    expect(outgoing, greaterThan(0));
    expect(outgoing, lessThan(FoxyTheme.alphaStrong));
    expect(incoming, greaterThan(0));
    expect(incoming, lessThan(FoxyTheme.alphaStrong));

    await tester.pump(const Duration(milliseconds: 60));
    expect(hoverAlpha(tester, 1), 0);
    expect(hoverAlpha(tester, 2), closeTo(FoxyTheme.alphaStrong, 0.001));
  });

  testWidgets('skips the hover fade when animations are disabled', (
    tester,
  ) async {
    await tester.pumpWidget(buildTable(disableAnimations: true));

    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: const Offset(600, 400));
    addTearDown(mouse.removePointer);

    await mouse.moveTo(tester.getCenter(find.text('行0')));
    await tester.pump();
    expect(hoverAlpha(tester, 1), closeTo(FoxyTheme.alphaStrong, 0.001));
  });
}
