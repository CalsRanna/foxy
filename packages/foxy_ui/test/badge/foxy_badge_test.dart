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

  testWidgets('FoxyBadge renders tinted, neutral, and outline variants', (
    tester,
  ) async {
    final colors = FoxyTheme.colorsFor(FoxyThemePreset.foxy, Brightness.light);
    await tester.pumpWidget(
      wrap(
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            FoxyBadge.tinted('未保存', color: colors.warningAccent, dot: true),
            const FoxyBadge.neutral('#100'),
            const FoxyBadge.outline('+3'),
          ],
        ),
      ),
    );

    expect(find.text('未保存'), findsOneWidget);
    expect(find.text('#100'), findsOneWidget);
    expect(find.text('+3'), findsOneWidget);

    final containers = tester
        .widgetList<Container>(
          find.descendant(
            of: find.byType(FoxyBadge),
            matching: find.byType(Container),
          ),
        )
        .where((c) => c.padding != null)
        .toList();
    expect(containers, hasLength(3));

    final tintedDec = containers[0].decoration! as BoxDecoration;
    expect(
      tintedDec.color,
      colors.warningAccent.withValues(alpha: FoxyTheme.alphaSubtle),
    );
    expect(tintedDec.borderRadius, BorderRadius.circular(FoxyTheme.radiusSm));

    final neutralDec = containers[1].decoration! as BoxDecoration;
    expect(neutralDec.color, colors.secondary);

    final outlineDec = containers[2].decoration! as BoxDecoration;
    expect(outlineDec.color, FoxyTheme.transparent);
    expect(outlineDec.border, isNotNull);
  });

  testWidgets('FoxyBadge supports regular and compact size tiers', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            FoxyBadge.neutral('标准'),
            FoxyBadge.neutral('紧凑', size: FoxyBadgeSize.compact),
          ],
        ),
      ),
    );

    final containers = tester
        .widgetList<Container>(
          find.descendant(
            of: find.byType(FoxyBadge),
            matching: find.byType(Container),
          ),
        )
        .where((c) => c.padding != null)
        .toList();
    expect(containers, hasLength(2));
    expect(containers[0].padding, FoxyBadge.defaultPadding);
    expect(containers[1].padding, FoxyBadge.compactPadding);
  });

  testWidgets('FoxyTheme configures Material dividerTheme with 1px border', (
    tester,
  ) async {
    final colors = FoxyTheme.colorsFor(FoxyThemePreset.foxy, Brightness.light);
    final materialTheme = FoxyTheme.buildMaterialTheme(FoxyTheme.light());
    expect(materialTheme.dividerTheme.space, 1);
    expect(materialTheme.dividerTheme.thickness, 1);
    expect(materialTheme.dividerTheme.color, colors.border);
  });
}
