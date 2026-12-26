import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  testWidgets(
    'Changing queryVersion during pagination or search scrolls back to the first row',
    (tester) async {
      await tester.pumpWidget(buildScrollableTable(0));
      await tester.pumpAndSettle();

      // Scroll down a bit
      final scroll = tester
          .widget<ShadTable>(find.byType(ShadTable))
          .verticalScrollController!;
      await tester.drag(find.byType(ShadTable), const Offset(0, -800));
      await tester.pumpAndSettle();
      expect(scroll.offset, greaterThan(0));

      // Query version changes → back to the first row
      await tester.pumpWidget(buildScrollableTable(1));
      await tester.pumpAndSettle();
      expect(scroll.offset, 0);
    },
  );

  testWidgets(
    'Deleting or saving with the same queryVersion preserves scroll position',
    (tester) async {
      await tester.pumpWidget(buildScrollableTable(0));
      await tester.pumpAndSettle();

      final scroll = tester
          .widget<ShadTable>(find.byType(ShadTable))
          .verticalScrollController!;
      await tester.drag(find.byType(ShadTable), const Offset(0, -800));
      await tester.pumpAndSettle();
      expect(scroll.offset, greaterThan(0));

      final previous = scroll.offset;
      // Data refresh: version unchanged → position kept
      await tester.pumpWidget(buildScrollableTable(0));
      await tester.pumpAndSettle();
      expect(scroll.offset, previous);
    },
  );

  testWidgets('The header stays fixed when data rows scroll', (tester) async {
    await tester.pumpWidget(buildScrollableTable(0));
    await tester.pumpAndSettle();
    final header = find.text('编号');
    final top = tester.getTopLeft(header);
    await tester.drag(find.byType(ShadTable), const Offset(0, -800));
    await tester.pumpAndSettle();
    expect(find.text('行0').hitTestable(), findsNothing);
    expect(tester.getTopLeft(header), top);
  });

  testWidgets(
    'Loading overlays existing rows without collapsing table height',
    (tester) async {
      await tester.pumpWidget(
        ShadApp(
          home: Scaffold(
            body: SizedBox(
              height: 300,
              child: FoxyDataTable<int>(
                loading: true,
                rows: const [1, 2, 3],
                columns: [
                  FoxyTableColumn.fixed(
                    label: '编号',
                    width: 120,
                    cell: (_, value) => Text('行$value'),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
      await tester.pump();

      expect(find.text('行1'), findsOneWidget);
      expect(find.byType(FoxyLoadingIndicator), findsOneWidget);
      expect(tester.getSize(find.byType(FoxyDataTable<int>)).height, 300);
    },
  );
}

Widget buildScrollableTable(int queryVersion) {
  return ShadApp(
    home: Scaffold(
      body: Center(
        child: SizedBox(
          height: 200,
          child: FoxyDataTable<int>(
            queryVersion: queryVersion,
            rows: List.generate(100, (i) => i),
            columns: [
              FoxyTableColumn.fixed(
                label: '编号',
                width: 120,
                cell: (_, value) => Text('行$value'),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
