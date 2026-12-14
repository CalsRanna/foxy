import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/activity_log/page/activity_log_detail.dart';
import 'package:foxy/feature/shell/page/dashboard/component/trend.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  testWidgets(
    'Clicking an activity opens a dismissible dialog with structured diffs',
    (tester) async {
      final activity = ActivityLogEntity(
        module: 'creature_template',
        actionType: ActivityActionType.update,
        entityName: '巡逻兵',
        createdAt: DateTime(2026, 11, 23, 12, 34, 56),
        details: const ActivityLogDetails([
          ActivityRowChange(
            table: 'creature_template',
            beforeKey: {'entry': 123},
            afterKey: {'entry': 123},
            changes: {
              'minlevel': ActivityFieldChange(12, 15),
              'description': ActivityFieldChange('common\nold', 'common\nnew'),
            },
          ),
        ]),
      );
      await tester.pumpWidget(
        ShadApp(
          home: Scaffold(body: Trend(activities: [activity])),
        ),
      );

      final summary = find.text('更新 巡逻兵 · 2 个字段');
      final dialog = find.byType(ShadDialog);
      expect(dialog, findsNothing);
      await tester.tap(summary);
      await tester.pumpAndSettle();

      expect(dialog, findsOneWidget);
      expect(
        find.descendant(of: dialog, matching: find.text('更新 巡逻兵')),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: dialog,
          matching: find.text('生物模板 · 来源世界库未知 · 2026-11-23 12:34:56 · 2 个字段'),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(of: dialog, matching: find.text('creature_template')),
        findsOneWidget,
      );
      expect(
        find.descendant(of: dialog, matching: find.text('entry=123')),
        findsOneWidget,
      );
      expect(
        find.descendant(of: dialog, matching: find.text('最低等级')),
        findsOneWidget,
      );
      expect(
        find.descendant(of: dialog, matching: find.text('minlevel')),
        findsOneWidget,
      );
      expect(
        find.descendant(of: dialog, matching: find.text('12')),
        findsOneWidget,
      );
      expect(
        find.descendant(of: dialog, matching: find.text('15')),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: dialog,
          matching: find.text('- old', findRichText: true),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: dialog,
          matching: find.text('+ new', findRichText: true),
        ),
        findsOneWidget,
      );

      final exportButton = find.ancestor(
        of: find.descendant(of: dialog, matching: find.text('导出 SQL')),
        matching: find.byType(ShadButton),
      );
      final rollbackButton = find.ancestor(
        of: find.descendant(of: dialog, matching: find.text('撤销变更')),
        matching: find.byType(ShadButton),
      );
      final closeButton = find.ancestor(
        of: find.descendant(of: dialog, matching: find.text('关闭')),
        matching: find.byType(ShadButton),
      );
      expect(
        find.descendant(of: exportButton, matching: find.byType(Icon)),
        findsNothing,
      );
      expect(
        find.descendant(of: rollbackButton, matching: find.byType(Icon)),
        findsNothing,
      );
      final exportRect = tester.getRect(exportButton);
      expect(tester.widget<ShadButton>(rollbackButton).enabled, isFalse);
      final rollbackRect = tester.getRect(rollbackButton);
      final closeRect = tester.getRect(closeButton);
      expect(rollbackRect.left, greaterThanOrEqualTo(closeRect.right));
      expect(closeRect.left - exportRect.right, greaterThan(40));

      await tester.tap(find.text('关闭'));
      await tester.pumpAndSettle();

      expect(dialog, findsNothing);
      expect(summary, findsOneWidget);
    },
  );

  testWidgets('Translates enum values and renders bitwise diffs for flags', (
    tester,
  ) async {
    final activity = ActivityLogEntity(
      module: 'creature_template',
      actionType: ActivityActionType.update,
      entityName: '暴风城卫兵',
      createdAt: DateTime(2026, 11, 23, 8, 0, 0),
      details: const ActivityLogDetails([
        ActivityRowChange(
          table: 'creature_template',
          beforeKey: {'entry': 68},
          afterKey: {'entry': 68},
          changes: {
            'MovementType': ActivityFieldChange(0, 2),
            'dynamicflags': ActivityFieldChange(1, 262),
          },
        ),
      ]),
    );
    await tester.pumpWidget(
      ShadApp(
        home: Scaffold(body: ActivityLogDetail(activity: activity)),
      ),
    );

    expect(find.text('默认移动方式'), findsOneWidget);
    expect(find.text('静止 (0)'), findsOneWidget);
    expect(find.text('路径点 (2)'), findsOneWidget);

    expect(find.text('动态标志'), findsOneWidget);
    expect(find.text('+ 追踪单位', findRichText: true), findsOneWidget);
    expect(find.text('+ 已标记', findRichText: true), findsOneWidget);
    expect(find.text('+ 0x100', findRichText: true), findsOneWidget);
    expect(find.text('- 可拾取', findRichText: true), findsOneWidget);
    expect(find.text('1 → 262'), findsOneWidget);
  });

  testWidgets('Collapses long unchanged diff context and expands on tap', (
    tester,
  ) async {
    final beforeLines = [
      'header',
      ...List.filled(10, 'same line'),
      'old footer',
    ];
    final afterLines = [
      'header',
      ...List.filled(10, 'same line'),
      'new footer',
    ];
    final activity = ActivityLogEntity(
      module: 'quest_template',
      actionType: ActivityActionType.update,
      entityName: '长文本任务',
      createdAt: DateTime(2026, 11, 23, 9, 0, 0),
      details: ActivityLogDetails([
        ActivityRowChange(
          table: 'quest_template',
          beforeKey: const {'ID': 100},
          afterKey: const {'ID': 100},
          changes: {
            'QuestDescription': ActivityFieldChange(
              beforeLines.join('\n'),
              afterLines.join('\n'),
            ),
          },
        ),
      ]),
    );
    await tester.pumpWidget(
      ShadApp(
        home: Scaffold(body: ActivityLogDetail(activity: activity)),
      ),
    );

    expect(find.text('展开 9 行未变更内容'), findsOneWidget);
    expect(find.text('  header', findRichText: true), findsNothing);
    expect(find.text('- old footer', findRichText: true), findsOneWidget);
    expect(find.text('+ new footer', findRichText: true), findsOneWidget);

    await tester.tap(find.text('展开 9 行未变更内容'));
    await tester.pumpAndSettle();

    expect(find.text('展开 9 行未变更内容'), findsNothing);
    expect(find.text('  header', findRichText: true), findsOneWidget);
  });

  testWidgets(
    'Renders copy source row, create/delete rows, and empty detail state',
    (tester) async {
      final copyActivity = ActivityLogEntity(
        module: 'creature_template',
        actionType: ActivityActionType.copy,
        entityName: '精英巡逻兵',
        createdAt: DateTime(2026, 11, 23, 10, 0, 0),
        details: const ActivityLogDetails(
          [
            ActivityRowChange(
              table: 'creature_template',
              beforeKey: null,
              afterKey: {'entry': 124},
            ),
          ],
          sourceKey: {'entry': 123},
        ),
      );
      await tester.pumpWidget(
        ShadApp(
          home: Scaffold(body: ActivityLogDetail(activity: copyActivity)),
        ),
      );

      expect(find.text('复制来源'), findsOneWidget);
      expect(find.text('entry=123'), findsOneWidget);
      expect(find.text('entry=124'), findsOneWidget);
      expect(find.text('已写入新记录（未记录字段级初始值）'), findsOneWidget);

      final emptyActivity = ActivityLogEntity(
        module: 'item_template',
        actionType: ActivityActionType.delete,
        entityName: '旧武器',
        createdAt: DateTime(2026, 11, 23, 11, 0, 0),
      );
      await tester.pumpWidget(
        ShadApp(
          home: Scaffold(body: ActivityLogDetail(activity: emptyActivity)),
        ),
      );

      expect(find.text('暂无变更明细'), findsOneWidget);
      expect(find.text('该条动态未记录字段级变更明细'), findsOneWidget);
    },
  );

  testWidgets(
    'Long diffs scroll in narrow windows and the close button remains clickable',
    (tester) async {
      await tester.binding.setSurfaceSize(const Size(400, 320));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final activity = ActivityLogEntity(
        module: 'creature_template',
        actionType: ActivityActionType.update,
        entityName: '巡逻兵',
        createdAt: DateTime(2026, 11, 23),
        details: ActivityLogDetails([
          ActivityRowChange(
            table: 'creature_template',
            beforeKey: const {'entry': 123},
            afterKey: const {'entry': 123},
            changes: {
              'description': ActivityFieldChange(
                List.filled(40, '旧行').join('\n'),
                List.filled(40, '新行').join('\n'),
              ),
            },
          ),
        ]),
      );
      await tester.pumpWidget(
        ShadApp(
          home: Scaffold(body: Trend(activities: [activity])),
        ),
      );
      await tester.tap(find.text('更新 巡逻兵 · 1 个字段'));
      await tester.pumpAndSettle();

      final scrollable = find.descendant(
        of: find.byType(ShadDialog),
        matching: find.byType(Scrollable),
      );
      final position = tester.state<ScrollableState>(scrollable).position;
      expect(position.maxScrollExtent, greaterThan(0));
      await tester.drag(scrollable, const Offset(0, -150));
      await tester.pumpAndSettle();
      expect(position.pixels, greaterThan(0));

      await tester.tap(find.text('关闭'));
      await tester.pumpAndSettle();
      expect(find.byType(ShadDialog), findsNothing);
    },
  );
}
