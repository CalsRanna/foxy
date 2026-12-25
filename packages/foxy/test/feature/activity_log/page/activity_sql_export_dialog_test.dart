import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/router/router.dart';
import 'package:foxy/feature/activity_log/page/activity_sql_export_dialog.dart';
import 'package:foxy/feature/activity_log/use_case/activity_sql_exporter.dart';
import 'package:foxy/feature/shell/page/dashboard/component/trend.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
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
        navigatorKey: FoxyRouter.router.navigatorKey,
        theme: FoxyTheme.light(),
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
    expect(find.textContaining('已跳过'), findsNothing);

    for (final label in ['复制 SQL', '另存为']) {
      final action = find.widgetWithText(ShadButton, label);
      expect(tester.widget<ShadButton>(action).enabled, isTrue);
    }
    for (final checkbox in tester.widgetList<ShadCheckbox>(
      find.descendant(of: dialog, matching: find.byType(ShadCheckbox)),
    )) {
      expect(checkbox.enabled, isTrue);
    }

    await tester.tap(find.descendant(of: dialog, matching: find.text('关闭')));
    await tester.pumpAndSettle();
    expect(dialog, findsNothing);
  });

  testWidgets(
    'Displays skippedCount and warnings for partial and fully skipped SQL exports',
    (tester) async {
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      GetIt.instance.registerSingleton<ExportActivitySqlUseCase>(
        _FakeExportActivitySqlUseCase(),
      );

      final partialActivity = ActivityLogEntity(
        id: 12,
        module: 'creature_template',
        actionType: ActivityActionType.update,
        entityName: '守卫组',
        createdAt: DateTime(2026, 11, 30, 12, 0, 0),
        details: const ActivityLogDetails([
          ActivityRowChange(
            table: 'creature_template',
            beforeKey: {'entry': 1},
            afterKey: {'entry': 1},
            changes: {'minlevel': ActivityFieldChange(10, 12)},
          ),
          ActivityRowChange(
            table: 'creature_template',
            beforeKey: null,
            afterKey: {'entry': 2},
          ),
        ]),
      );

      await tester.pumpWidget(
        ShadApp(
          navigatorKey: FoxyRouter.router.navigatorKey,
          theme: FoxyTheme.light(),
          home: Scaffold(
            body: Center(
              child: ActivitySqlExportDialog(activity: partialActivity),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('已跳过 1 条记录（已生成 1 条 SQL 语句）'), findsOneWidget);
      expect(
        find.text('已跳过 creature_template (entry=2)，缺少新增时的快照，无法还原原始数据'),
        findsOneWidget,
      );
      expect(find.textContaining('UPDATE `creature_template`'), findsOneWidget);
      expect(
        tester
            .widget<ShadButton>(find.widgetWithText(ShadButton, '复制 SQL'))
            .enabled,
        isTrue,
      );
      expect(
        tester
            .widget<ShadButton>(find.widgetWithText(ShadButton, '另存为'))
            .enabled,
        isTrue,
      );

      final allSkippedActivity = ActivityLogEntity(
        id: 13,
        module: 'creature_template',
        actionType: ActivityActionType.create,
        entityName: '缺少快照',
        createdAt: DateTime(2026, 11, 30, 12, 10, 0),
        details: const ActivityLogDetails([
          ActivityRowChange(
            table: 'creature_template',
            beforeKey: null,
            afterKey: {'entry': 3},
          ),
        ]),
      );

      await tester.pumpWidget(
        ShadApp(
          navigatorKey: FoxyRouter.router.navigatorKey,
          theme: FoxyTheme.light(),
          home: Scaffold(
            body: Center(
              child: ActivitySqlExportDialog(
                key: const ValueKey('all-skipped'),
                activity: allSkippedActivity,
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('已跳过 1 条记录，没有可导出的 SQL 语句'), findsOneWidget);
      expect(
        find.text('已跳过 creature_template (entry=3)，缺少新增时的快照，无法还原原始数据'),
        findsOneWidget,
      );
      expect(find.text('所有变更均已跳过，当前没有可导出的 SQL 语句。'), findsOneWidget);
      expect(
        tester
            .widget<ShadButton>(find.widgetWithText(ShadButton, '复制 SQL'))
            .enabled,
        isFalse,
      );
      expect(
        tester
            .widget<ShadButton>(find.widgetWithText(ShadButton, '另存为'))
            .enabled,
        isFalse,
      );
    },
  );

  testWidgets(
    'Disables option checkboxes after an unrecoverable SQL export error',
    (tester) async {
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final useCase = _FailingExportActivitySqlUseCase();
      GetIt.instance.registerSingleton<ExportActivitySqlUseCase>(useCase);

      final activity = ActivityLogEntity(
        id: 14,
        worldDatabase: 'other_world',
        module: 'game_tele',
        actionType: ActivityActionType.update,
        entityName: 'Ironforge',
        createdAt: DateTime(2026, 11, 30, 12, 30, 0),
        details: const ActivityLogDetails([
          ActivityRowChange(
            table: 'game_tele',
            beforeKey: {'id': 2},
            afterKey: {'id': 2},
            changes: {'map': ActivityFieldChange(0, 1)},
          ),
        ]),
      );

      await tester.pumpWidget(
        ShadApp(
          navigatorKey: FoxyRouter.router.navigatorKey,
          theme: FoxyTheme.light(),
          home: Scaffold(
            body: Center(child: ActivitySqlExportDialog(activity: activity)),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(useCase.calls, 1);
      expect(find.text('错误'), findsOneWidget);
      await tester.tap(find.widgetWithText(ShadButton, '确定'));
      await tester.pumpAndSettle();

      expect(find.text('SQL 生成失败，请关闭后重试。'), findsOneWidget);

      final checkboxes = tester
          .widgetList<ShadCheckbox>(find.byType(ShadCheckbox))
          .toList();
      expect(checkboxes, hasLength(2));
      for (final checkbox in checkboxes) {
        expect(checkbox.enabled, isFalse);
      }
      expect(
        tester
            .widget<ShadButton>(find.widgetWithText(ShadButton, '复制 SQL'))
            .enabled,
        isFalse,
      );
      expect(
        tester
            .widget<ShadButton>(find.widgetWithText(ShadButton, '另存为'))
            .enabled,
        isFalse,
      );

      // Tapping disabled checkboxes must not trigger regeneration.
      await tester.tap(find.text('排除 DBC 表（仅导出世界库）'), warnIfMissed: false);
      await tester.tap(find.text('新增语句前附带 DELETE（幂等重放）'), warnIfMissed: false);
      await tester.pumpAndSettle();
      expect(useCase.calls, 1);
    },
  );
}

class _FailingExportActivitySqlUseCase extends ExportActivitySqlUseCase {
  var calls = 0;

  @override
  Future<ActivitySqlExportResult> execute(
    Iterable<ActivityLogEntity> logs, {
    ActivitySqlExportOptions options = const ActivitySqlExportOptions(),
    DateTime? exportedAt,
  }) async {
    calls++;
    throw const ActivityDatabaseException('cannot export a different world');
  }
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
