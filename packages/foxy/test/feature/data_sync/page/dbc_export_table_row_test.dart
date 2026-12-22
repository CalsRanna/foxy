import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/data_sync/model/dbc_export_item.dart';
import 'package:foxy/feature/data_sync/page/dbc_export_table_row.dart';
import 'package:foxy/feature/data_sync/page/dbc_table_select_list.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  testWidgets(
    'Clicking an available row or checkbox toggles it once and failed rows cannot be selected',
    (tester) async {
      final selection = <bool>[];
      final item = DbcExportItem(definition: DbcDefinitions.all.first);
      final failed = DbcExportItem(
        definition: DbcDefinitions.all[1],
        countError: '计数失败',
        selected: false,
      );
      await tester.pumpWidget(
        ShadApp(
          home: Scaffold(
            body: Column(
              children: [
                DbcExportTableRow(item: item, onChanged: selection.add),
                DbcExportTableRow(item: failed, onChanged: selection.add),
              ],
            ),
          ),
        ),
      );

      await tester.tap(find.text(item.dbcFileName));
      expect(selection, [false]);
      await tester.tap(find.byType(ShadCheckbox).first);
      expect(selection, [false, false]);
      await tester.tap(find.text(failed.dbcFileName));
      expect(selection, [false, false]);
      expect(
        tester.widget<ShadCheckbox>(find.byType(ShadCheckbox).last).enabled,
        isFalse,
      );
    },
  );

  testWidgets('Selecting a DBC file notifies the list with its item', (
    tester,
  ) async {
    final selected = <DbcExportItem>[];
    final item = DbcExportItem(definition: DbcDefinitions.all.first);
    await tester.pumpWidget(
      ShadApp(
        home: Scaffold(
          body: SizedBox(
            width: 600,
            child: DbcTableSelectList(items: [item], onToggle: selected.add),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text(item.dbcFileName));
    expect(selected, [item]);
  });
}
