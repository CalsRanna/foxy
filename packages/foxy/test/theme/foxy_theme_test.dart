import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/entity/activity_log_entity.dart';
import 'package:foxy/foxy_app.dart';
import 'package:foxy/infrastructure/config/config_util.dart';
import 'package:foxy/model/theme/foxy_theme_mode.dart';
import 'package:foxy/page/dashboard/component/activity_log_presentation.dart';
import 'package:foxy/theme/foxy_theme.dart';
import 'package:foxy/theme/item_quality_color.dart';
import 'package:foxy/view_model/foxy_state_view_model.dart';
import 'package:path/path.dart' as p;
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
      expect(FoxyTheme.monoStyle.fontFamily, 'monospace');
      expect(
        FoxyTheme.monoStyle.fontFamilyFallback,
        FoxyTheme.monospaceFallback,
      );
      expect(
        FoxyTheme.monoStyle.fontFeatures,
        contains(const FontFeature.tabularFigures()),
      );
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

  group('Visual token tiers', () {
    test('UI source files adhere to font, spacing, and radius tiers', () {
      final allowedFonts = {12.0, 14.0, 20.0};
      final allowedSpacings = {4.0, 8.0, 16.0};
      final allowedRadii = {4.0, 8.0};

      final fontPattern = RegExp(r'\bfontSize:\s*([0-9]+(?:\.[0-9]+)?)');
      final spacingPattern = RegExp(
        r'\b(?:spacing|runSpacing):\s*([0-9]+(?:\.[0-9]+)?)',
      );
      final radiusPattern = RegExp(
        r'\b(?:BorderRadius|Radius)\.circular\(\s*([0-9]+(?:\.[0-9]+)?)\s*\)',
      );

      final offenders = <String>[];
      for (final root in _uiSourceDirs()) {
        for (final file in root.listSync(recursive: true).whereType<File>()) {
          if (!file.path.endsWith('.dart') || file.path.endsWith('.g.dart')) {
            continue;
          }
          final normalized = p.normalize(file.path);
          final source = file.readAsStringSync();
          final isMarkdown = normalized.endsWith('agent_markdown.dart');
          final isTab = normalized.endsWith('foxy_tab.dart');

          if (!isMarkdown) {
            for (final match in fontPattern.allMatches(source)) {
              final value = double.parse(match.group(1)!);
              if (!allowedFonts.contains(value)) {
                offenders.add('$normalized: fontSize $value');
              }
            }
          }
          for (final match in spacingPattern.allMatches(source)) {
            final value = double.parse(match.group(1)!);
            if (!allowedSpacings.contains(value)) {
              offenders.add('$normalized: spacing $value');
            }
          }
          if (!isTab) {
            for (final match in radiusPattern.allMatches(source)) {
              final value = double.parse(match.group(1)!);
              if (!allowedRadii.contains(value)) {
                offenders.add('$normalized: radius $value');
              }
            }
          }
        }
      }

      expect(
        offenders,
        isEmpty,
        reason:
            'Keep UI tokens on the standard tiers: fontSize 12/14/20, '
            'spacing 4/8/16, radius 4/8.',
      );
    });
  });

  group('FoxyStateViewModel preferences', () {
    test(
      'loads theme and sidebar preferences and preserves them on dispose',
      () async {
        final vm = FoxyStateViewModel();
        final config = _MemoryConfigUtil({
          'theme_mode': 'dark',
          'sidebar_expanded': true,
        });

        await vm.loadPreferences(config);
        expect(vm.themeMode.value, FoxyThemeMode.dark);
        expect(vm.sidebarExpanded.value, isTrue);

        vm.dispose();
        expect(vm.themeMode.value, FoxyThemeMode.dark);
        expect(vm.sidebarExpanded.value, isTrue);
      },
    );
  });
}

List<Directory> _uiSourceDirs() {
  final candidates = [
    ['lib', '../foxy_widget/lib'],
    ['packages/foxy/lib', 'packages/foxy_widget/lib'],
  ];
  for (final pair in candidates) {
    final dirs = pair.map(Directory.new).toList();
    if (dirs.every((dir) => dir.existsSync())) return dirs;
  }
  fail('Could not locate foxy and foxy_widget lib/ directories.');
}

class _MemoryConfigUtil extends ConfigUtil {
  final Map<String, dynamic> data;

  _MemoryConfigUtil([this.data = const {}]);

  @override
  Future<Map<String, dynamic>> load() async => Map.of(data);
}
