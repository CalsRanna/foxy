import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  testWidgets(
    'FoxyListPageLayout renders header, filter actions, and bounded child',
    (tester) async {
      var searched = 0;
      var reset = 0;

      await tester.pumpWidget(
        ShadApp(
          home: Scaffold(
            body: FoxyListPageLayout(
              title: '生物列表',
              filters: const [
                ShadInput(placeholder: Text('编号（entry）')),
                ShadInput(placeholder: Text('名称（name）')),
              ],
              onSearch: () => searched++,
              onReset: () => reset++,
              child: const Center(child: Text('table body')),
            ),
          ),
        ),
      );

      expect(find.text('生物列表'), findsOneWidget);
      expect(find.text('table body'), findsOneWidget);

      await tester.tap(find.widgetWithText(ShadButton, '查询'));
      await tester.tap(find.widgetWithText(ShadButton, '重置'));
      expect(searched, 1);
      expect(reset, 1);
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
}
