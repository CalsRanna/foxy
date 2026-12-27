import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  group('Orgrimmar primary and destructive separation', () {
    test('keeps Orgrimmar primary and destructive tokens clearly separated in light and dark modes', () {
      for (final brightness in Brightness.values) {
        final colors = FoxyTheme.colorsFor(
          FoxyThemePreset.orgrimmar,
          brightness,
        );
        expect(
          _deltaE(colors.primary, colors.destructive),
          greaterThanOrEqualTo(25.0),
          reason:
              'Orgrimmar $brightness primary and destructive tokens must stay perceptually distinct',
        );
        expect(
          _contrastRatio(colors.primary, colors.card),
          greaterThanOrEqualTo(4.5),
          reason: 'Orgrimmar $brightness primary on card contrast',
        );
        expect(
          _contrastRatio(colors.primaryForeground, colors.primary),
          greaterThanOrEqualTo(4.5),
          reason: 'Orgrimmar $brightness primary foreground contrast',
        );
        expect(
          _contrastRatio(colors.destructive, colors.card),
          greaterThanOrEqualTo(4.5),
          reason: 'Orgrimmar $brightness destructive on card contrast',
        );
        expect(
          _contrastRatio(colors.destructiveForeground, colors.destructive),
          greaterThanOrEqualTo(4.5),
          reason: 'Orgrimmar $brightness destructive foreground contrast',
        );
      }
    });

    test('gives Orgrimmar destructive buttons distinct accessible surfaces while preserving other presets', () {
      for (final brightness in Brightness.values) {
        final orgrimmarTheme = brightness == Brightness.dark
            ? FoxyTheme.dark(preset: FoxyThemePreset.orgrimmar)
            : FoxyTheme.light(preset: FoxyThemePreset.orgrimmar);
        final primaryBtn = orgrimmarTheme.primaryButtonTheme;
        final destructiveBtn = orgrimmarTheme.destructiveButtonTheme;
        final card = orgrimmarTheme.colorScheme.card;

        final primaryBg = primaryBtn.backgroundColor!;
        final destructiveBg = destructiveBtn.backgroundColor!;
        final destructiveHoverBg = destructiveBtn.hoverBackgroundColor!;
        final destructiveFg = destructiveBtn.foregroundColor!;
        final destructiveHoverFg = destructiveBtn.hoverForegroundColor!;
        final destructiveBorder = destructiveBtn.decoration?.border;

        expect(
          _deltaE(primaryBg, destructiveBg),
          greaterThanOrEqualTo(30.0),
          reason:
              'Orgrimmar $brightness primary and destructive button fills must be clearly distinguishable',
        );
        expect(
          destructiveFg,
          isNot(primaryBtn.foregroundColor),
          reason:
              'Orgrimmar $brightness destructive button foreground polarity should differ from primary button',
        );
        expect(
          destructiveBorder?.top?.width,
          1.0,
          reason:
              'Orgrimmar $brightness destructive button should carry a danger border',
        );
        expect(
          destructiveBorder?.top?.color,
          orgrimmarTheme.colorScheme.destructive,
        );
        expect(
          _contrastRatio(destructiveFg, destructiveBg),
          greaterThanOrEqualTo(4.5),
          reason:
              'Orgrimmar $brightness destructive button resting text contrast',
        );
        expect(
          _contrastRatio(destructiveHoverFg, destructiveHoverBg),
          greaterThanOrEqualTo(4.5),
          reason:
              'Orgrimmar $brightness destructive button hover text contrast',
        );
        expect(
          _contrastRatio(destructiveBorder!.top!.color!, card),
          greaterThanOrEqualTo(4.5),
          reason:
              'Orgrimmar $brightness destructive button border contrast against card',
        );
      }

      for (final preset in FoxyThemePreset.values.where(
        (p) => p != FoxyThemePreset.orgrimmar,
      )) {
        final lightTheme = FoxyTheme.light(preset: preset);
        expect(
          lightTheme.primaryButtonTheme.backgroundColor,
          lightTheme.colorScheme.primary,
          reason: '${preset.name} light keeps default solid primary fill',
        );
        expect(
          lightTheme.primaryButtonTheme.foregroundColor,
          lightTheme.colorScheme.primaryForeground,
          reason: '${preset.name} light keeps default primary foreground',
        );
        expect(
          lightTheme.destructiveButtonTheme.backgroundColor,
          lightTheme.colorScheme.destructive,
          reason: '${preset.name} light keeps default solid destructive fill',
        );
        expect(
          lightTheme.destructiveButtonTheme.foregroundColor,
          lightTheme.colorScheme.destructiveForeground,
          reason: '${preset.name} light keeps default destructive foreground',
        );
      }
    });

    test('gives all dark presets accessible deep-fill white-text primary and destructive buttons', () {
      const white = Color(0xFFFFFFFF);
      for (final preset in FoxyThemePreset.values) {
        final theme = FoxyTheme.dark(preset: preset);
        final card = theme.colorScheme.card;
        final primaryBtn = theme.primaryButtonTheme;
        final primaryBg = primaryBtn.backgroundColor!;
        final primaryHoverBg = primaryBtn.hoverBackgroundColor!;
        final primaryFg = primaryBtn.foregroundColor!;
        final primaryHoverFg = primaryBtn.hoverForegroundColor!;

        expect(
          primaryFg,
          white,
          reason: '${preset.name} dark primary button uses white foreground',
        );
        expect(
          primaryHoverFg,
          white,
          reason:
              '${preset.name} dark primary button keeps white foreground on hover',
        );
        expect(
          _contrastRatio(primaryFg, primaryBg),
          greaterThanOrEqualTo(4.5),
          reason: '${preset.name} dark primary button resting text contrast',
        );
        expect(
          _contrastRatio(primaryHoverFg, primaryHoverBg),
          greaterThanOrEqualTo(4.5),
          reason: '${preset.name} dark primary button hover text contrast',
        );
        expect(
          _contrastRatio(primaryBg, card),
          greaterThanOrEqualTo(3.0),
          reason: '${preset.name} dark primary button fill contrast on card',
        );
        expect(
          primaryHoverBg.computeLuminance(),
          greaterThan(primaryBg.computeLuminance()),
          reason: '${preset.name} dark primary button brightens on hover',
        );

        if (preset == FoxyThemePreset.orgrimmar) continue;

        final destructiveBtn = theme.destructiveButtonTheme;
        final destructiveBg = destructiveBtn.backgroundColor!;
        final destructiveHoverBg = destructiveBtn.hoverBackgroundColor!;
        final destructiveFg = destructiveBtn.foregroundColor!;
        final destructiveHoverFg = destructiveBtn.hoverForegroundColor!;

        expect(
          destructiveFg,
          white,
          reason:
              '${preset.name} dark destructive button uses white foreground',
        );
        expect(
          destructiveHoverFg,
          white,
          reason:
              '${preset.name} dark destructive button keeps white foreground on hover',
        );
        expect(
          _contrastRatio(destructiveFg, destructiveBg),
          greaterThanOrEqualTo(4.5),
          reason:
              '${preset.name} dark destructive button resting text contrast',
        );
        expect(
          _contrastRatio(destructiveHoverFg, destructiveHoverBg),
          greaterThanOrEqualTo(4.5),
          reason: '${preset.name} dark destructive button hover text contrast',
        );
        expect(
          _contrastRatio(destructiveBg, card),
          greaterThanOrEqualTo(3.0),
          reason:
              '${preset.name} dark destructive button fill contrast on card',
        );
        expect(
          destructiveHoverBg.computeLuminance(),
          greaterThan(destructiveBg.computeLuminance()),
          reason: '${preset.name} dark destructive button brightens on hover',
        );
      }
    });

    testWidgets(
      'renders distinct primary and destructive buttons side by side in Orgrimmar dialogs',
      (tester) async {
        for (final brightness in Brightness.values) {
          final shadTheme = brightness == Brightness.dark
              ? FoxyTheme.dark(preset: FoxyThemePreset.orgrimmar)
              : FoxyTheme.light(preset: FoxyThemePreset.orgrimmar);
          final materialTheme = FoxyTheme.buildMaterialTheme(
            shadTheme,
            preset: FoxyThemePreset.orgrimmar,
          );

          await tester.pumpWidget(
            ShadTheme(
              data: shadTheme,
              child: Theme(
                data: materialTheme,
                child: Directionality(
                  textDirection: TextDirection.ltr,
                  child: Row(
                    children: [
                      ShadButton(onPressed: () {}, child: const Text('Save')),
                      ShadButton.destructive(
                        onPressed: () {},
                        child: const Text('Delete'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );

          final themeInTree = ShadTheme.of(tester.element(find.text('Delete')));
          expect(
            themeInTree.primaryButtonTheme.backgroundColor,
            isNot(themeInTree.destructiveButtonTheme.backgroundColor),
          );
          expect(
            themeInTree.destructiveButtonTheme.decoration?.border?.top?.color,
            FoxyTheme.colorsFor(
              FoxyThemePreset.orgrimmar,
              brightness,
            ).destructive,
          );
        }
      },
    );
  });

  group('Item quality text contrast and differentiation', () {
    test('meets WCAG AA 4.5:1 across card, hover row, and selected row for all presets and qualities', () {
      const qualityTiers = [0, 1, 2, 3, 4, 5, 6, 7];

      for (final brightness in Brightness.values) {
        for (final preset in FoxyThemePreset.values) {
          final colors = FoxyTheme.colorsFor(preset, brightness);
          final cardBg = colors.card;
          final hoverBg = Color.alphaBlend(
            colors.accent.withValues(alpha: FoxyTheme.alphaStrong),
            colors.card,
          );
          final selectedBg = Color.alphaBlend(
            colors.primary.withValues(alpha: FoxyTheme.alphaSubtle),
            colors.card,
          );

          for (final quality in qualityTiers) {
            final ink = colors.itemQuality(quality);
            expect(
              _contrastRatio(ink, cardBg),
              greaterThanOrEqualTo(4.5),
              reason:
                  '${preset.name} $brightness quality $quality on card/normal row',
            );
            expect(
              _contrastRatio(ink, hoverBg),
              greaterThanOrEqualTo(4.5),
              reason:
                  '${preset.name} $brightness quality $quality on hovered row',
            );
            expect(
              _contrastRatio(ink, selectedBg),
              greaterThanOrEqualTo(4.5),
              reason:
                  '${preset.name} $brightness quality $quality on selected row',
            );
          }
        }
      }
    });

    test('preserves distinct colors across all rarity tiers in light and dark modes', () {
      const qualityTiers = [0, 1, 2, 3, 4, 5, 6, 7];

      for (final brightness in Brightness.values) {
        final colors = FoxyTheme.colorsFor(FoxyThemePreset.foxy, brightness);
        final resolved = qualityTiers.map(colors.itemQuality).toList();
        expect(
          resolved.toSet(),
          hasLength(qualityTiers.length),
          reason: 'All 8 quality tiers must stay unique in $brightness mode',
        );
        expect(colors.itemQuality(1), colors.foreground);
        expect(colors.itemQuality(99), colors.foreground);
        // Legendary (5) vs Artifact (6) and Rare (3) vs Heirloom (7) must
        // stay visually distinguishable.
        expect(
          _deltaE(colors.itemQuality(5), colors.itemQuality(6)),
          greaterThanOrEqualTo(30.0),
          reason: 'Legendary vs Artifact separation in $brightness mode',
        );
        expect(
          _deltaE(colors.itemQuality(3), colors.itemQuality(7)),
          greaterThanOrEqualTo(25.0),
          reason: 'Rare vs Heirloom separation in $brightness mode',
        );
      }
    });
  });
}

double _contrastRatio(Color a, Color b) {
  final l1 = a.computeLuminance();
  final l2 = b.computeLuminance();
  final lighter = l1 > l2 ? l1 : l2;
  final darker = l1 > l2 ? l2 : l1;
  return (lighter + 0.05) / (darker + 0.05);
}

double _deltaE(Color a, Color b) {
  final (l1, a1, b1) = _toLab(a);
  final (l2, a2, b2) = _toLab(b);
  final dl = l1 - l2;
  final da = a1 - a2;
  final db = b1 - b2;
  return math.sqrt(dl * dl + da * da + db * db);
}

double _labPivot(double value) => value > 0.008856
    ? math.pow(value, 1 / 3).toDouble()
    : 7.787 * value + 16 / 116;

double _linearizeChannel(double channel) => channel <= 0.04045
    ? channel / 12.92
    : math.pow((channel + 0.055) / 1.055, 2.4).toDouble();

(double, double, double) _toLab(Color color) {
  final r = _linearizeChannel(color.r);
  final g = _linearizeChannel(color.g);
  final b = _linearizeChannel(color.b);
  final x = (r * 0.4124564 + g * 0.3575761 + b * 0.1804375) / 0.95047;
  final y = r * 0.2126729 + g * 0.7151522 + b * 0.0721750;
  final z = (r * 0.0193339 + g * 0.1191920 + b * 0.9503041) / 1.08883;
  final fx = _labPivot(x);
  final fy = _labPivot(y);
  final fz = _labPivot(z);
  return (116 * fy - 16, 500 * (fx - fy), 200 * (fy - fz));
}
