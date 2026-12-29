import 'dart:ui' show PointerDeviceKind;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/activity_log/page/activity_log_detail.dart';
import 'package:foxy/feature/shell/page/dashboard/component/trend.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  testWidgets(
    'conditional values use the context on their own side of the edit',
    (tester) async {
      Future<void> show(ActivityRowChange row) async {
        final activity = ActivityLogEntity(
          module: row.table,
          actionType: ActivityActionType.update,
          entityName: '测试',
          createdAt: DateTime(2026),
          details: ActivityLogDetails([row]),
        );
        await tester.pumpWidget(
          ShadApp(
            home: Scaffold(body: ActivityLogDetail(activity: activity)),
          ),
        );
        await tester.pumpAndSettle();
      }

      await show(
        const ActivityRowChange(
          table: 'item_template',
          beforeKey: {'entry': 9},
          afterKey: {'entry': 9},
          changes: {
            'class': ActivityFieldChange(2, 4),
            'subclass': ActivityFieldChange(1, 2),
            'Map': ActivityFieldChange(0, 530),
          },
        ),
      );
      for (final label in ['双手斧 (1)', '皮甲 (2)', '不限地图 (0)', '530']) {
        expect(find.text(label, findRichText: true), findsOneWidget);
      }

      await show(
        const ActivityRowChange(
          table: 'creature_immunities',
          beforeKey: {'ID': 7},
          afterKey: {'ID': 7},
          changes: {'Auras': ActivityFieldChange('1,9999', 'bad')},
        ),
      );
      expect(
        find.text(
          '${FoxyTexts.chinese.resolve(SpellEnums.spellAuraTypeOptions[1]!)}、9999 (1,9999)',
          findRichText: true,
        ),
        findsOneWidget,
      );
      expect(find.text('bad', findRichText: true), findsOneWidget);

      await show(
        const ActivityRowChange(
          table: 'item_template',
          beforeKey: {'entry': 9},
          afterKey: {'entry': 9},
          beforeRow: {'Class': '4'},
          changes: {'subclass': ActivityFieldChange(1, 2)},
        ),
      );
      expect(find.text('布甲 (1)', findRichText: true), findsOneWidget);
      expect(find.text('2', findRichText: true), findsOneWidget);
      expect(find.text('皮甲 (2)', findRichText: true), findsNothing);

      await show(
        const ActivityRowChange(
          table: 'foxy.dbc_spell',
          beforeKey: {'ID': 123},
          afterKey: {'ID': 123},
          beforeRow: {'Effect0': 6},
          afterRow: {'Effect0': 6},
          changes: {
            'EffectAura0': ActivityFieldChange(29, 80),
            'EffectMiscValue0': ActivityFieldChange(-2, 2),
            'EffectMiscValue1': ActivityFieldChange(0, -2),
          },
        ),
      );
      expect(find.text('全部属性（-2）', findRichText: true), findsOneWidget);
      expect(find.text('耐力 (2)', findRichText: true), findsOneWidget);
      expect(find.text('-2', findRichText: true), findsOneWidget);

      await show(
        const ActivityRowChange(
          table: 'foxy.dbc_achievement',
          beforeKey: {'ID': 1},
          afterKey: {'ID': 1},
          changes: {'Instance_ID': ActivityFieldChange(-1, 0)},
        ),
      );
      expect(find.text('不限地图 (-1)', findRichText: true), findsOneWidget);
      expect(find.text('0', findRichText: true), findsOneWidget);

      await show(
        const ActivityRowChange(
          table: 'disables',
          beforeKey: {'sourceType': 0, 'entry': 9},
          afterKey: {'sourceType': 0, 'entry': 9},
          changes: {'flags': ActivityFieldChange(0, 1)},
        ),
      );
      expect(find.textContaining('禁用玩家施放', findRichText: true), findsOneWidget);

      await show(
        const ActivityRowChange(
          table: 'disables',
          beforeKey: {'sourceType': 0, 'entry': 9},
          afterKey: {'sourceType': 2, 'entry': 9},
          changes: {'flags': ActivityFieldChange(0, 1)},
        ),
      );
      expect(find.textContaining('禁用玩家施放', findRichText: true), findsNothing);
      expect(find.text('1', findRichText: true), findsOneWidget);
    },
  );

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
      await tester.tap(summary);
      await tester.pumpAndSettle();

      expect(dialog, findsOneWidget);
      for (final value in [
        '更新 巡逻兵',
        '生物模板 · 来源世界库未知 · 2026-11-23 12:34:56 · 2 个字段',
        'creature_template',
        'entry=123',
        '最低等级',
        'minlevel',
        '12',
        '15',
        '- old',
        '+ new',
      ]) {
        expect(
          find.descendant(
            of: dialog,
            matching: find.text(value, findRichText: true),
          ),
          findsOneWidget,
        );
      }

      final rollback = find.widgetWithText(ShadButton, '撤销变更');
      expect(tester.widget<ShadButton>(rollback).enabled, isFalse);
      expect(
        find.ancestor(of: rollback, matching: find.byType(ShadTooltip)),
        findsOneWidget,
      );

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

  testWidgets(
    'Displays rollback ineligibility reason when disabled and omits it when eligible',
    (tester) async {
      final missingWorld = ActivityLogEntity(
        module: 'creature_template',
        actionType: ActivityActionType.update,
        entityName: '巡逻兵',
        createdAt: DateTime(2026, 11, 23),
        details: const ActivityLogDetails([
          ActivityRowChange(
            table: 'creature_template',
            beforeKey: {'entry': 123},
            afterKey: {'entry': 123},
            changes: {'minlevel': ActivityFieldChange(12, 15)},
          ),
        ]),
      );
      await tester.pumpWidget(
        ShadApp(
          home: Scaffold(body: ActivityLogDetail(activity: missingWorld)),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('历史动态未记录来源世界库，无法撤销'), findsNothing);
      final rollbackButton = find.widgetWithText(ShadButton, '撤销变更');
      expect(tester.widget<ShadButton>(rollbackButton).enabled, isFalse);

      final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
      addTearDown(gesture.removePointer);
      await gesture.addPointer(location: Offset.zero);
      await tester.pump();
      await gesture.moveTo(tester.getCenter(rollbackButton));
      await tester.pumpAndSettle();
      expect(find.text('历史动态未记录来源世界库，无法撤销'), findsOneWidget);

      await gesture.moveTo(Offset.zero);
      await tester.pumpAndSettle();

      final missingSnapshot = ActivityLogEntity(
        worldDatabase: 'acore_world',
        module: 'creature_template',
        actionType: ActivityActionType.create,
        entityName: '新卫兵',
        createdAt: DateTime(2026, 11, 23),
        details: const ActivityLogDetails([
          ActivityRowChange(
            table: 'creature_template',
            beforeKey: null,
            afterKey: {'entry': 124},
          ),
        ]),
      );
      await tester.pumpWidget(
        ShadApp(
          home: Scaffold(body: ActivityLogDetail(activity: missingSnapshot)),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('该条动态缺少新增时的快照，无法安全撤销'), findsNothing);
      expect(tester.widget<ShadButton>(rollbackButton).enabled, isFalse);
      await gesture.moveTo(tester.getCenter(rollbackButton));
      await tester.pumpAndSettle();
      expect(find.text('该条动态缺少新增时的快照，无法安全撤销'), findsOneWidget);

      await gesture.moveTo(Offset.zero);
      await tester.pumpAndSettle();

      final eligible = ActivityLogEntity(
        worldDatabase: 'acore_world',
        module: 'creature_template',
        actionType: ActivityActionType.update,
        entityName: '巡逻兵',
        createdAt: DateTime(2026, 11, 23),
        details: const ActivityLogDetails([
          ActivityRowChange(
            table: 'creature_template',
            beforeKey: {'entry': 123},
            afterKey: {'entry': 123},
            changes: {'minlevel': ActivityFieldChange(12, 15)},
          ),
        ]),
      );
      await tester.pumpWidget(
        ShadApp(
          home: Scaffold(body: ActivityLogDetail(activity: eligible)),
        ),
      );
      await tester.pumpAndSettle();

      await gesture.moveTo(tester.getCenter(rollbackButton));
      await tester.pumpAndSettle();
      expect(find.text('历史动态未记录来源世界库，无法撤销'), findsNothing);
      expect(find.text('该条动态缺少新增时的快照，无法安全撤销'), findsNothing);
      expect(tester.widget<ShadButton>(rollbackButton).enabled, isTrue);
    },
  );

  testWidgets(
    'Trend item supports keyboard focus, visible focus border, single Enter open, and reduced motion',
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
            changes: {'minlevel': ActivityFieldChange(12, 15)},
          ),
        ]),
      );

      Widget buildTrend({required bool disableAnimations}) {
        return MediaQuery(
          data: MediaQueryData(disableAnimations: disableAnimations),
          child: ShadApp(
            theme: FoxyTheme.light(),
            home: Scaffold(body: Trend(activities: [activity])),
          ),
        );
      }

      await tester.pumpWidget(buildTrend(disableAnimations: true));
      await tester.pumpAndSettle();
      expect(
        tester
            .widget<AnimatedContainer>(find.byType(AnimatedContainer))
            .duration,
        Duration.zero,
      );

      await tester.pumpWidget(buildTrend(disableAnimations: false));
      await tester.pumpAndSettle();
      expect(
        tester
            .widget<AnimatedContainer>(find.byType(AnimatedContainer))
            .duration,
        FoxyTheme.motionFast,
      );

      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      expect(
        tester
            .widget<AnimatedContainer>(find.byType(AnimatedContainer))
            .foregroundDecoration,
        isNotNull,
      );

      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(find.byType(ShadDialog), findsOneWidget);
    },
  );

  testWidgets(
    'Collapsed multiline diff toggle supports keyboard focus and Space expansion',
    (tester) async {
      final beforeLines = [
        'header',
        ...List.filled(10, 'same line'),
        'before tail',
      ];
      final afterLines = [
        'header',
        ...List.filled(10, 'same line'),
        'after tail',
      ];
      final activity = ActivityLogEntity(
        module: 'quest_template',
        actionType: ActivityActionType.update,
        entityName: '测试任务',
        createdAt: DateTime(2026, 11, 23),
        details: ActivityLogDetails([
          ActivityRowChange(
            table: 'quest_template',
            beforeKey: {'ID': 1},
            afterKey: {'ID': 1},
            changes: {
              'LogDescription': ActivityFieldChange(
                beforeLines.join('\n'),
                afterLines.join('\n'),
              ),
            },
          ),
        ]),
      );

      await tester.pumpWidget(
        ShadApp(
          theme: FoxyTheme.light(),
          home: Scaffold(body: ActivityLogDetail(activity: activity)),
        ),
      );
      await tester.pumpAndSettle();

      final toggleText = find.textContaining('展开');
      expect(toggleText, findsOneWidget);

      Focus.of(tester.element(toggleText)).requestFocus();
      await tester.pump();
      // Send a non-activating key to ensure traditional focus highlight mode.
      await tester.sendKeyEvent(LogicalKeyboardKey.shiftLeft);
      await tester.pump();
      expect(
        find.ancestor(
          of: toggleText,
          matching: find.byWidgetPredicate(
            (w) => w is Container && w.foregroundDecoration != null,
          ),
        ),
        findsOneWidget,
      );

      await tester.sendKeyEvent(LogicalKeyboardKey.space);
      await tester.pumpAndSettle();
      expect(find.textContaining('展开'), findsNothing);
    },
  );
}
