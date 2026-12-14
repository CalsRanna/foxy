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
    'elastic indicator stretches toward the selected segment then settles',
    (tester) async {
      var current = 'a';
      await tester.pumpWidget(
        wrap(
          StatefulBuilder(
            builder: (context, setState) => FoxySegmentedControl<String>(
              value: current,
              options: const [
                FoxySegmentedOption(value: 'a', label: 'A'),
                FoxySegmentedOption(value: 'b', label: 'B'),
                FoxySegmentedOption(value: 'c', label: 'C'),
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

      final initial = indicatorRect();
      expect(initial.center.dx, closeTo(labelRect('A').center.dx, 0.1));
      expect(initial.width, closeTo(labelRect('A').width + 24, 0.1));

      await tester.tap(find.text('C'));
      await tester.pump();
      final start = indicatorRect();
      expect(start.center.dx, closeTo(initial.center.dx, 0.1));

      await tester.pump(const Duration(milliseconds: 110));
      final mid = indicatorRect();
      expect(mid.width, greaterThan(initial.width * 1.5));

      await tester.pump(const Duration(milliseconds: 300));
      final settled = indicatorRect();
      expect(settled.width, lessThan(mid.width));
      expect(settled.width, closeTo(labelRect('C').width + 24, 0.1));
      expect(settled.center.dx, closeTo(labelRect('C').center.dx, 0.1));

      await tester.tap(find.text('A'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 110));
      final backMid = indicatorRect();
      expect(backMid.width, greaterThan(settled.width * 1.5));

      await tester.pump(const Duration(milliseconds: 300));
      final backSettled = indicatorRect();
      expect(backSettled.width, closeTo(initial.width, 0.1));
      expect(backSettled.center.dx, closeTo(labelRect('A').center.dx, 0.1));
    },
  );
}
