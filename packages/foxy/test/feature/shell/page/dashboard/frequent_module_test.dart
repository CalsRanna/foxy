import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/catalog/feature_entity.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/shell/page/component/foxy_feature_card.dart';
import 'package:foxy/feature/shell/page/dashboard/component/frequent_module.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  final texts = FoxyTexts.chinese;

  List<FeatureEntity> favorites({int count = 4}) => [
    for (final menu in const [
      RouterMenu.creatureTemplate,
      RouterMenu.itemTemplate,
      RouterMenu.questTemplate,
      RouterMenu.spell,
      RouterMenu.gameObjectTemplate,
    ].take(count))
      FeatureEntity(menu: menu, isFavorite: true),
  ];

  List<Row> gridRows(WidgetTester tester) => tester
      .widgetList<Row>(
        find.descendant(
          of: find.byType(FrequentModuleComponent),
          matching: find.byType(Row),
        ),
      )
      .where(
        (row) =>
            row.children.length == 3 &&
            row.children.every((child) => child is Expanded),
      )
      .toList();

  Border? cellRightBorder(Widget rowChild) {
    final cell = ((rowChild as Expanded).child as SizedBox).child;
    if (cell == null) return null;
    if (cell is FoxyFeatureCard) return cell.border;
    final decoration = (cell as DecoratedBox).decoration as BoxDecoration;
    return decoration.border as Border?;
  }

  Widget wrap(Widget child) {
    return ShadApp(
      theme: FoxyTheme.light(),
      home: Scaffold(
        body: Align(
          alignment: Alignment.topLeft,
          child: SizedBox(width: 900, child: child),
        ),
      ),
    );
  }

  testWidgets(
    'FrequentModuleComponent keeps the empty state without feature cards',
    (tester) async {
      await tester.pumpWidget(
        wrap(const FrequentModuleComponent(features: [])),
      );

      expect(
        find.text(texts.shell.frequentModule.commonFunctions),
        findsOneWidget,
      );
      expect(find.text(texts.shell.frequentModule.noFavorites), findsOneWidget);
      expect(find.byType(FoxyFeatureCard), findsNothing);
      expect(find.byType(ShadCard), findsOneWidget);
    },
  );

  testWidgets(
    'FrequentModuleComponent lays out favorites as a seamless three-column grid inside one card',
    (tester) async {
      final items = favorites();
      RouterMenu? tapped;
      await tester.pumpWidget(
        wrap(
          FrequentModuleComponent(
            features: items,
            onMenuTap: (menu) => tapped = menu,
          ),
        ),
      );

      // Only the outer DashboardCard renders a ShadCard.
      expect(find.byType(ShadCard), findsOneWidget);
      final cards = tester
          .widgetList<FoxyFeatureCard>(find.byType(FoxyFeatureCard))
          .toList();
      expect(cards, hasLength(4));
      expect(cards.every((card) => card.seamless), isTrue);
      expect(cards.every((card) => !card.showStatusIcons), isTrue);

      // The title divider plus one divider between the two rows.
      expect(find.byType(Divider), findsNWidgets(2));

      // Column borders separate neighbouring slots; the rightmost column has
      // none. Empty trailing slots keep the vertical rules of their columns.
      final colors = FoxyTheme.colorsOf(
        tester.element(find.byType(FrequentModuleComponent)),
      );
      final columnBorder = Border(right: BorderSide(color: colors.border));
      expect(cards[0].border, columnBorder);
      expect(cards[1].border, columnBorder);
      expect(cards[2].border, isNull);
      expect(cards[3].border, columnBorder);

      final first = tester.getRect(find.byType(FoxyFeatureCard).at(0));
      final second = tester.getRect(find.byType(FoxyFeatureCard).at(1));
      final third = tester.getRect(find.byType(FoxyFeatureCard).at(2));
      expect(first.height, 136);
      expect(first.width, second.width);
      expect(second.width, third.width);
      expect(first.top, second.top);
      expect(second.top, third.top);
      expect(first.right, second.left);
      expect(second.right, third.left);

      // The fourth favorite starts the second row in the first column.
      final fourth = tester.getRect(find.byType(FoxyFeatureCard).at(3));
      expect(fourth.top, greaterThan(first.bottom));
      expect(fourth.left, first.left);
      expect(fourth.width, first.width);

      await tester.tap(find.byType(FoxyFeatureCard).first);
      await tester.pump();
      expect(tapped, items.first.menu);
    },
  );

  for (final count in [1, 2, 4, 5]) {
    testWidgets(
      'FrequentModuleComponent keeps column rules in every row with $count favorites',
      (tester) async {
        await tester.pumpWidget(
          wrap(FrequentModuleComponent(features: favorites(count: count))),
        );

        final colors = FoxyTheme.colorsOf(
          tester.element(find.byType(FrequentModuleComponent)),
        );
        final columnBorder = Border(right: BorderSide(color: colors.border));

        final rows = gridRows(tester);
        expect(rows, hasLength((count / 3).ceil()));
        for (final row in rows) {
          expect(cellRightBorder(row.children[0]), columnBorder);
          expect(cellRightBorder(row.children[1]), columnBorder);
          expect(cellRightBorder(row.children[2]), isNull);
        }
      },
    );
  }
}
