import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/activity_log/page/activity_sql_export_dialog.dart';
import 'package:foxy/feature/activity_log/use_case/activity_sql_exporter.dart';
import 'package:foxy/feature/shell/page/dashboard/component/trend.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  tearDown(() async {
    await GetIt.instance.reset();
  });

  testWidgets('An activity opens its SQL preview with copy and save actions', (
    tester,
  ) async {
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

    await tester.tap(find.text('更新 Stormwind · 1 个字段'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('导出 SQL'));
    await tester.pumpAndSettle();

    final dialog = find.byType(ActivitySqlExportDialog);
    expect(dialog, findsOneWidget);
    expect(find.textContaining('`game_tele`'), findsOneWidget);

    for (final label in ['复制 SQL', '另存为']) {
      final action = find.widgetWithText(ShadButton, label);
      expect(tester.widget<ShadButton>(action).enabled, isTrue);
    }

    await tester.tap(find.descendant(of: dialog, matching: find.text('关闭')));
    await tester.pumpAndSettle();
    expect(dialog, findsNothing);
  });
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
    );
  }
}
