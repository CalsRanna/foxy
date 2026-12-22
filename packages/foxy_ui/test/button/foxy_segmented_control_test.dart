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
}
