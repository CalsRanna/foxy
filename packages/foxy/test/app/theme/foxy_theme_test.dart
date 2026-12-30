import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/foxy_app.dart';
import 'package:foxy/feature/activity_log/page/activity_log_presentation.dart';
import 'package:foxy/shared/state/foxy_language_mode.dart';
import 'package:foxy/shared/state/foxy_state_view_model.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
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
    test('maps saved theme choices to Material theme modes', () {
      expect(FoxyTheme.toThemeMode(FoxyThemeMode.system), ThemeMode.system);
      expect(FoxyTheme.toThemeMode(FoxyThemeMode.light), ThemeMode.light);
      expect(FoxyTheme.toThemeMode(FoxyThemeMode.dark), ThemeMode.dark);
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

    testWidgets('Material and Foxy themes follow the active preset', (
      tester,
    ) async {
      await tester.pumpWidget(
        ShadApp(
          theme: FoxyTheme.light(preset: FoxyThemePreset.stormwind),
          themeMode: ThemeMode.light,
          materialThemeBuilder: (context, base) => FoxyTheme.materialTheme(
            context,
            base,
            preset: FoxyThemePreset.stormwind,
          ),
          home: const Scaffold(),
        ),
      );
      final light = tester.element(find.byType(Scaffold));
      final stormwind = FoxyTheme.colorsFor(
        FoxyThemePreset.stormwind,
        Brightness.light,
      );
      expect(FoxyTheme.of(light).preset, FoxyThemePreset.stormwind);
      expect(Theme.of(light).colorScheme.primary, stormwind.primary);
      expect(FoxyTheme.itemQualityColorOf(light, 2), stormwind.itemQuality(2));

      // The bare builder must infer the new preset, too.
      await tester.pumpWidget(
        ShadApp(
          theme: FoxyTheme.light(preset: FoxyThemePreset.dalaran),
          darkTheme: FoxyTheme.dark(preset: FoxyThemePreset.dalaran),
          themeMode: ThemeMode.dark,
          materialThemeBuilder: FoxyTheme.materialTheme,
          home: const Scaffold(),
        ),
      );
      await tester.pumpAndSettle();
      final dark = tester.element(find.byType(Scaffold));
      final dalaran = FoxyTheme.colorsFor(
        FoxyThemePreset.dalaran,
        Brightness.dark,
      );
      expect(FoxyTheme.of(dark).preset, FoxyThemePreset.dalaran);
      expect(Theme.of(dark).scaffoldBackgroundColor, dalaran.background);
      expect(FoxyTheme.itemQualityColorOf(dark, 2), dalaran.itemQuality(2));
    });

    test('maintains accessible contrast ratios and distinct secondary accents across all presets', () {
      double contrastRatio(Color a, Color b) {
        final l1 = a.computeLuminance();
        final l2 = b.computeLuminance();
        final lighter = l1 > l2 ? l1 : l2;
        final darker = l1 > l2 ? l2 : l1;
        return (lighter + 0.05) / (darker + 0.05);
      }

      for (final brightness in Brightness.values) {
        final secondaryAccents = <Color>{};
        for (final preset in FoxyThemePreset.values) {
          final colors = FoxyTheme.colorsFor(preset, brightness);
          secondaryAccents.add(colors.secondaryAccent);
          expect(
            colors.secondaryAccent,
            isNot(colors.primary),
            reason:
                '${preset.name} $brightness secondaryAccent distinct from primary',
          );
          expect(
            contrastRatio(colors.secondaryAccent, colors.card),
            greaterThanOrEqualTo(4.5),
            reason: '${preset.name} $brightness secondaryAccent/card contrast',
          );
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
          expect(
            contrastRatio(colors.primaryForeground, colors.primary),
            greaterThanOrEqualTo(4.5),
            reason: '${preset.name} $brightness primary button text contrast',
          );
          expect(
            contrastRatio(colors.primary, colors.card),
            greaterThanOrEqualTo(4.5),
            reason: '${preset.name} $brightness primary on card contrast',
          );
          expect(
            contrastRatio(colors.destructiveForeground, colors.destructive),
            greaterThanOrEqualTo(4.5),
            reason:
                '${preset.name} $brightness destructive button text contrast',
          );
          expect(
            contrastRatio(colors.destructive, colors.card),
            greaterThanOrEqualTo(4.5),
            reason: '${preset.name} $brightness destructive on card contrast',
          );
          expect(
            contrastRatio(colors.warningAccent, colors.card),
            greaterThanOrEqualTo(4.5),
            reason: '${preset.name} $brightness warningAccent on card contrast',
          );
          expect(
            contrastRatio(colors.successAccent, colors.card),
            greaterThanOrEqualTo(4.5),
            reason: '${preset.name} $brightness successAccent on card contrast',
          );
          expect(
            contrastRatio(colors.infoAccent, colors.card),
            greaterThanOrEqualTo(4.5),
            reason: '${preset.name} $brightness infoAccent on card contrast',
          );
        }
        expect(secondaryAccents.length, FoxyThemePreset.values.length);
      }
    });

    test('interpolates FoxyThemeData surface colors smoothly', () {
      final start = FoxyTheme.dataFor(FoxyThemePreset.foxy, Brightness.light);
      final end = FoxyTheme.dataFor(
        FoxyThemePreset.stormwind,
        Brightness.light,
      );
      final mid = start.lerp(end, 0.5);
      expect(
        mid.colors.shellBackground,
        Color.lerp(
          start.colors.shellBackground,
          end.colors.shellBackground,
          0.5,
        ),
      );
      expect(
        mid.colors.secondaryAccent,
        Color.lerp(
          start.colors.secondaryAccent,
          end.colors.secondaryAccent,
          0.5,
        ),
      );
      expect(mid.preset, FoxyThemePreset.stormwind);
      expect(start.lerp(null, 0.5), same(start));
      expect(
        start
            .copyWith(
              colors: start.colors.copyWith(shellBackground: Colors.black),
            )
            .colors
            .shellBackground,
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

        final expectedDark = FoxyTheme.colorsFor(
          FoxyThemePreset.stormwind,
          Brightness.dark,
        );
        modeNotifier.value = ThemeMode.dark;
        await tester.pump();

        final probeContext = tester.element(find.text('Theme Probe'));
        expect(FoxyTheme.of(probeContext).brightness, Brightness.dark);
        expect(
          FoxyTheme.colorsOf(probeContext).background,
          expectedDark.background,
        );
        expect(
          FoxyTheme.colorsOf(probeContext).foreground,
          expectedDark.foreground,
        );
        expect(Theme.of(probeContext).brightness, Brightness.dark);
        expect(
          Theme.of(probeContext).scaffoldBackgroundColor,
          expectedDark.background,
        );
        expect(
          FoxyTheme.colorsOf(probeContext).shellBackground,
          expectedDark.shellBackground,
        );
        expect(
          DefaultTextStyle.of(probeContext).style.color,
          expectedDark.foreground,
        );
      },
    );

    testWidgets(
      'root router config provides a theme-aware placeholder instead of light material_ui fallback',
      (tester) async {
        final expectedDark = FoxyTheme.colorsFor(
          FoxyThemePreset.stormwind,
          Brightness.dark,
        );
        final darkShadTheme = FoxyTheme.dark(preset: FoxyThemePreset.stormwind);
        AutoRouterDelegate? delegate;

        await tester.pumpWidget(
          ShadTheme(
            data: darkShadTheme,
            child: Theme(
              data: FoxyTheme.buildMaterialTheme(
                darkShadTheme,
                preset: FoxyThemePreset.stormwind,
              ),
              child: Builder(
                builder: (context) {
                  final app = const FoxyApp().build(context) as ShadApp;
                  delegate =
                      app.routerConfig?.routerDelegate as AutoRouterDelegate?;
                  return delegate?.placeholder?.call(context) ??
                      const SizedBox.shrink();
                },
              ),
            ),
          ),
        );

        expect(delegate?.placeholder, isNotNull);
        final placeholder = tester.widget<ColoredBox>(find.byType(ColoredBox));
        expect(placeholder.color, expectedDark.background);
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
                final colors = FoxyTheme.colorsFor(
                  preset,
                  isDark ? Brightness.dark : Brightness.light,
                );
                return FoxyThemeTransition(
                  themeKey: themeKey,
                  child: ColoredBox(
                    color: colors.background,
                    child: Center(
                      child: GestureDetector(
                        onTap: () => tapCount++,
                        child: Text(
                          '${preset.configValue}-${isDark ? 'dark' : 'light'}',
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

        await tester.tap(find.text('foxy-dark'));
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

  group('FoxyColorScheme itemQuality', () {
    test(
      'common and unknown items use foreground, rarity tiers stay distinct',
      () {
        final foxyLight = FoxyTheme.colorsFor(
          FoxyThemePreset.foxy,
          Brightness.light,
        );
        final stormwindDark = FoxyTheme.colorsFor(
          FoxyThemePreset.stormwind,
          Brightness.dark,
        );
        expect(foxyLight.itemQuality(1), foxyLight.foreground);
        expect(stormwindDark.itemQuality(1), stormwindDark.foreground);
        expect(stormwindDark.itemQuality(99), stormwindDark.foreground);
        expect({
          for (final tier in [1, 2, 4, 5, 6]) stormwindDark.itemQuality(tier),
        }, hasLength(5));
      },
    );
  });

  group('ActivityLogPresentation semantic colors', () {
    test('provides dark-mode semantic colors distinct from light mode', () {
      final darkColors = FoxyTheme.colorsFor(
        FoxyThemePreset.foxy,
        Brightness.dark,
      );
      expect(
        ActivityLogPresentation.actionColor(
          ActivityActionType.create,
          brightness: Brightness.dark,
        ),
        darkColors.successAccent,
      );
      expect(
        ActivityLogPresentation.actionColor(
          ActivityActionType.update,
          brightness: Brightness.dark,
        ),
        darkColors.infoAccent,
      );
      expect(
        ActivityLogPresentation.removedColorFor(Brightness.dark),
        darkColors.destructive,
      );
      expect(
        ActivityLogPresentation.warningColorFor(Brightness.dark),
        darkColors.warningAccent,
      );
    });
  });

  group('FoxyStateViewModel preferences', () {
    test('loads theme, preset, font, and sidebar preferences and preserves them on session reset', () async {
      final vm = FoxyStateViewModel();
      final config = _MemoryConfigUtil({
        'theme_mode': 'dark',
        'theme_preset': 'emerald',
        'font_family': '  PingFang SC  ',
        'interface_language': 'en-US',
        'sidebar_expanded': true,
      });

      await vm.loadPreferences(config);
      expect(vm.themeMode.value, FoxyThemeMode.dark);
      expect(vm.themePreset.value, FoxyThemePreset.emerald);
      expect(vm.fontFamily.value, 'PingFang SC');
      expect(vm.interfaceLanguage.value, FoxyLanguageMode.en);
      expect(vm.sidebarExpanded.value, isTrue);

      vm.resetSession();
      expect(vm.themeMode.value, FoxyThemeMode.dark);
      expect(vm.themePreset.value, FoxyThemePreset.emerald);
      expect(vm.fontFamily.value, 'PingFang SC');
      expect(vm.interfaceLanguage.value, FoxyLanguageMode.en);
      expect(vm.sidebarExpanded.value, isTrue);

      vm.setThemePreset(FoxyThemePreset.dalaran);
      expect(vm.themePreset.value, FoxyThemePreset.dalaran);

      vm.setInterfaceLanguage(FoxyLanguageMode.zh);
      expect(vm.interfaceLanguage.value, FoxyLanguageMode.zh);

      vm.setFontFamily('   ');
      expect(vm.fontFamily.value, isNull);
    });

    test(
      'loads update and DBC reminder preferences with defaults on',
      () async {
        final defaults = FoxyStateViewModel();
        await defaults.loadPreferences(_MemoryConfigUtil());
        expect(defaults.autoUpdateCheckEnabled.value, isTrue);
        expect(defaults.dbcReminderEnabled.value, isTrue);

        final vm = FoxyStateViewModel();
        await vm.loadPreferences(
          _MemoryConfigUtil({
            'auto_check_update': false,
            'dbc_reminder_enabled': false,
          }),
        );
        expect(vm.autoUpdateCheckEnabled.value, isFalse);
        expect(vm.dbcReminderEnabled.value, isFalse);

        vm.setAutoUpdateCheckEnabled(true);
        vm.setDbcReminderEnabled(true);
        expect(vm.autoUpdateCheckEnabled.value, isTrue);
        expect(vm.dbcReminderEnabled.value, isTrue);
      },
    );
  });
}

class _MemoryConfigUtil extends ConfigUtil {
  final Map<String, dynamic> data;

  _MemoryConfigUtil([this.data = const {}]);

  @override
  Future<Map<String, dynamic>> load() async => Map.of(data);
}
