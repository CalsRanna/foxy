import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/shared/ui/common/window_button.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final windowCalls = <String>[];

  setUp(() {
    windowCalls.clear();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(const MethodChannel('window_manager'), (
          call,
        ) async {
          if (call.method == 'isMaximized') return false;
          windowCalls.add(call.method);
          return null;
        });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(const MethodChannel('window_manager'), null);
  });

  Widget wrap(Widget child, {bool disableAnimations = false}) {
    return MediaQuery(
      data: MediaQueryData(disableAnimations: disableAnimations),
      child: ShadApp(
        theme: FoxyTheme.light(),
        home: Scaffold(body: Center(child: child)),
      ),
    );
  }

  testWidgets(
    'WindowButton supports Tab order, visible focus border, single keyboard activation, and mouse clicks',
    (tester) async {
      await tester.pumpWidget(wrap(const WindowButton()));
      await tester.pumpAndSettle();
      expect(find.byIcon(HugeIcons.strokeRoundedSquare), findsOneWidget);

      // Tab to Minimize -> visible focus border -> Enter triggers minimize once.
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      final minimizeContainer = tester.widget<AnimatedContainer>(
        find.byType(AnimatedContainer).at(0),
      );
      expect(
        (minimizeContainer.decoration as BoxDecoration?)?.border,
        isNotNull,
      );

      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pump();
      expect(windowCalls, ['minimize']);

      // Tab to Maximize -> Space triggers maximize once.
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      final maximizeContainer = tester.widget<AnimatedContainer>(
        find.byType(AnimatedContainer).at(1),
      );
      expect(
        (maximizeContainer.decoration as BoxDecoration?)?.border,
        isNotNull,
      );

      await tester.sendKeyEvent(LogicalKeyboardKey.space);
      await tester.pump();
      expect(windowCalls, ['minimize', 'maximize']);

      // Tab to Close -> Enter triggers close once.
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      final closeContainer = tester.widget<AnimatedContainer>(
        find.byType(AnimatedContainer).at(2),
      );
      expect((closeContainer.decoration as BoxDecoration?)?.border, isNotNull);

      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pump();
      expect(windowCalls, ['minimize', 'maximize', 'close']);

      // Mouse click continues to work without regression.
      await tester.tap(find.byIcon(HugeIcons.strokeRoundedMinus));
      await tester.pump();
      expect(windowCalls, ['minimize', 'maximize', 'close', 'minimize']);
    },
  );

  testWidgets('WindowButton respects reduced motion preference', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(const WindowButton(), disableAnimations: true),
    );
    await tester.pumpAndSettle();
    for (final container in tester.widgetList<AnimatedContainer>(
      find.byType(AnimatedContainer),
    )) {
      expect(container.duration, Duration.zero);
    }

    await tester.pumpWidget(
      wrap(const WindowButton(), disableAnimations: false),
    );
    await tester.pumpAndSettle();
    for (final container in tester.widgetList<AnimatedContainer>(
      find.byType(AnimatedContainer),
    )) {
      expect(container.duration, FoxyTheme.motionFast);
    }
  });
}
