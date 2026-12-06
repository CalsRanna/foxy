import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/entity/activity_log_entity.dart';
import 'package:foxy/foxy_app.dart';
import 'package:foxy/infrastructure/config/config_util.dart';
import 'package:foxy/model/theme/foxy_theme_mode.dart';
import 'package:foxy/model/theme/foxy_theme_preset.dart';
import 'package:foxy/page/dashboard/component/activity_log_presentation.dart';
import 'package:foxy/theme/foxy_theme.dart';
import 'package:foxy/theme/foxy_theme_transition.dart';
import 'package:foxy/theme/item_quality_color.dart';
import 'package:foxy/view_model/foxy_state_view_model.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  group('FoxyThemeMode', () {
    test('parses persisted config values and falls back to system', () {
      expect(FoxyThemeMode.fromConfig('system'), FoxyThemeMode.system);
      expect(FoxyThemeMode.fromConfig('light'), FoxyThemeMode.light);
      expect(FoxyThemeMode.fromConfig('dark'), FoxyThemeMode.dark);
      expect(FoxyThemeMode.fromConfig(null), FoxyThemeMode.system);
      expect(FoxyThemeMode.fromConfig('invalid'), FoxyThemeMode.system);
    });
  });

  group('FoxyThemePreset', () {
    test('parses persisted config values and falls back to foxy', () {
      expect(FoxyThemePreset.fromConfig('foxy'), FoxyThemePreset.foxy);
      expect(
        FoxyThemePreset.fromConfig('stormwind'),
        FoxyThemePreset.stormwind,
      );
      expect(
        FoxyThemePreset.fromConfig('orgrimmar'),
        FoxyThemePreset.orgrimmar,
      );
      expect(FoxyThemePreset.fromConfig('emerald'), FoxyThemePreset.emerald);
      expect(FoxyThemePreset.fromConfig('dalaran'), FoxyThemePreset.dalaran);
      expect(FoxyThemePreset.fromConfig(null), FoxyThemePreset.foxy);
      expect(FoxyThemePreset.fromConfig('unknown'), FoxyThemePreset.foxy);
    });
  });

  group('FoxyTheme', () {
    test('builds light and dark themes with matching MaterialTheme tokens', () {
      final light = FoxyTheme.light();
      final dark = FoxyTheme.dark();

      expect(light.brightness, Brightness.light);
      expect(dark.brightness, Brightness.dark);
      expect(light.colorScheme.background, FoxyTheme.canvasBackground);
      expect(dark.colorScheme.background, FoxyTheme.darkCanvasBackground);
      expect(light.colorScheme.card, FoxyTheme.cardSurface);
      expect(dark.colorScheme.card, FoxyTheme.darkCardSurface);
      expect(
        light.cardTheme.radius,
        const BorderRadius.all(Radius.circular(8)),
      );
      expect(dark.cardTheme.radius, const BorderRadius.all(Radius.circular(8)));
      expect(
        light.checkboxTheme.decoration?.border?.radius,
        const BorderRadius.all(Radius.circular(4)),
      );
      expect(
        dark.checkboxTheme.decoration?.border?.radius,
        const BorderRadius.all(Radius.circular(4)),
      );
      expect(FoxyTheme.toThemeMode(FoxyThemeMode.system), ThemeMode.system);
      expect(FoxyTheme.toThemeMode(FoxyThemeMode.light), ThemeMode.light);
      expect(FoxyTheme.toThemeMode(FoxyThemeMode.dark), ThemeMode.dark);
    });

    testWidgets('brightness helpers and materialTheme adapt to brightness', (
      tester,
    ) async {
      late Color lightShell;
      late Color darkShell;
      late Color lightScaffoldBg;
      late Color darkScaffoldBg;
      late Color lightWarning;
      late Color darkWarning;
      late Color lightSuccess;
      late Color darkSuccess;
      late Color lightInfo;
      late Color darkInfo;
      late Color lightDbc;
      late Color darkDbc;
      late Color lightNeutral;
      late Color darkNeutral;
      late Color lightShadow;
      late Color darkShadow;
      late Color lightHoverShadow;
      late Color darkHoverShadow;
      late Color lightBarrier;
      late Color darkBarrier;

      await tester.pumpWidget(
        ShadApp(
          theme: FoxyTheme.light(),
          darkTheme: FoxyTheme.dark(),
          themeMode: ThemeMode.light,
          materialThemeBuilder: FoxyTheme.materialTheme,
          home: Builder(
            builder: (context) {
              lightShell = FoxyTheme.shellBackgroundOf(context);
              lightScaffoldBg = Theme.of(context).scaffoldBackgroundColor;
              lightWarning = FoxyTheme.warningAccentOf(context);
              lightSuccess = FoxyTheme.successAccentOf(context);
              lightInfo = FoxyTheme.infoAccentOf(context);
              lightDbc = FoxyTheme.dbcAccentOf(context);
              lightNeutral = FoxyTheme.neutralAccentOf(context);
              lightShadow = FoxyTheme.cardShadowColorOf(context);
              lightHoverShadow = FoxyTheme.hoverShadowColorOf(context);
              lightBarrier = FoxyTheme.dialogBarrierColorOf(context);
              return const SizedBox.shrink();
            },
          ),
        ),
      );

      await tester.pumpWidget(
        ShadApp(
          theme: FoxyTheme.light(),
          darkTheme: FoxyTheme.dark(),
          themeMode: ThemeMode.dark,
          materialThemeBuilder: FoxyTheme.materialTheme,
          home: Builder(
            builder: (context) {
              darkShell = FoxyTheme.shellBackgroundOf(context);
              darkScaffoldBg = Theme.of(context).scaffoldBackgroundColor;
              darkWarning = FoxyTheme.warningAccentOf(context);
              darkSuccess = FoxyTheme.successAccentOf(context);
              darkInfo = FoxyTheme.infoAccentOf(context);
              darkDbc = FoxyTheme.dbcAccentOf(context);
              darkNeutral = FoxyTheme.neutralAccentOf(context);
              darkShadow = FoxyTheme.cardShadowColorOf(context);
              darkHoverShadow = FoxyTheme.hoverShadowColorOf(context);
              darkBarrier = FoxyTheme.dialogBarrierColorOf(context);
              return const SizedBox.shrink();
            },
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(lightShell, FoxyTheme.shellBackground);
      expect(darkShell, FoxyTheme.darkShellBackground);
      expect(lightScaffoldBg, FoxyTheme.canvasBackground);
      expect(darkScaffoldBg, FoxyTheme.darkCanvasBackground);
      expect(lightWarning, FoxyTheme.warningAccent);
      expect(darkWarning, FoxyTheme.darkWarningAccent);
      expect(lightSuccess, FoxyTheme.successAccent);
      expect(darkSuccess, FoxyTheme.darkSuccessAccent);
      expect(lightInfo, FoxyTheme.infoAccent);
      expect(darkInfo, FoxyTheme.darkInfoAccent);
      expect(lightDbc, FoxyTheme.lightDbcAccent);
      expect(darkDbc, FoxyTheme.darkDbcAccent);
      expect(lightNeutral, FoxyTheme.lightNeutralAccent);
      expect(darkNeutral, FoxyTheme.dark().colorScheme.mutedForeground);
      expect(lightShadow, FoxyTheme.lightShadowColor);
      expect(darkShadow, FoxyTheme.darkShadowColor);
      expect(lightHoverShadow, FoxyTheme.lightHoverShadowColor);
      expect(darkHoverShadow, FoxyTheme.darkHoverShadowColor);
      expect(lightBarrier, FoxyTheme.lightDialogBarrierColor);
      expect(darkBarrier, FoxyTheme.darkDialogBarrierColor);
    });

    testWidgets(
      'prioritizes Microsoft YaHei UI for Shad and Material themes on Windows',
      (tester) async {
        if (!Platform.isWindows) return;

        final light = FoxyTheme.light();
        final dark = FoxyTheme.dark();
        expect(light.textTheme.family, 'Microsoft YaHei UI');
        expect(dark.textTheme.family, 'Microsoft YaHei UI');
        expect(light.textTheme.p.fontFamily, 'Microsoft YaHei UI');
        expect(dark.textTheme.p.fontFamily, 'Microsoft YaHei UI');

        String? materialBodyFont;
        await tester.pumpWidget(
          ShadApp(
            theme: light,
            darkTheme: dark,
            themeMode: ThemeMode.light,
            materialThemeBuilder: FoxyTheme.materialTheme,
            home: Builder(
              builder: (context) {
                materialBodyFont = Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.fontFamily;
                return const SizedBox.shrink();
              },
            ),
          ),
        );

        expect(materialBodyFont, 'Microsoft YaHei UI');
      },
    );

    testWidgets(
      'applies custom font family and CJK fallback to Shad and Material themes',
      (tester) async {
        final light = FoxyTheme.light(fontFamily: '  Inter  ');
        final dark = FoxyTheme.dark(fontFamily: 'Inter');
        expect(light.textTheme.family, 'Inter');
        expect(dark.textTheme.family, 'Inter');
        expect(light.textTheme.p.fontFamily, 'Inter');
        expect(light.textTheme.p.fontFamilyFallback, isNotEmpty);

        String? materialBodyFont;
        List<String>? materialFallback;
        await tester.pumpWidget(
          ShadApp(
            theme: light,
            darkTheme: dark,
            themeMode: ThemeMode.light,
            materialThemeBuilder: FoxyTheme.materialTheme,
            home: Builder(
              builder: (context) {
                final body = Theme.of(context).textTheme.bodyMedium;
                materialBodyFont = body?.fontFamily;
                materialFallback = body?.fontFamilyFallback;
                return const SizedBox.shrink();
              },
            ),
          ),
        );

        expect(materialBodyFont, 'Inter');
        expect(materialFallback, isNotEmpty);
      },
    );

    testWidgets(
      'resolves distinct surface tokens and Material theme per preset',
      (tester) async {
        late Color stormwindLightShell;
        late Color stormwindLightScaffold;
        late Color stormwindLightPrimary;
        late Color dalaranDarkShell;
        late Color dalaranDarkScaffold;
        late Color dalaranDarkNeutral;
        late FoxyThemePreset activePreset;

        await tester.pumpWidget(
          ShadApp(
            theme: FoxyTheme.light(preset: FoxyThemePreset.stormwind),
            darkTheme: FoxyTheme.dark(preset: FoxyThemePreset.stormwind),
            themeMode: ThemeMode.light,
            materialThemeBuilder: (context, base) => FoxyTheme.materialTheme(
              context,
              base,
              preset: FoxyThemePreset.stormwind,
            ),
            home: Builder(
              builder: (context) {
                stormwindLightShell = FoxyTheme.shellBackgroundOf(context);
                stormwindLightScaffold = Theme.of(context)
                    .scaffoldBackgroundColor;
                stormwindLightPrimary = Theme.of(context).colorScheme.primary;
                activePreset = FoxyTheme.paletteOf(context).preset;
                return const SizedBox.shrink();
              },
            ),
          ),
        );

        final expectedStormwind = FoxyTheme.paletteFor(
          FoxyThemePreset.stormwind,
          Brightness.light,
        );
        expect(activePreset, FoxyThemePreset.stormwind);
        expect(stormwindLightShell, expectedStormwind.shellBackground);
        expect(
          stormwindLightScaffold,
          expectedStormwind.colorScheme.background,
        );
        expect(stormwindLightPrimary, expectedStormwind.colorScheme.primary);

        // Also verify inference via bare FoxyTheme.materialTheme tear-off.
        await tester.pumpWidget(
          ShadApp(
            theme: FoxyTheme.light(preset: FoxyThemePreset.dalaran),
            darkTheme: FoxyTheme.dark(preset: FoxyThemePreset.dalaran),
            themeMode: ThemeMode.dark,
            materialThemeBuilder: FoxyTheme.materialTheme,
            home: Builder(
              builder: (context) {
                dalaranDarkShell = FoxyTheme.shellBackgroundOf(context);
                dalaranDarkScaffold = Theme.of(context).scaffoldBackgroundColor;
                dalaranDarkNeutral = FoxyTheme.neutralAccentOf(context);
                activePreset = FoxyTheme.paletteOf(context).preset;
                return const SizedBox.shrink();
              },
            ),
          ),
        );
        await tester.pumpAndSettle();

        final expectedDalaran = FoxyTheme.paletteFor(
          FoxyThemePreset.dalaran,
          Brightness.dark,
        );
        expect(activePreset, FoxyThemePreset.dalaran);
        expect(dalaranDarkShell, expectedDalaran.shellBackground);
        expect(dalaranDarkScaffold, expectedDalaran.colorScheme.background);
        expect(dalaranDarkNeutral, expectedDalaran.neutralAccent);
      },
    );

    test('maintains accessible contrast ratios across all presets', () {
      double contrastRatio(Color a, Color b) {
        final l1 = a.computeLuminance();
        final l2 = b.computeLuminance();
        final lighter = l1 > l2 ? l1 : l2;
        final darker = l1 > l2 ? l2 : l1;
        return (lighter + 0.05) / (darker + 0.05);
      }

      for (final preset in FoxyThemePreset.values) {
        for (final brightness in Brightness.values) {
          final palette = FoxyTheme.paletteFor(preset, brightness);
          final colors = palette.colorScheme;
          expect(
            contrastRatio(colors.foreground, colors.background),
            greaterThanOrEqualTo(10.0),
            reason: '${preset.name} $brightness foreground/background contrast',
          );
          expect(
            contrastRatio(colors.cardForeground, colors.card),
            greaterThanOrEqualTo(10.0),
            reason: '${preset.name} $brightness card text contrast',
          );
          expect(
            contrastRatio(colors.mutedForeground, colors.card),
            greaterThanOrEqualTo(4.5),
            reason: '${preset.name} $brightness mutedForeground/card contrast',
          );
          expect(
            contrastRatio(colors.mutedForeground, colors.background),
            greaterThanOrEqualTo(4.5),
            reason:
                '${preset.name} $brightness mutedForeground/background contrast',
          );
          if (preset != FoxyThemePreset.foxy) {
            expect(
              contrastRatio(colors.primaryForeground, colors.primary),
              greaterThanOrEqualTo(4.5),
              reason: '${preset.name} $brightness primary button text contrast',
            );
            expect(
              contrastRatio(colors.primary, colors.card),
              greaterThanOrEqualTo(3.0),
              reason: '${preset.name} $brightness primary on card contrast',
            );
          }
        }
      }
    });

    test('interpolates FoxyThemePalette surface colors smoothly', () {
      final start = FoxyTheme.paletteFor(
        FoxyThemePreset.foxy,
        Brightness.light,
      );
      final end = FoxyTheme.paletteFor(
        FoxyThemePreset.stormwind,
        Brightness.light,
      );
      final mid = start.lerp(end, 0.5);
      expect(
        mid.shellBackground,
        Color.lerp(start.shellBackground, end.shellBackground, 0.5),
      );
      expect(mid.preset, FoxyThemePreset.stormwind);
      expect(start.lerp(null, 0.5), same(start));
      expect(
        start.copyWith(shellBackground: Colors.black).shellBackground,
        Colors.black,
      );
    });

    testWidgets(
      'switches light and dark themes atomically on the first frame without lagging text',
      (tester) async {
        final modeNotifier = ValueNotifier(ThemeMode.light);
        addTearDown(modeNotifier.dispose);

        await tester.pumpWidget(
          ValueListenableBuilder<ThemeMode>(
            valueListenable: modeNotifier,
            builder: (context, mode, _) {
              final light = FoxyTheme.light(preset: FoxyThemePreset.stormwind);
              final dark = FoxyTheme.dark(preset: FoxyThemePreset.stormwind);
              final active = mode == ThemeMode.dark ? dark : light;
              return ShadApp(
                theme: light,
                darkTheme: dark,
                themeMode: mode,
                themeCurve: const Threshold(0),
                backgroundColor: active.colorScheme.background,
                builder: (context, child) {
                  final activeMaterial = FoxyTheme.buildMaterialTheme(
                    active,
                    preset: FoxyThemePreset.stormwind,
                  );
                  return ShadTheme(
                    data: active,
                    child: Theme(data: activeMaterial, child: child!),
                  );
                },
                home: Builder(
                  builder: (context) => Material(
                    animationDuration: Duration.zero,
                    color: ShadTheme.of(context).colorScheme.background,
                    child: const Center(child: Text('Theme Probe')),
                  ),
                ),
              );
            },
          ),
        );
        await tester.pumpAndSettle();

        final expectedDark = FoxyTheme.paletteFor(
          FoxyThemePreset.stormwind,
          Brightness.dark,
        );
        modeNotifier.value = ThemeMode.dark;
        await tester.pump();

        final probeContext = tester.element(find.text('Theme Probe'));
        expect(ShadTheme.of(probeContext).brightness, Brightness.dark);
        expect(
          ShadTheme.of(probeContext).colorScheme.background,
          expectedDark.colorScheme.background,
        );
        expect(
          ShadTheme.of(probeContext).colorScheme.foreground,
          expectedDark.colorScheme.foreground,
        );
        expect(Theme.of(probeContext).brightness, Brightness.dark);
        expect(
          Theme.of(probeContext).scaffoldBackgroundColor,
          expectedDark.colorScheme.background,
        );
        expect(
          FoxyTheme.shellBackgroundOf(probeContext),
          expectedDark.shellBackground,
        );
        expect(
          DefaultTextStyle.of(probeContext).style.color,
          expectedDark.colorScheme.foreground,
        );
      },
    );
  });

  group('FoxyThemeTransition', () {
    testWidgets(
      'captures snapshot on themeKey change, passes clicks through, and cleans up after fade',
      (tester) async {
        final keyNotifier = ValueNotifier<(bool, FoxyThemePreset)>((
          false,
          FoxyThemePreset.foxy,
        ));
        addTearDown(keyNotifier.dispose);
        var tapCount = 0;

        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: ValueListenableBuilder<(bool, FoxyThemePreset)>(
              valueListenable: keyNotifier,
              builder: (context, themeKey, _) {
                final (isDark, preset) = themeKey;
                final palette = FoxyTheme.paletteFor(
                  preset,
                  isDark ? Brightness.dark : Brightness.light,
                );
                return FoxyThemeTransition(
                  themeKey: themeKey,
                  child: ColoredBox(
                    color: palette.colorScheme.background,
                    child: Center(
                      child: GestureDetector(
                        onTap: () => tapCount++,
                        child: Text(
                          '${preset.label}-${isDark ? 'dark' : 'light'}',
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.byType(RawImage), findsNothing);

        // Switch light -> dark: snapshot overlay mounts immediately and fades.
        keyNotifier.value = (true, FoxyThemePreset.foxy);
        await tester.pump();
        expect(find.byType(RawImage), findsOneWidget);
        final fadeAtStart = tester.widget<FadeTransition>(
          find.byType(FadeTransition),
        );
        expect(fadeAtStart.opacity.value, 1.0);

        // Halfway through: partially faded and pointer events still hit child.
        await tester.pump(const Duration(milliseconds: 90));
        expect(find.byType(RawImage), findsOneWidget);
        final midOpacity = tester
            .widget<FadeTransition>(find.byType(FadeTransition))
            .opacity
            .value;
        expect(midOpacity, greaterThan(0.0));
        expect(midOpacity, lessThan(1.0));

        await tester.tap(find.text('狐橙暖石-dark'));
        expect(tapCount, 1);

        // Rapid second switch mid-animation restarts fade without error.
        keyNotifier.value = (true, FoxyThemePreset.stormwind);
        await tester.pump();
        expect(find.byType(RawImage), findsOneWidget);

        await tester.pumpAndSettle();
        expect(find.byType(RawImage), findsNothing);
        expect(tester.takeException(), isNull);
      },
    );
  });

  group('FoxyScrollBehavior', () {
    testWidgets(
      'uses clamping physics without overscroll indicators across platforms',
      (tester) async {
        for (final platform in const [
          TargetPlatform.macOS,
          TargetPlatform.iOS,
          TargetPlatform.windows,
          TargetPlatform.linux,
        ]) {
          late ScrollPhysics physics;
          late Widget indicatorResult;
          const child = SizedBox.shrink();

          await tester.pumpWidget(
            ShadApp(
              theme: FoxyTheme.light(),
              scrollBehavior: const FoxyScrollBehavior(),
              materialThemeBuilder: (context, base) => FoxyTheme.materialTheme(
                context,
                base,
              ).copyWith(platform: platform),
              home: Builder(
                builder: (context) {
                  final behavior = ScrollConfiguration.of(context);
                  physics = behavior.getScrollPhysics(context);
                  indicatorResult = behavior.buildOverscrollIndicator(
                    context,
                    child,
                    ScrollableDetails.vertical(),
                  );
                  return child;
                },
              ),
            ),
          );

          expect(physics, isA<ClampingScrollPhysics>());
          expect(physics, isNot(isA<BouncingScrollPhysics>()));
          expect(indicatorResult, same(child));

          final outOfRangeMetrics = FixedScrollMetrics(
            minScrollExtent: 0,
            maxScrollExtent: 400,
            pixels: 1200,
            viewportDimension: 300,
            axisDirection: AxisDirection.down,
            devicePixelRatio: 1,
          );
          final simulation = physics.createBallisticSimulation(
            outOfRangeMetrics,
            0,
          );
          expect(simulation, isNotNull);
          expect(simulation, isNot(isA<ScrollSpringSimulation>()));
          expect(simulation!.x(0), 400);
          expect(simulation.isDone(0), isTrue);

          final adjusted = physics.adjustPositionForNewDimensions(
            oldPosition: outOfRangeMetrics,
            newPosition: outOfRangeMetrics,
            isScrolling: true,
            velocity: 0,
          );
          expect(adjusted, 400);
        }
      },
    );
  });

  group('ItemQualityColor', () {
    test('uses high-saturation native WoW colors in dark mode', () {
      expect(
        ItemQualityColor.of(1, brightness: Brightness.light),
        const Color(0xFF1A1716),
      );
      expect(
        ItemQualityColor.of(1, brightness: Brightness.dark),
        const Color(0xFFFFFFFF),
      );
      expect(
        ItemQualityColor.of(2, brightness: Brightness.dark),
        const Color(0xFF1EFF00),
      );
      expect(
        ItemQualityColor.of(4, brightness: Brightness.dark),
        const Color(0xFFA335EE),
      );
      expect(
        ItemQualityColor.of(5, brightness: Brightness.dark),
        const Color(0xFFFF8000),
      );
      expect(
        ItemQualityColor.of(6, brightness: Brightness.dark),
        const Color(0xFFE6CC80),
      );
      expect(
        ItemQualityColor.of(99, brightness: Brightness.dark),
        const Color(0xFFFFFFFF),
      );
    });

    testWidgets('ofContext resolves palette from ShadTheme brightness', (
      tester,
    ) async {
      late Color lightUncommon;
      late Color darkUncommon;

      await tester.pumpWidget(
        ShadApp(
          theme: FoxyTheme.light(),
          darkTheme: FoxyTheme.dark(),
          themeMode: ThemeMode.light,
          home: Builder(
            builder: (context) {
              lightUncommon = ItemQualityColor.ofContext(context, 2);
              return const SizedBox.shrink();
            },
          ),
        ),
      );

      await tester.pumpWidget(
        ShadApp(
          theme: FoxyTheme.light(),
          darkTheme: FoxyTheme.dark(),
          themeMode: ThemeMode.dark,
          home: Builder(
            builder: (context) {
              darkUncommon = ItemQualityColor.ofContext(context, 2);
              return const SizedBox.shrink();
            },
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(lightUncommon, const Color(0xFF15803D));
      expect(darkUncommon, const Color(0xFF1EFF00));
    });
  });

  group('ActivityLogPresentation semantic colors', () {
    test('provides dark-mode semantic colors distinct from light mode', () {
      expect(
        ActivityLogPresentation.actionColor(
          ActivityActionType.create,
          brightness: Brightness.dark,
        ),
        FoxyTheme.darkSuccessAccent,
      );
      expect(
        ActivityLogPresentation.actionColor(
          ActivityActionType.update,
          brightness: Brightness.dark,
        ),
        FoxyTheme.darkInfoAccent,
      );
      expect(
        ActivityLogPresentation.removedColorFor(Brightness.dark),
        FoxyTheme.darkDestructiveAccent,
      );
      expect(
        ActivityLogPresentation.warningColorFor(Brightness.dark),
        FoxyTheme.darkWarningAccent,
      );
    });
  });

  group('FoxyStateViewModel preferences', () {
    test('loads theme, preset, font, and sidebar preferences and preserves them on dispose', () async {
      final vm = FoxyStateViewModel();
      final config = _MemoryConfigUtil({
        'theme_mode': 'dark',
        'theme_preset': 'emerald',
        'font_family': '  PingFang SC  ',
        'sidebar_expanded': true,
      });

      await vm.loadPreferences(config);
      expect(vm.themeMode.value, FoxyThemeMode.dark);
      expect(vm.themePreset.value, FoxyThemePreset.emerald);
      expect(vm.fontFamily.value, 'PingFang SC');
      expect(vm.sidebarExpanded.value, isTrue);

      vm.dispose();
      expect(vm.themeMode.value, FoxyThemeMode.dark);
      expect(vm.themePreset.value, FoxyThemePreset.emerald);
      expect(vm.fontFamily.value, 'PingFang SC');
      expect(vm.sidebarExpanded.value, isTrue);

      vm.setThemePreset(FoxyThemePreset.dalaran);
      expect(vm.themePreset.value, FoxyThemePreset.dalaran);

      vm.setFontFamily('   ');
      expect(vm.fontFamily.value, isNull);
    });
  });
}

class _MemoryConfigUtil extends ConfigUtil {
  final Map<String, dynamic> data;

  _MemoryConfigUtil([this.data = const {}]);

  @override
  Future<Map<String, dynamic>> load() async => Map.of(data);
}
