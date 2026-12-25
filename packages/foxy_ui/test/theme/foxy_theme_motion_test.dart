import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy_ui/foxy_ui.dart';

void main() {
  testWidgets(
    'FoxyTheme.disableAnimationsOf and motionDuration follow MediaQuery preference',
    (tester) async {
      bool? withoutMediaQuery;
      Duration? durationWithoutMediaQuery;
      await tester.pumpWidget(
        Builder(
          builder: (context) {
            withoutMediaQuery = FoxyTheme.disableAnimationsOf(context);
            durationWithoutMediaQuery = FoxyTheme.motionDuration(
              context,
              FoxyTheme.motionNormal,
            );
            return const SizedBox.shrink();
          },
        ),
      );
      expect(withoutMediaQuery, isFalse);
      expect(durationWithoutMediaQuery, FoxyTheme.motionNormal);

      bool? enabledPref;
      Duration? enabledDuration;
      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(disableAnimations: false),
          child: Builder(
            builder: (context) {
              enabledPref = FoxyTheme.disableAnimationsOf(context);
              enabledDuration = FoxyTheme.motionDuration(
                context,
                FoxyTheme.motionFast,
              );
              return const SizedBox.shrink();
            },
          ),
        ),
      );
      expect(enabledPref, isFalse);
      expect(enabledDuration, FoxyTheme.motionFast);

      bool? disabledPref;
      Duration? disabledDuration;
      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(disableAnimations: true),
          child: Builder(
            builder: (context) {
              disabledPref = FoxyTheme.disableAnimationsOf(context);
              disabledDuration = FoxyTheme.motionDuration(
                context,
                FoxyTheme.motionFast,
              );
              return const SizedBox.shrink();
            },
          ),
        ),
      );
      expect(disabledPref, isTrue);
      expect(disabledDuration, Duration.zero);
    },
  );

  testWidgets(
    'FoxyThemeTransition skips snapshot cross-fade when reduced motion is enabled',
    (tester) async {
      final themeKey = ValueNotifier<int>(0);
      addTearDown(themeKey.dispose);

      Widget buildApp({required bool disableAnimations}) {
        return MediaQuery(
          data: MediaQueryData(disableAnimations: disableAnimations),
          child: MaterialApp(
            home: ValueListenableBuilder<int>(
              valueListenable: themeKey,
              builder: (_, key, _) => FoxyThemeTransition(
                themeKey: key,
                duration: const Duration(milliseconds: 200),
                child: ColoredBox(
                  color: key == 0 ? Colors.white : Colors.black,
                  child: const SizedBox.expand(),
                ),
              ),
            ),
          ),
        );
      }

      final transitionFade = find.descendant(
        of: find.byType(FoxyThemeTransition),
        matching: find.byType(FadeTransition),
      );
      final transitionSnapshot = find.descendant(
        of: find.byType(FoxyThemeTransition),
        matching: find.byType(RawImage),
      );

      // With reduced motion enabled, switching themeKey never mounts a fade snapshot.
      await tester.pumpWidget(buildApp(disableAnimations: true));
      await tester.pumpAndSettle();

      themeKey.value = 1;
      await tester.pump();
      expect(transitionFade, findsNothing);
      expect(transitionSnapshot, findsNothing);

      // With animations enabled, switching themeKey fades a captured snapshot.
      await tester.pumpWidget(buildApp(disableAnimations: false));
      await tester.pumpAndSettle();

      themeKey.value = 2;
      await tester.pump();
      expect(transitionFade, findsOneWidget);
      expect(transitionSnapshot, findsOneWidget);

      await tester.pumpAndSettle();
      expect(transitionFade, findsNothing);
      expect(transitionSnapshot, findsNothing);
    },
  );
}
