import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  Widget wrap(Widget child) {
    return ShadApp(
      theme: FoxyTheme.light(),
      home: Scaffold(body: Center(child: child)),
    );
  }

  testWidgets('FoxySegmentedControl selects tapped option', (tester) async {
    String? current;
    await tester.pumpWidget(
      wrap(
        StatefulBuilder(
          builder: (context, setState) => FoxySegmentedControl<String?>(
            value: current,
            options: const [
              FoxySegmentedOption(value: null, label: '全部'),
              FoxySegmentedOption(value: 'database', label: '世界库'),
              FoxySegmentedOption(value: 'dbc', label: 'DBC'),
            ],
            onChanged: (next) => setState(() => current = next),
          ),
        ),
      ),
    );

    await tester.tap(find.text('DBC'));
    await tester.pump();
    expect(current, 'dbc');

    await tester.tap(find.text('全部'));
    await tester.pump();
    expect(current, isNull);
  });

  testWidgets('FoxySegmentedControl ignores taps when disabled', (
    tester,
  ) async {
    var selected = 'a';
    await tester.pumpWidget(
      wrap(
        FoxySegmentedControl<String>(
          value: selected,
          enabled: false,
          options: const [
            FoxySegmentedOption(value: 'a', label: 'A'),
            FoxySegmentedOption(value: 'b', label: 'B'),
          ],
          onChanged: (next) => selected = next,
        ),
      ),
    );

    await tester.tap(find.text('B'));
    await tester.pump();
    expect(selected, 'a');
  });

  testWidgets(
    'indicator slides smoothly and interpolates width between segments',
    (tester) async {
      var current = 'a';
      await tester.pumpWidget(
        wrap(
          StatefulBuilder(
            builder: (context, setState) => FoxySegmentedControl<String>(
              value: current,
              options: const [
                FoxySegmentedOption(value: 'a', label: 'A'),
                FoxySegmentedOption(value: 'b', label: 'BB'),
                FoxySegmentedOption(value: 'c', label: 'CCC'),
              ],
              onChanged: (next) => setState(() => current = next),
            ),
          ),
        ),
      );
      await tester.pump();

      Rect indicatorRect() => tester.getRect(
        find.byKey(const ValueKey('foxy-segmented-indicator')),
      );
      Rect labelRect(String label) => tester.getRect(find.text(label));
      double labelWidth(String label) => labelRect(label).width + 24;

      final initial = indicatorRect();
      expect(initial.center.dx, closeTo(labelRect('A').center.dx, 0.1));
      expect(initial.width, closeTo(labelWidth('A'), 0.1));

      await tester.tap(find.text('CCC'));
      await tester.pump();
      final start = indicatorRect();
      expect(start.center.dx, closeTo(initial.center.dx, 0.1));

      await tester.pump(const Duration(milliseconds: 100));
      final mid = indicatorRect();
      expect(mid.width, greaterThan(initial.width));
      expect(mid.width, lessThan(labelWidth('CCC') + 0.1));
      expect(mid.left, greaterThan(initial.left));
      expect(mid.left, lessThan(labelRect('CCC').left - 12 + 0.1));

      await tester.pump(const Duration(milliseconds: 200));
      final settled = indicatorRect();
      expect(settled.width, closeTo(labelWidth('CCC'), 0.1));
      expect(settled.center.dx, closeTo(labelRect('CCC').center.dx, 0.1));

      await tester.tap(find.text('A'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      final backMid = indicatorRect();
      expect(backMid.width, lessThan(settled.width));
      expect(backMid.width, greaterThan(initial.width - 0.1));
      expect(backMid.left, lessThan(settled.left));
      expect(backMid.left, greaterThan(initial.left - 0.1));

      await tester.pump(const Duration(milliseconds: 200));
      final backSettled = indicatorRect();
      expect(backSettled.width, closeTo(initial.width, 0.1));
      expect(backSettled.center.dx, closeTo(labelRect('A').center.dx, 0.1));
    },
  );
}
