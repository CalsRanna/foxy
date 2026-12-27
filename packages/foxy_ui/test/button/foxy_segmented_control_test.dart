import 'dart:ui' show PointerDeviceKind;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  Widget wrap(Widget child, {bool disableAnimations = false}) {
    return MediaQuery(
      data: MediaQueryData(disableAnimations: disableAnimations),
      child: ShadApp(
        theme: FoxyTheme.light(),
        home: Scaffold(body: Center(child: child)),
      ),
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

  testWidgets(
    'FoxySegmentedControl ignores taps and shows forbidden cursor when disabled',
    (tester) async {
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

      final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
      addTearDown(gesture.removePointer);
      await gesture.addPointer(location: Offset.zero);
      await tester.pump();
      await gesture.moveTo(tester.getCenter(find.text('B')));
      await tester.pump();
      expect(
        RendererBinding.instance.mouseTracker.debugDeviceActiveCursor(1),
        SystemMouseCursors.forbidden,
      );

      await tester.tap(find.text('B'));
      await tester.pump();
      expect(selected, 'a');
    },
  );

  testWidgets(
    'FoxySegmentedControl snaps indicator immediately when reduced motion is enabled and animates otherwise',
    (tester) async {
      Widget buildControl({
        required ValueNotifier<String> selected,
        required bool disableAnimations,
      }) {
        return wrap(
          ValueListenableBuilder<String>(
            valueListenable: selected,
            builder: (_, current, _) => FoxySegmentedControl<String>(
              value: current,
              options: const [
                FoxySegmentedOption(value: 'a', label: '选项一'),
                FoxySegmentedOption(value: 'b', label: '选项二'),
                FoxySegmentedOption(value: 'c', label: '选项三'),
              ],
              onChanged: (next) => selected.value = next,
            ),
          ),
          disableAnimations: disableAnimations,
        );
      }

      // Reduced motion: indicator lands on the target segment immediately.
      final reduced = ValueNotifier('a');
      addTearDown(reduced.dispose);
      await tester.pumpWidget(
        buildControl(selected: reduced, disableAnimations: true),
      );
      await tester.pumpAndSettle();

      final targetRect = tester.getRect(find.text('选项三'));
      await tester.tap(find.text('选项三'));
      await tester.pump();
      final indicatorReduced = tester.getRect(
        find.byKey(const ValueKey('foxy-segmented-indicator')),
      );
      expect(
        indicatorReduced.center.dx,
        inInclusiveRange(targetRect.left, targetRect.right),
      );

      // Normal motion: indicator starts from previous segment before settling.
      final normal = ValueNotifier('a');
      addTearDown(normal.dispose);
      await tester.pumpWidget(
        buildControl(selected: normal, disableAnimations: false),
      );
      await tester.pumpAndSettle();

      final startIndicator = tester.getRect(
        find.byKey(const ValueKey('foxy-segmented-indicator')),
      );
      await tester.tap(find.text('选项三'));
      await tester.pump();
      final frame0Indicator = tester.getRect(
        find.byKey(const ValueKey('foxy-segmented-indicator')),
      );
      expect(frame0Indicator.left, closeTo(startIndicator.left, 0.5));
      await tester.pumpAndSettle();
      final settledIndicator = tester.getRect(
        find.byKey(const ValueKey('foxy-segmented-indicator')),
      );
      final targetRectNormal = tester.getRect(find.text('选项三'));
      expect(
        settledIndicator.center.dx,
        inInclusiveRange(targetRectNormal.left, targetRectNormal.right),
      );
    },
  );

  testWidgets(
    'FoxySegmentedControl supports keyboard activation once per press',
    (tester) async {
      final selections = <String>[];
      var current = 'a';
      await tester.pumpWidget(
        wrap(
          StatefulBuilder(
            builder: (_, setState) => FoxySegmentedControl<String>(
              value: current,
              options: const [
                FoxySegmentedOption(value: 'a', label: 'A'),
                FoxySegmentedOption(value: 'b', label: 'B'),
              ],
              onChanged: (next) {
                selections.add(next);
                setState(() => current = next);
              },
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();

      expect(selections, ['b']);
    },
  );
}
