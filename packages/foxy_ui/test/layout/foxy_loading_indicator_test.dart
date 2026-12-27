import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy_ui/foxy_ui.dart';

void main() {
  testWidgets('FoxyLoadingIndicator uses default and custom square sizes', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Row(
            children: [
              FoxyLoadingIndicator(key: ValueKey('default')),
              FoxyLoadingIndicator(
                key: ValueKey('compact'),
                size: FoxyTheme.iconSizeSm,
              ),
              FoxyLoadingIndicator(key: ValueKey('large'), size: 28),
            ],
          ),
        ),
      ),
    );

    expect(
      tester.getSize(find.byKey(const ValueKey('default'))),
      const Size.square(24),
    );
    expect(
      tester.getSize(find.byKey(const ValueKey('compact'))),
      const Size.square(FoxyTheme.iconSizeSm),
    );
    expect(
      tester.getSize(find.byKey(const ValueKey('large'))),
      const Size.square(28),
    );
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('default')),
        matching: find.byType(RepaintBoundary),
      ),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'FoxyLoadingIndicator animates continuously and disposes cleanly',
    (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: FoxyTheme.buildMaterialTheme(
            FoxyTheme.light(preset: FoxyThemePreset.dalaran),
            preset: FoxyThemePreset.dalaran,
          ),
          home: const Scaffold(body: Center(child: FoxyLoadingIndicator())),
        ),
      );

      await tester.pump(const Duration(milliseconds: 300));
      await tester.pump(const Duration(milliseconds: 900));
      await tester.pump(const Duration(milliseconds: 1200));

      // Unmounting must stop and dispose the internal AnimationController.
      await tester.pumpWidget(const MaterialApp(home: SizedBox.shrink()));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('FoxyLoadingIndicator simplifies compact sizes to four circles', (
    tester,
  ) async {
    final primary = FoxyTheme.colorsFor(
      FoxyThemePreset.foxy,
      Brightness.light,
    ).primary;

    await tester.pumpWidget(
      MaterialApp(
        theme: FoxyTheme.buildMaterialTheme(
          FoxyTheme.light(preset: FoxyThemePreset.foxy),
          preset: FoxyThemePreset.foxy,
        ),
        home: const MediaQuery(
          data: MediaQueryData(disableAnimations: true),
          child: Scaffold(
            body: Row(
              children: [
                FoxyLoadingIndicator(
                  key: ValueKey('compact'),
                  size: FoxyTheme.iconSizeSm,
                ),
                FoxyLoadingIndicator(key: ValueKey('standard'), size: 24),
              ],
            ),
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(
      find.byKey(const ValueKey('compact')),
      paints
        ..circle(color: primary)
        ..circle(color: primary.withValues(alpha: FoxyTheme.alphaStrong))
        ..circle(color: primary.withValues(alpha: FoxyTheme.alphaMuted))
        ..circle(color: primary.withValues(alpha: FoxyTheme.alphaSubtle)),
    );
    expect(
      find.byKey(const ValueKey('standard')),
      paints
        ..path(color: primary)
        ..path(color: primary.withValues(alpha: FoxyTheme.alphaStrong))
        ..path(color: primary.withValues(alpha: FoxyTheme.alphaMuted))
        ..path(color: primary.withValues(alpha: FoxyTheme.alphaSubtle)),
    );
  });

  testWidgets(
    'FoxyLoadingIndicator respects explicit color and ProgressIndicatorTheme',
    (tester) async {
      final dalaranColors = FoxyTheme.colorsFor(
        FoxyThemePreset.dalaran,
        Brightness.dark,
      );
      final stormwindColors = FoxyTheme.colorsFor(
        FoxyThemePreset.stormwind,
        Brightness.light,
      );

      await tester.pumpWidget(
        MaterialApp(
          theme: FoxyTheme.buildMaterialTheme(
            FoxyTheme.dark(preset: FoxyThemePreset.dalaran),
            preset: FoxyThemePreset.dalaran,
          ),
          home: MediaQuery(
            data: const MediaQueryData(disableAnimations: true),
            child: Scaffold(
              body: Column(
                children: [
                  const FoxyLoadingIndicator(key: ValueKey('theme-primary')),
                  ProgressIndicatorTheme(
                    data: ProgressIndicatorThemeData(
                      color: stormwindColors.primary,
                    ),
                    child: const FoxyLoadingIndicator(
                      key: ValueKey('progress-theme'),
                    ),
                  ),
                  ProgressIndicatorTheme(
                    data: ProgressIndicatorThemeData(
                      color: stormwindColors.primary,
                    ),
                    child: FoxyLoadingIndicator(
                      key: ValueKey('explicit-color'),
                      color: dalaranColors.foreground,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(
        find.byKey(const ValueKey('theme-primary')),
        paints..path(color: dalaranColors.primary),
      );
      expect(
        find.byKey(const ValueKey('progress-theme')),
        paints..path(color: stormwindColors.primary),
      );
      expect(
        find.byKey(const ValueKey('explicit-color')),
        paints..path(color: dalaranColors.foreground),
      );
    },
  );
}
