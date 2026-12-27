import 'dart:ui' show PointerDeviceKind;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  Widget wrap(Widget child) {
    return ShadApp(
      theme: FoxyTheme.light(),
      home: Scaffold(body: Center(child: child)),
    );
  }

  testWidgets('FoxyIconButton respects enabled and wires tooltip semantics', (
    tester,
  ) async {
    var tapped = 0;
    await tester.pumpWidget(
      wrap(
        FoxyIconButton.ghost(
          icon: HugeIcons.strokeRoundedDelete02,
          size: FoxyIconButtonSize.sm,
          tooltip: '删除',
          enabled: false,
          onPressed: () => tapped++,
        ),
      ),
    );

    final icon = tester.widget<Icon>(find.byType(Icon));
    expect(icon.semanticLabel, '删除');
    expect(icon.weight, isNull);
    expect(IconTheme.of(tester.element(find.byType(Icon))).weight, 400);

    await tester.tap(find.byType(FoxyIconButton));
    await tester.pump();
    expect(tapped, 0);

    final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
    addTearDown(gesture.removePointer);
    await gesture.addPointer(location: Offset.zero);
    await tester.pump();
    await gesture.moveTo(tester.getCenter(find.byType(FoxyIconButton)));
    await tester.pumpAndSettle();
    expect(
      RendererBinding.instance.mouseTracker.debugDeviceActiveCursor(1),
      SystemMouseCursors.forbidden,
    );
    expect(find.text('删除'), findsOneWidget);
  });

  testWidgets(
    'FoxyIconButton without tooltip uses forbidden cursor when disabled',
    (tester) async {
      await tester.pumpWidget(
        wrap(
          FoxyIconButton.outline(
            icon: HugeIcons.strokeRoundedCopy01,
            enabled: false,
            onPressed: () {},
          ),
        ),
      );

      final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
      addTearDown(gesture.removePointer);
      await gesture.addPointer(location: Offset.zero);
      await tester.pump();
      await gesture.moveTo(tester.getCenter(find.byType(FoxyIconButton)));
      await tester.pump();
      expect(
        RendererBinding.instance.mouseTracker.debugDeviceActiveCursor(1),
        SystemMouseCursors.forbidden,
      );
    },
  );
}
