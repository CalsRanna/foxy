import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/catalog/feature_entity.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/shell/page/component/foxy_feature_card.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  final feature = FeatureEntity(
    menu: RouterMenu.itemTemplate,
    name: '物品模板',
    description: '管理游戏内的装备、消耗品与任务物品。',
    isPinned: false,
    isFavorite: false,
    sortOrder: 0,
  );

  Widget wrap(Widget child, {bool disableAnimations = false}) {
    return MediaQuery(
      data: MediaQueryData(disableAnimations: disableAnimations),
      child: ShadApp(
        theme: FoxyTheme.light(),
        home: Scaffold(
          body: Center(child: SizedBox(width: 280, height: 140, child: child)),
        ),
      ),
    );
  }

  testWidgets(
    'FoxyFeatureCard supports keyboard focus, visible focus border, single activation, and nested action focus',
    (tester) async {
      var tapped = 0;
      var pinned = 0;
      var favorited = 0;

      await tester.pumpWidget(
        wrap(
          FoxyFeatureCard(
            feature: feature,
            onTap: () => tapped++,
            onTogglePinned: () => pinned++,
            onToggleFavorite: () => favorited++,
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Action icons are hidden before hover or focus.
      expect(find.byIcon(HugeIcons.strokeRoundedPin), findsNothing);
      expect(find.byIcon(HugeIcons.strokeRoundedStar), findsNothing);

      // Tab focuses the card, updates border highlight, and reveals pin/favorite buttons.
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      expect(find.byIcon(HugeIcons.strokeRoundedPin), findsOneWidget);
      expect(find.byIcon(HugeIcons.strokeRoundedStar), findsOneWidget);

      final colors = FoxyTheme.colorsOf(
        tester.element(find.byType(FoxyFeatureCard)),
      );
      final focusedCard = tester.widget<ShadCard>(find.byType(ShadCard));
      expect(
        focusedCard.border?.top?.color,
        colors.ring.withValues(alpha: FoxyTheme.alphaStrong),
      );

      // Pressing Enter activates the card once.
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pump();
      expect(tapped, 1);
      expect(pinned, 0);

      // Tab moves into the Pin button; Space triggers only pin, never card onTap.
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.space);
      await tester.pump();
      expect(pinned, 1);
      expect(tapped, 1);

      // Tab moves into the Favorite button; Enter triggers only favorite.
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pump();
      expect(favorited, 1);
      expect(tapped, 1);

      // Mouse tap still opens the card once.
      await tester.tap(find.text('物品模板'));
      await tester.pump();
      expect(tapped, 2);
    },
  );

  testWidgets('Seamless FoxyFeatureCard respects reduced motion preference', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        FoxyFeatureCard(feature: feature, seamless: true, onTap: () {}),
        disableAnimations: true,
      ),
    );
    await tester.pumpAndSettle();
    expect(
      tester.widget<AnimatedContainer>(find.byType(AnimatedContainer)).duration,
      Duration.zero,
    );

    // The idle seamless tile stays transparent so the parent card surface
    // shows through without a mid-grey fade.
    final colors = FoxyTheme.colorsOf(
      tester.element(find.byType(FoxyFeatureCard)),
    );
    final hoverSurface = colors.muted.withValues(alpha: FoxyTheme.alphaStrong);
    final idleContainer = tester.widget<AnimatedContainer>(
      find.byType(AnimatedContainer),
    );
    expect(
      (idleContainer.decoration as BoxDecoration).color,
      hoverSurface.withValues(alpha: 0),
    );

    // Keyboard focus shows a focus ring in seamless mode too.
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    final container = tester.widget<AnimatedContainer>(
      find.byType(AnimatedContainer),
    );
    expect(container.foregroundDecoration, isNotNull);

    await tester.pumpWidget(
      wrap(
        FoxyFeatureCard(feature: feature, seamless: true, onTap: () {}),
        disableAnimations: false,
      ),
    );
    await tester.pumpAndSettle();
    expect(
      tester.widget<AnimatedContainer>(find.byType(AnimatedContainer)).duration,
      FoxyTheme.motionFast,
    );
  });
}
