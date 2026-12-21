import 'dart:ui' show PointerDeviceKind;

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

  testWidgets('FoxyIconButton maps size tiers to theme dimensions and icons', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            FoxyIconButton.ghost(
              icon: LucideIcons.x,
              size: FoxyIconButtonSize.xs,
              onPressed: () {},
            ),
            FoxyIconButton.outline(
              icon: LucideIcons.copy,
              size: FoxyIconButtonSize.sm,
              onPressed: () {},
            ),
            FoxyIconButton.primary(
              icon: LucideIcons.arrowUp,
              size: FoxyIconButtonSize.md,
              onPressed: () {},
            ),
          ],
        ),
      ),
    );

    final buttons = tester.widgetList<ShadButton>(find.byType(ShadButton));
    expect(
      buttons.map((b) => (b.width, b.height, b.variant)).toList(),
      equals([
        (
          FoxyTheme.buttonSizeXs,
          FoxyTheme.buttonSizeXs,
          ShadButtonVariant.ghost,
        ),
        (
          FoxyTheme.buttonSizeSm,
          FoxyTheme.buttonSizeSm,
          ShadButtonVariant.outline,
        ),
        (
          FoxyTheme.buttonSizeMd,
          FoxyTheme.buttonSizeMd,
          ShadButtonVariant.primary,
        ),
      ]),
    );

    final icons = tester.widgetList<Icon>(find.byType(Icon));
    expect(
      icons.map((i) => i.size).toList(),
      equals([
        FoxyTheme.iconSizeSm,
        FoxyTheme.iconSizeSm,
        FoxyTheme.iconSizeMd,
      ]),
    );
  });

  testWidgets('FoxyIconButton respects enabled and wires tooltip semantics', (
    tester,
  ) async {
    var tapped = 0;
    await tester.pumpWidget(
      wrap(
        FoxyIconButton.ghost(
          icon: LucideIcons.trash,
          size: FoxyIconButtonSize.sm,
          tooltip: '删除',
          enabled: false,
          onPressed: () => tapped++,
        ),
      ),
    );

    expect(find.byType(ShadTooltip), findsOneWidget);
    final icon = tester.widget<Icon>(find.byType(Icon));
    expect(icon.semanticLabel, '删除');

    await tester.tap(find.byType(ShadButton));
    await tester.pump();
    expect(tapped, 0);

    final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
    addTearDown(gesture.removePointer);
    await gesture.addPointer(location: Offset.zero);
    await tester.pump();
    await gesture.moveTo(tester.getCenter(find.byType(FoxyIconButton)));
    await tester.pumpAndSettle();
    expect(find.text('删除'), findsOneWidget);
  });

  testWidgets(
    'FoxyTheme sets neutral foreground on ghost and outline buttons',
    (tester) async {
      final lightTheme = FoxyTheme.light();
      final lightColors = FoxyTheme.colorsFor(
        FoxyThemePreset.foxy,
        Brightness.light,
      );
      expect(
        lightTheme.ghostButtonTheme.foregroundColor,
        lightColors.foreground,
      );
      expect(
        lightTheme.outlineButtonTheme.foregroundColor,
        lightColors.foreground,
      );
      expect(
        lightTheme.ghostButtonTheme.hoverBackgroundColor,
        lightColors.accent,
      );
      expect(
        lightTheme.outlineButtonTheme.hoverBackgroundColor,
        lightColors.accent,
      );
    },
  );
}
