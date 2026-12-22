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

    await tester.tap(find.text('C'));
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('c')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('The indicator follows the selected tab after scrolling', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 300);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: FoxyTab(
            tabs: [for (var i = 0; i < 15; i++) Text('标签 $i')],
            contents: [for (var i = 0; i < 15; i++) SizedBox(key: ValueKey(i))],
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
    final label = tester.getRect(find.text('标签 14'));
    expect(indicator.center.dx, inInclusiveRange(label.left, label.right));
    expect(tester.takeException(), isNull);
  });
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
