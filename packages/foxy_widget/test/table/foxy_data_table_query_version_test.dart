import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  testWidgets(
    'Changing queryVersion during pagination or search scrolls back to the first row',
    (tester) async {
      final controller = ScrollController();
      addTearDown(controller.dispose);
      await tester.pumpWidget(buildScrollableTable(0, controller));
      await tester.pumpAndSettle();

      // Scroll down a bit
      await tester.drag(find.byType(ShadTable), const Offset(0, -800));
      await tester.pumpAndSettle();
      expect(controller.offset, greaterThan(0));

      // Query version changes → back to the first row
      await tester.pumpWidget(buildScrollableTable(1, controller));
      await tester.pumpAndSettle();
      expect(controller.offset, 0);
    },
  );

  testWidgets(
    'Deleting or saving with the same queryVersion preserves scroll position',
    (tester) async {
      final controller = ScrollController();
      addTearDown(controller.dispose);
      await tester.pumpWidget(buildScrollableTable(0, controller));
      await tester.pumpAndSettle();

      await tester.drag(find.byType(ShadTable), const Offset(0, -800));
      await tester.pumpAndSettle();
      expect(controller.offset, greaterThan(0));

      // Data refresh: version unchanged → position kept
      await tester.pumpWidget(buildScrollableTable(0, controller));
      await tester.pumpAndSettle();
      expect(controller.offset, greaterThan(0));
    },
  );

  testWidgets('A shrink-wrapped table accepts queryVersion without throwing', (
    tester,
  ) async {
    await tester.pumpWidget(buildShrinkWrapTable(0));
    await tester.pumpAndSettle();
    await tester.pumpWidget(buildShrinkWrapTable(1));
    await tester.pumpAndSettle();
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

/// Builds a bounded-height (scrollable) paginated table; [controller] is
/// the external vertical scroll controller.
Widget buildScrollableTable(int queryVersion, ScrollController controller) {
  return ShadApp(
    home: Scaffold(
      body: Center(
        child: SizedBox(
          height: 200,
          child: FoxyDataTable<int>(
            queryVersion: queryVersion,
            verticalScrollController: controller,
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

/// Builds a shrinkWrap (non-scrolling) table, verifying the params do not
/// throw.
Widget buildShrinkWrapTable(int queryVersion) {
  return ShadApp(
    home: Scaffold(
      body: Center(
        child: FoxyDataTable<int>(
          queryVersion: queryVersion,
          shrinkWrap: true,
          rows: List.generate(3, (i) => i),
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
  );
}
