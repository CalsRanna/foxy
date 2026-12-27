import 'dart:ui' show PointerDeviceKind;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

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

  testWidgets(
    'The indicator is clipped to the tab bar viewport at scroll boundaries',
    (tester) async {
      tester.view.physicalSize = const Size(400, 300);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: FoxyTab(
                tabs: [for (var i = 0; i < 15; i++) Text('标签 $i')],
                contents: [
                  for (var i = 0; i < 15; i++) SizedBox(key: ValueKey(i)),
                ],
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final clipFinder = find.byKey(const ValueKey('foxy-tab-indicator-clip'));
      expect(clipFinder, findsOneWidget);
      expect(tester.widget<ClipRect>(clipFinder), isA<ClipRect>());
      expect(
        find.descendant(
          of: clipFinder,
          matching: find.byKey(const ValueKey('foxy-tab-indicator')),
        ),
        findsOneWidget,
      );

      // ClipRect bounds match the scrollable viewport rather than extending
      // into outer padding when the selected tab scrolls off the left edge.
      final viewportRect = tester.getRect(find.byType(SingleChildScrollView));
      final clipRect = tester.getRect(clipFinder);
      expect(clipRect.left, viewportRect.left);
      expect(clipRect.right, viewportRect.right);

      await tester.drag(
        find.byType(SingleChildScrollView),
        const Offset(-600, 0),
      );
      await tester.pumpAndSettle();

      // Indicator moved past the left scroll edge while staying inside ClipRect.
      final indicatorRect = tester.getRect(
        find.byKey(const ValueKey('foxy-tab-indicator')),
      );
      expect(indicatorRect.right, lessThan(clipRect.left));
      expect(
        find.descendant(
          of: clipFinder,
          matching: find.byKey(const ValueKey('foxy-tab-indicator')),
        ),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'Disabling the active tab falls back to an enabled tab and scrolls it back into view',
    (tester) async {
      tester.view.physicalSize = const Size(400, 300);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final changed = <int>[];
      final key = GlobalKey<_FoxyDisabledTabsHarnessState>();

      await tester.pumpWidget(
        _FoxyDisabledTabsHarness(
          key: key,
          tabCount: 15,
          initialDisabled: const {0},
          onTabChanged: changed.add,
        ),
      );
      await tester.pumpAndSettle();

      // Initial tab 0 is disabled, so FoxyTab starts safely on tab 1.
      expect(find.byKey(const ValueKey('content-1')), findsOneWidget);
      expect(find.byKey(const ValueKey('content-0')), findsNothing);

      // Scroll to the far right and select tab 14.
      await tester.drag(
        find.byType(SingleChildScrollView),
        const Offset(-1200, 0),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('标签 14'));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('content-14')), findsOneWidget);

      // Disable the active tab 14 while tab 0 is still disabled -> falls back
      // to tab 1 and scrolls tab 1 back into the visible viewport.
      key.currentState!.setDisabled(const {0, 14});
      await tester.pumpAndSettle();

      expect(find.byKey(const ValueKey('content-1')), findsOneWidget);
      expect(changed.last, 1);

      final viewportRect = tester.getRect(find.byType(SingleChildScrollView));
      final fallbackLabelRect = tester.getRect(find.text('标签 1'));
      final indicatorRect = tester.getRect(
        find.byKey(const ValueKey('foxy-tab-indicator')),
      );
      expect(fallbackLabelRect.left, greaterThanOrEqualTo(viewportRect.left));
      expect(fallbackLabelRect.right, lessThanOrEqualTo(viewportRect.right));
      expect(
        indicatorRect.center.dx,
        inInclusiveRange(fallbackLabelRect.left, fallbackLabelRect.right),
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'Disabling all tabs stays safe and recovers cleanly when a tab is re-enabled',
    (tester) async {
      final changed = <int>[];
      final key = GlobalKey<_FoxyDisabledTabsHarnessState>();

      await tester.pumpWidget(
        _FoxyDisabledTabsHarness(
          key: key,
          tabCount: 3,
          initialDisabled: const {},
          onTabChanged: changed.add,
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('标签 2'));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('content-2')), findsOneWidget);

      // Disable every tab: no exception, indicator hidden, no visible content.
      key.currentState!.setDisabled(const {0, 1, 2});
      await tester.pumpAndSettle();

      expect(find.byKey(const ValueKey('foxy-tab-indicator')), findsNothing);
      expect(find.byKey(const ValueKey('content-0')), findsNothing);
      expect(find.byKey(const ValueKey('content-1')), findsNothing);
      expect(find.byKey(const ValueKey('content-2')), findsNothing);
      expect(tester.takeException(), isNull);

      // Tapping a disabled tab while all tabs are disabled does nothing.
      await tester.tap(find.text('标签 1'));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('foxy-tab-indicator')), findsNothing);

      // Re-enable tab 1: recovers cleanly to tab 1 with indicator aligned.
      key.currentState!.setDisabled(const {0, 2});
      await tester.pumpAndSettle();

      expect(find.byKey(const ValueKey('content-1')), findsOneWidget);
      expect(find.byKey(const ValueKey('foxy-tab-indicator')), findsOneWidget);
      expect(changed.last, 1);

      final labelRect = tester.getRect(find.text('标签 1'));
      final indicatorRect = tester.getRect(
        find.byKey(const ValueKey('foxy-tab-indicator')),
      );
      expect(
        indicatorRect.center.dx,
        inInclusiveRange(labelRect.left, labelRect.right),
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'FoxyTab snaps indicator immediately when reduced motion is enabled and animates otherwise',
    (tester) async {
      Widget buildHarness({required bool disableAnimations}) {
        return MediaQuery(
          data: MediaQueryData(disableAnimations: disableAnimations),
          child: MaterialApp(
            home: Scaffold(
              body: FoxyTab(
                tabs: const [Text('基础'), Text('扩展'), Text('高级')],
                contents: const [
                  SizedBox(key: ValueKey('tab-0')),
                  SizedBox(key: ValueKey('tab-1')),
                  SizedBox(key: ValueKey('tab-2')),
                ],
              ),
            ),
          ),
        );
      }

      // Reduced motion: indicator jumps to the target tab on the first frame.
      await tester.pumpWidget(buildHarness(disableAnimations: true));
      await tester.pumpAndSettle();

      final targetRectReduced = tester.getRect(find.text('高级'));
      await tester.tap(find.text('高级'));
      await tester.pump();
      final indicatorReduced = tester.getRect(
        find.byKey(const ValueKey('foxy-tab-indicator')),
      );
      expect(
        indicatorReduced.center.dx,
        inInclusiveRange(targetRectReduced.left, targetRectReduced.right),
      );

      // Normal motion: indicator starts animating instead of snapping on frame 0.
      await tester.pumpWidget(buildHarness(disableAnimations: false));
      await tester.pumpAndSettle();

      final startIndicator = tester.getRect(
        find.byKey(const ValueKey('foxy-tab-indicator')),
      );
      await tester.tap(find.text('基础'));
      await tester.pump();
      final firstFrameIndicator = tester.getRect(
        find.byKey(const ValueKey('foxy-tab-indicator')),
      );
      expect(firstFrameIndicator.left, closeTo(startIndicator.left, 0.5));
      await tester.pumpAndSettle();
      final finalIndicator = tester.getRect(
        find.byKey(const ValueKey('foxy-tab-indicator')),
      );
      final targetRectNormal = tester.getRect(find.text('基础'));
      expect(
        finalIndicator.center.dx,
        inInclusiveRange(targetRectNormal.left, targetRectNormal.right),
      );
    },
  );

  testWidgets('Disabled tab shows forbidden cursor on hover', (tester) async {
    await tester.pumpWidget(
      const _FoxyDisabledTabsHarness(tabCount: 2, initialDisabled: {1}),
    );
    await tester.pumpAndSettle();

    final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
    addTearDown(gesture.removePointer);
    await gesture.addPointer(location: Offset.zero);
    await tester.pump();
    await gesture.moveTo(tester.getCenter(find.text('标签 1')));
    await tester.pump();

    expect(
      RendererBinding.instance.mouseTracker.debugDeviceActiveCursor(1),
      SystemMouseCursors.forbidden,
    );
  });

  testWidgets(
    'Disabled tabs show per-index tooltip override or default disabledTooltip',
    (tester) async {
      await tester.pumpWidget(
        ShadApp(
          theme: FoxyTheme.light(),
          home: Scaffold(
            body: FoxyTab(
              tabs: const [Text('基本信息'), Text('附加属性'), Text('路径点')],
              contents: const [
                SizedBox.shrink(),
                SizedBox.shrink(),
                SizedBox.shrink(),
              ],
              disabledIndexes: const {1, 2},
              disabledTooltip: '请先保存基本信息',
              disabledTooltips: const {2: '请先在「附加属性」中配置路径编号'},
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
      addTearDown(gesture.removePointer);
      await gesture.addPointer(location: Offset.zero);
      await tester.pump();

      await gesture.moveTo(tester.getCenter(find.text('附加属性')));
      await tester.pumpAndSettle();
      expect(find.text('请先保存基本信息'), findsOneWidget);

      await gesture.moveTo(tester.getCenter(find.text('路径点')));
      await tester.pumpAndSettle();
      expect(find.text('请先在「附加属性」中配置路径编号'), findsOneWidget);

      await gesture.moveTo(tester.getCenter(find.text('基本信息')));
      await tester.pumpAndSettle();
      expect(find.text('请先保存基本信息'), findsNothing);
      expect(find.text('请先在「附加属性」中配置路径编号'), findsNothing);
    },
  );
}

class _FoxyDisabledTabsHarness extends StatefulWidget {
  final int tabCount;
  final Set<int> initialDisabled;
  final ValueChanged<int>? onTabChanged;

  const _FoxyDisabledTabsHarness({
    super.key,
    required this.tabCount,
    required this.initialDisabled,
    this.onTabChanged,
  });

  @override
  State<_FoxyDisabledTabsHarness> createState() =>
      _FoxyDisabledTabsHarnessState();
}

class _FoxyDisabledTabsHarnessState extends State<_FoxyDisabledTabsHarness> {
  late Set<int> _disabled = widget.initialDisabled;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: FoxyTab(
          tabs: [for (var i = 0; i < widget.tabCount; i++) Text('标签 $i')],
          contents: [
            for (var i = 0; i < widget.tabCount; i++)
              Center(key: ValueKey('content-$i'), child: Text('内容 $i')),
          ],
          disabledIndexes: _disabled,
          onTabChanged: widget.onTabChanged,
        ),
      ),
    );
  }

  void setDisabled(Set<int> next) {
    setState(() => _disabled = next);
  }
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
