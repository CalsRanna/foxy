import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  testWidgets(
    'List toolbar keeps the header separate and wraps conditions on narrow pages',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(1100, 600);
      addTearDown(tester.view.reset);
      var filtered = 0;
      int? jumpedPage;
      await tester.pumpWidget(
        ShadApp(
          home: Scaffold(
            body: FoxyListPageScaffold(
              title: '生物列表',
              filterButton: FoxyButton.outline(
                onPressed: () => filtered++,
                child: const Text('筛选'),
              ),
              conditions: [
                FoxyButton.ghost(onPressed: () {}, child: const Text('名称 巡林')),
              ],
              child: FoxyTableSection(
                onCreate: () {},
                page: 1,
                total: 120,
                onPageChange: (page) => jumpedPage = page,
                table: const SizedBox.expand(child: Text('table body')),
              ),
            ),
          ),
        ),
      );

      final filter = find.widgetWithText(ShadButton, '筛选');
      final create = find.widgetWithText(ShadButton, '新增');
      final badge = find.widgetWithText(ShadButton, '名称 巡林');
      final pager = find.byType(FoxyPagination);
      expect(find.byType(ShadCard), findsNothing);
      expect(
        tester.getBottomLeft(find.text('生物列表')).dy,
        lessThan(tester.getTopLeft(create).dy),
      );
      expect(tester.getCenter(filter).dy, tester.getCenter(create).dy);
      expect(tester.getCenter(filter).dy, tester.getCenter(badge).dy);
      expect(tester.getCenter(filter).dy, tester.getCenter(pager).dy);
      expect(
        tester.getTopRight(filter).dx,
        lessThan(tester.getTopLeft(badge).dx),
      );
      expect(
        tester.getTopRight(badge).dx,
        lessThan(tester.getTopLeft(pager).dx),
      );
      await tester.tap(filter);
      expect(filtered, 1);

      tester.view.physicalSize = const Size(480, 600);
      await tester.pumpAndSettle();
      expect(
        tester.getTopLeft(badge).dy,
        greaterThan(tester.getBottomLeft(filter).dy),
      );
      expect(
        tester.getBottomLeft(badge).dy,
        lessThan(tester.getTopLeft(find.text('table body')).dy),
      );
      await tester.tap(find.text('2'));
      expect(jumpedPage, 2);
    },
  );

  testWidgets(
    'FoxyTableSection renders no card and adds vertical padding only inside a tab style',
    (tester) async {
      var created = 0;
      int? jumpedPage;

      await tester.pumpWidget(
        ShadApp(
          home: Scaffold(
            body: FoxyTableSection(
              onCreate: () => created++,
              page: 1,
              total: 120,
              onPageChange: (page) => jumpedPage = page,
              table: const SizedBox.expand(child: Text('list table')),
            ),
          ),
        ),
      );

      expect(find.byType(ShadCard), findsNothing);
      final listRect = tester.getRect(find.byType(Column).first);
      expect(listRect.top, 0);
      expect(listRect.bottom, tester.getSize(find.byType(Scaffold)).height);

      await tester.tap(find.widgetWithText(ShadButton, '新增'));
      await tester.tap(find.text('2'));
      expect(created, 1);
      expect(jumpedPage, 2);

      await tester.pumpWidget(
        ShadApp(
          home: Scaffold(
            body: FoxyTabStyle(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: FoxyTheme.spacingLg,
              ),
              child: FoxyTableSection(
                createLabel: '开始体检',
                createEnabled: false,
                onCreate: () => created++,
                page: 1,
                total: 0,
                onPageChange: (_) {},
                table: const SizedBox.expand(child: Text('sub table')),
              ),
            ),
          ),
        ),
      );

      expect(find.byType(ShadCard), findsNothing);
      final subRect = tester.getRect(find.byType(Column).first);
      expect(subRect.top, FoxyTheme.spacingLg);
      expect(
        subRect.bottom,
        tester.getSize(find.byType(Scaffold)).height - FoxyTheme.spacingLg,
      );
      expect(
        tester
            .widget<ShadButton>(find.widgetWithText(ShadButton, '开始体检'))
            .enabled,
        isFalse,
      );
    },
  );

  testWidgets(
    'List titles are centered vertically while detail titles sit close to tabs',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(1000, 600);
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        ShadApp(
          home: Scaffold(
            body: FoxyListPageScaffold(
              title: '生物列表',
              filterButton: const SizedBox(),
              conditions: const [],
              child: const SizedBox.expand(),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final listHeader = find.byType(FoxyPageHeader);
      expect(
        tester.getSize(listHeader).height,
        FoxyTheme.buttonSizeMd + 2 * FoxyTheme.spacingLg,
      );
      expect(
        tester.getCenter(find.byType(FoxyHeader)).dy,
        tester.getCenter(listHeader).dy,
      );
      final listDecoration =
          tester
                  .widget<Container>(
                    find
                        .descendant(
                          of: listHeader,
                          matching: find.byType(Container),
                        )
                        .first,
                  )
                  .decoration
              as BoxDecoration;
      expect(
        listDecoration.color,
        FoxyTheme.colorsOf(tester.element(listHeader)).card,
      );
      expect(
        (listDecoration.border! as Border).bottom.color,
        FoxyTheme.colorsOf(tester.element(listHeader)).border,
      );

      await tester.pumpWidget(
        ShadApp(
          home: Scaffold(
            body: FoxyDetailPageLayout(
              title: '生物详情',
              persistedKey: 1,
              recordKey: '#1',
              child: FoxyTab(
                tabs: const [Text('基本信息')],
                contents: const [SizedBox.expand()],
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(
        tester.getSize(find.byType(FoxyPageHeader)).height,
        FoxyTheme.spacingLg + FoxyTheme.buttonSizeMd + FoxyTheme.spacingXs,
      );
    },
  );
}
