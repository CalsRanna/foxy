import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy_ui/foxy_ui.dart';

void main() {
  testWidgets('A new tab can be selected after the tab list grows', (
    tester,
  ) async {
    await tester.pumpWidget(const _FoxyDynamicTabsHarness());
    await tester.pump();

    await tester.tap(find.text('加 tab'));
    await tester.pump();

    // The rebuilt tab state must index the new tab without going out of
    // range, and the fade animation must complete cleanly.
    await tester.tap(find.text('C'));
    await tester.pump(const Duration(milliseconds: 400));

    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'elastic indicator stretches toward the target tab then settles on it',
    (tester) async {
      await tester.pumpWidget(const _FoxyStaticTabsHarness());
      await tester.pump();

      Rect indicatorRect() =>
          tester.getRect(find.byKey(const ValueKey('foxy-tab-indicator')));
      Rect tabTextRect(String label) => tester.getRect(find.text(label));

      final initial = indicatorRect();
      expect(initial.center.dx, closeTo(tabTextRect('A').center.dx, 0.1));
      expect(initial.width, closeTo(tabTextRect('A').width + 24, 0.1));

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
      expect(settled.width, closeTo(tabTextRect('C').width + 24, 0.1));
      expect(settled.center.dx, closeTo(tabTextRect('C').center.dx, 0.1));

      await tester.tap(find.text('A'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 110));
      final backMid = indicatorRect();
      expect(backMid.width, greaterThan(settled.width * 1.5));

      await tester.pump(const Duration(milliseconds: 300));
      final backSettled = indicatorRect();
      expect(backSettled.width, closeTo(initial.width, 0.1));
      expect(backSettled.center.dx, closeTo(tabTextRect('A').center.dx, 0.1));
    },
  );

  testWidgets(
    'off-screen tabs are measured up front so indicator stays aligned',
    (tester) async {
      tester.view.physicalSize = const Size(400, 300);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: FoxyTab(
              tabs: [for (var i = 0; i < 15; i++) Text('标签 $i')],
              contents: [
                for (var i = 0; i < 15; i++) SizedBox(key: ValueKey(i)),
              ],
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final scrollable = find.byType(SingleChildScrollView);
      await tester.drag(scrollable, const Offset(-1000, 0));
      await tester.pumpAndSettle();

      await tester.tap(find.text('标签 14'));
      await tester.pumpAndSettle();

      final indicator = tester.getRect(
        find.byKey(const ValueKey('foxy-tab-indicator')),
      );
      final labelRect = tester.getRect(find.text('标签 14'));
      expect(indicator.width, closeTo(labelRect.width + 24, 0.5));
      expect(indicator.center.dx, closeTo(labelRect.center.dx, 0.5));
      expect(tester.takeException(), isNull);
    },
  );
}

/// Harness that grows the tab list at runtime, exercising FoxyTab's
/// didUpdateWidget tab-state rebuild.
class _FoxyDynamicTabsHarness extends StatefulWidget {
  const _FoxyDynamicTabsHarness();

  @override
  State<_FoxyDynamicTabsHarness> createState() =>
      _FoxyDynamicTabsHarnessState();
}

class _FoxyDynamicTabsHarnessState extends State<_FoxyDynamicTabsHarness> {
  var extraTab = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Column(
          children: [
            TextButton(
              onPressed: () => setState(() => extraTab = true),
              child: const Text('加 tab'),
            ),
            Expanded(
              child: FoxyTab(
                tabs: [
                  const Text('A'),
                  const Text('B'),
                  if (extraTab) const Text('C'),
                ],
                contents: [
                  const SizedBox(key: ValueKey('a')),
                  const SizedBox(key: ValueKey('b')),
                  if (extraTab) const SizedBox(key: ValueKey('c')),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Harness with three fixed tabs for exercising the elastic indicator.
class _FoxyStaticTabsHarness extends StatelessWidget {
  const _FoxyStaticTabsHarness();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: FoxyTab(
          tabs: const [Text('A'), Text('B'), Text('C')],
          contents: const [
            SizedBox(key: ValueKey('a')),
            SizedBox(key: ValueKey('b')),
            SizedBox(key: ValueKey('c')),
          ],
        ),
      ),
    );
  }
}
