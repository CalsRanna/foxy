import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/entity/activity_log_entity.dart';
import 'package:foxy/model/activity_log_details.dart';
import 'package:foxy/page/dashboard/component/activity_sql_export_dialog.dart';
import 'package:foxy/page/dashboard/component/trend.dart';
import 'package:foxy/use_case/activity_log/activity_sql_exporter.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  tearDown(() async {
    await GetIt.instance.reset();
  });

  testWidgets(
    'Trend omits batch export button and single SQL export dialog left-aligns iconless copy and save buttons',
    (tester) async {
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final activity = ActivityLogEntity(
        id: 11,
        module: 'game_tele',
        actionType: ActivityActionType.update,
        entityName: 'Stormwind',
        createdAt: DateTime(2026, 11, 30, 11, 0, 0),
        details: const ActivityLogDetails([
          ActivityRowChange(
            table: 'game_tele',
            beforeKey: {'id': 1},
            afterKey: {'id': 1},
            changes: {'map': ActivityFieldChange(0, 1)},
          ),
        ]),
      );

      GetIt.instance.registerSingleton<ExportActivitySqlUseCase>(
        _FakeExportActivitySqlUseCase(),
      );

      await tester.pumpWidget(
        ShadApp(
          home: Scaffold(body: Trend(activities: [activity])),
        ),
      );

      // Trend card does not expose a batch SQL export button.
      expect(find.text('导出 SQL'), findsNothing);

      // Open the activity detail dialog, then open single SQL export.
      await tester.tap(find.text('更新 Stormwind · 1 个字段'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('导出 SQL'));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      final dialog = find.byType(ActivitySqlExportDialog);
      expect(dialog, findsOneWidget);
      expect(
        find.descendant(of: dialog, matching: find.text('导出 SQL')),
        findsOneWidget,
      );
      expect(find.textContaining('`game_tele`'), findsOneWidget);

      final copyButton = find.ancestor(
        of: find.descendant(of: dialog, matching: find.text('复制 SQL')),
        matching: find.byType(ShadButton),
      );
      final saveButton = find.ancestor(
        of: find.descendant(of: dialog, matching: find.text('另存为')),
        matching: find.byType(ShadButton),
      );
      final closeButton = find.ancestor(
        of: find.descendant(of: dialog, matching: find.text('关闭')),
        matching: find.byType(ShadButton),
      );

      expect(
        find.descendant(of: copyButton, matching: find.byType(Icon)),
        findsNothing,
      );
      expect(
        find.descendant(of: saveButton, matching: find.byType(Icon)),
        findsNothing,
      );

      final copyRect = tester.getRect(copyButton);
      final saveRect = tester.getRect(saveButton);
      final closeRect = tester.getRect(closeButton);
      expect(saveRect.left, greaterThanOrEqualTo(closeRect.right));
      expect(closeRect.left - copyRect.right, greaterThan(40));
    },
  );
}

class _FakeExportActivitySqlUseCase extends ExportActivitySqlUseCase {
  @override
  Future<ActivitySqlExportResult> execute(
    Iterable<ActivityLogEntity> logs, {
    ActivitySqlExportOptions options = const ActivitySqlExportOptions(),
    DateTime? exportedAt,
  }) {
    return ActivitySqlExporter.export(
      logs,
      options: options,
      exportedAt: exportedAt,
      fetchRow: (_, _) async => null,
    );
  }
}
