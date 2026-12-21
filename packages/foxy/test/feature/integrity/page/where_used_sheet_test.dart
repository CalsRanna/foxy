import 'dart:async';
import 'dart:ui' show PointerDeviceKind;

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/catalog/foxy_shortcut.dart';
import 'package:foxy/app/catalog/reference_graph.dart';
import 'package:foxy/app/router/route_resolver.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/integrity/model/where_used_models.dart';
import 'package:foxy/feature/integrity/page/where_used_action_button.dart';
import 'package:foxy/feature/integrity/page/where_used_sheet.dart';
import 'package:foxy/feature/integrity/use_case/where_used_query_use_case.dart';
import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  const resolver = RouteResolver();

  Widget wrapApp(Widget child) {
    final theme = FoxyTheme.light();
    return ShadApp(
      theme: theme,
      home: Scaffold(body: child),
    );
  }

  group('WhereUsedActionButton', () {
    final graph = ReferenceGraph.fromSemantics(const {
      'npc_vendor': {
        'item': ColumnSemantics.reference(
          label: '物品',
          reference: ColumnReference(table: 'item_template', column: 'entry'),
        ),
      },
    }, matchModeOverrides: const {});

    testWidgets('hides for new records and unreferenced tables', (
      tester,
    ) async {
      await tester.pumpWidget(
        wrapApp(
          Column(
            children: [
              WhereUsedActionButton(
                table: 'item_template',
                column: 'entry',
                id: null,
                graph: graph,
              ),
              WhereUsedActionButton(
                table: 'game_tele',
                column: 'id',
                id: 5,
                graph: graph,
              ),
            ],
          ),
        ),
      );

      expect(find.byType(ShadButton), findsNothing);
      expect(find.byIcon(LucideIcons.link), findsNothing);
    });

    testWidgets('renders icon-only button with tooltip', (tester) async {
      await tester.pumpWidget(
        wrapApp(
          WhereUsedActionButton(
            table: 'item_template',
            column: 'entry',
            id: 19019,
            recordKey: '#19019',
            recordName: '雷霆之怒',
            graph: graph,
          ),
        ),
      );

      final expectedTooltip = FoxyShortcut.whereUsed.label;

      expect(find.byType(ShadTooltip), findsOneWidget);
      expect(find.byIcon(LucideIcons.link), findsOneWidget);
      expect(find.text(expectedTooltip), findsNothing);

      final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
      addTearDown(gesture.removePointer);
      await gesture.addPointer(location: Offset.zero);
      await tester.pump();
      await gesture.moveTo(tester.getCenter(find.byIcon(LucideIcons.link)));
      await tester.pumpAndSettle();

      expect(find.text(expectedTooltip), findsOneWidget);
    });

    testWidgets(
      'FoxyDetailHeaderActionsScope injects header actions into FoxyDetailPageLayout',
      (tester) async {
        await tester.pumpWidget(
          wrapApp(
            FoxyDetailHeaderActionsScope(
              builder:
                  (
                    _, {
                    required title,
                    required recordKey,
                    required recordName,
                    required isNew,
                  }) => [
                    if (!isNew && recordKey != null)
                      WhereUsedActionButton(
                        table: 'item_template',
                        column: 'entry',
                        id: resolver.parsePrimaryId(recordKey),
                        recordKey: recordKey,
                        recordName: recordName,
                        graph: graph,
                      ),
                  ],
              child: const FoxyDetailPageLayout(
                title: '物品详情',
                recordKey: '#19019',
                recordName: '雷霆之怒',
                child: FoxyTab(
                  tabs: [Text('基本信息')],
                  contents: [SizedBox.shrink()],
                ),
              ),
            ),
          ),
        );

        expect(find.text('物品详情'), findsOneWidget);
        expect(find.text('#19019'), findsOneWidget);
        expect(find.byIcon(LucideIcons.link), findsOneWidget);
      },
    );
  });

  group('WhereUsedSheet', () {
    testWidgets(
      'displays grouped hits in side sheet without footer buttons and navigates on click',
      (tester) async {
        final routerFacade = _RecordingRouterFacade();
        final graph = ReferenceGraph.fromSemantics(const {
          'quest_template': {
            'RewardItem1': ColumnSemantics.reference(
              label: '奖励物品 1',
              reference: ColumnReference(
                table: 'item_template',
                column: 'entry',
              ),
            ),
          },
          'foxy.dbc_currency_types': {
            'ItemID': ColumnSemantics.reference(
              label: '货币物品',
              reference: ColumnReference(
                table: 'item_template',
                column: 'entry',
              ),
            ),
          },
        }, matchModeOverrides: const {});

        final useCase = WhereUsedQueryUseCase(
          graph: graph,
          routeKeyColumnsFor: resolver.routeKeyColumns,
          query: (sql, _) async {
            if (sql.contains('information_schema.columns')) {
              return const [
                {
                  'TABLE_SCHEMA': 'acore_world',
                  'TABLE_NAME': 'quest_template',
                  'COLUMN_NAME': 'ID',
                },
                {
                  'TABLE_SCHEMA': 'acore_world',
                  'TABLE_NAME': 'quest_template',
                  'COLUMN_NAME': 'LogTitle',
                },
                {
                  'TABLE_SCHEMA': 'acore_world',
                  'TABLE_NAME': 'quest_template',
                  'COLUMN_NAME': 'RewardItem1',
                },
              ];
            }
            if (sql.startsWith('SELECT COUNT(*)')) {
              return const [
                {'total': 72},
              ];
            }
            return const [
              {'ID': 8786, 'LogTitle': '逐风者的祝福', 'RewardItem1': 19019},
            ];
          },
        );

        await tester.pumpWidget(
          wrapApp(
            Builder(
              builder: (context) => ShadButton(
                onPressed: () => WhereUsedSheet.show(
                  context,
                  target: const WhereUsedTarget(
                    table: 'item_template',
                    column: 'entry',
                    id: 19019,
                    recordKey: '#19019',
                    displayName: '雷霆之怒',
                  ),
                  queryUseCase: useCase,
                  routeResolver: resolver,
                  routerFacade: routerFacade,
                ),
                child: const Text('打开'),
              ),
            ),
          ),
        );

        await tester.tap(find.text('打开'));
        await tester.pumpAndSettle();

        expect(find.byType(ShadSheet), findsOneWidget);
        expect(find.text('引用查询'), findsOneWidget);
        expect(find.text('物品模板 #19019 · 雷霆之怒'), findsOneWidget);
        expect(find.text('任务模板'), findsOneWidget);
        expect(find.text('quest_template'), findsNothing);
        expect(find.textContaining('引用列：'), findsNothing);
        expect(find.text('前 1 / 72 条'), findsOneWidget);
        expect(find.text('#8786'), findsOneWidget);
        expect(find.text('逐风者的祝福'), findsOneWidget);
        expect(find.text('奖励物品 1'), findsNothing);
        expect(find.textContaining('已跳过 1 张未导入的 DBC 表'), findsOneWidget);
        expect(find.text('全部折叠'), findsNothing);
        expect(find.text('刷新'), findsNothing);
        expect(find.text('关闭'), findsNothing);

        await tester.tap(find.text('逐风者的祝福'));
        await tester.pumpAndSettle();

        expect(find.byType(ShadSheet), findsNothing);
        expect(routerFacade.pushedRoutes, hasLength(1));
        expect(
          routerFacade.pushedRoutes.single.$1,
          QuestTemplateDetailRoute(questTemplateKey: 8786),
        );
        expect(routerFacade.pushedRoutes.single.$2, RouterMenu.questTemplate);
      },
    );

    testWidgets('shows empty state when no table references the record', (
      tester,
    ) async {
      final graph = ReferenceGraph.fromSemantics(const {
        'quest_template': {
          'RewardItem1': ColumnSemantics.reference(
            label: '奖励物品 1',
            reference: ColumnReference(table: 'item_template', column: 'entry'),
          ),
        },
      }, matchModeOverrides: const {});

      final useCase = WhereUsedQueryUseCase(
        graph: graph,
        routeKeyColumnsFor: resolver.routeKeyColumns,
        query: (sql, _) async {
          if (sql.contains('information_schema.columns')) {
            return const [
              {
                'TABLE_SCHEMA': 'acore_world',
                'TABLE_NAME': 'quest_template',
                'COLUMN_NAME': 'ID',
              },
              {
                'TABLE_SCHEMA': 'acore_world',
                'TABLE_NAME': 'quest_template',
                'COLUMN_NAME': 'RewardItem1',
              },
            ];
          }
          return const [
            {'total': 0},
          ];
        },
      );

      await tester.pumpWidget(
        wrapApp(
          Builder(
            builder: (context) => ShadButton(
              onPressed: () => WhereUsedSheet.show(
                context,
                target: const WhereUsedTarget(
                  table: 'item_template',
                  column: 'entry',
                  id: 99999,
                  recordKey: '#99999',
                ),
                queryUseCase: useCase,
                routeResolver: resolver,
                routerFacade: _RecordingRouterFacade(),
              ),
              child: const Text('打开'),
            ),
          ),
        ),
      );
      await tester.tap(find.text('打开'));
      await tester.pumpAndSettle();

      expect(find.text('未发现其他表引用此记录'), findsOneWidget);
    });

    testWidgets('cancels in-flight query cleanly when sheet is dismissed', (
      tester,
    ) async {
      final pending = Completer<List<Map<String, Object?>>>();
      final graph = ReferenceGraph.fromSemantics(const {
        'quest_template': {
          'RewardItem1': ColumnSemantics.reference(
            label: '奖励物品 1',
            reference: ColumnReference(table: 'item_template', column: 'entry'),
          ),
        },
      }, matchModeOverrides: const {});

      final useCase = WhereUsedQueryUseCase(
        graph: graph,
        routeKeyColumnsFor: resolver.routeKeyColumns,
        query: (_, _) => pending.future,
      );

      await tester.pumpWidget(
        wrapApp(
          Builder(
            builder: (context) => ShadButton(
              onPressed: () => WhereUsedSheet.show(
                context,
                target: const WhereUsedTarget(
                  table: 'item_template',
                  column: 'entry',
                  id: 19019,
                  recordKey: '#19019',
                ),
                queryUseCase: useCase,
                routeResolver: resolver,
                routerFacade: _RecordingRouterFacade(),
              ),
              child: const Text('打开'),
            ),
          ),
        ),
      );

      await tester.tap(find.text('打开'));
      await tester.pump();
      expect(find.text('正在查询引用关系'), findsOneWidget);

      // Dismiss via barrier tap on the left side outside the right sheet.
      await tester.tapAt(const Offset(20, 20));
      await tester.pumpAndSettle();
      expect(find.byType(ShadSheet), findsNothing);

      // Completing the query after dispose must not throw.
      pending.complete(const []);
      await tester.pump();
    });

    testWidgets(
      'handles long table names and composite primary keys without overflow',
      (tester) async {
        final graph = ReferenceGraph.fromSemantics(const {
          'game_event_seasonal_questrelation': {
            'eventEntry': ColumnSemantics.reference(
              label: '节日事件',
              reference: ColumnReference(
                table: 'game_event',
                column: 'eventEntry',
              ),
            ),
          },
        }, matchModeOverrides: const {});

        final useCase = WhereUsedQueryUseCase(
          graph: graph,
          routeKeyColumnsFor: (_) => const [
            'entryorguid',
            'source_type',
            'id',
            'link',
          ],
          query: (sql, _) async {
            if (sql.contains('information_schema.columns')) {
              return const [
                {
                  'TABLE_SCHEMA': 'acore_world',
                  'TABLE_NAME': 'game_event_seasonal_questrelation',
                  'COLUMN_NAME': 'entryorguid',
                },
                {
                  'TABLE_SCHEMA': 'acore_world',
                  'TABLE_NAME': 'game_event_seasonal_questrelation',
                  'COLUMN_NAME': 'source_type',
                },
                {
                  'TABLE_SCHEMA': 'acore_world',
                  'TABLE_NAME': 'game_event_seasonal_questrelation',
                  'COLUMN_NAME': 'id',
                },
                {
                  'TABLE_SCHEMA': 'acore_world',
                  'TABLE_NAME': 'game_event_seasonal_questrelation',
                  'COLUMN_NAME': 'link',
                },
                {
                  'TABLE_SCHEMA': 'acore_world',
                  'TABLE_NAME': 'game_event_seasonal_questrelation',
                  'COLUMN_NAME': 'eventEntry',
                },
              ];
            }
            if (sql.startsWith('SELECT COUNT(*)')) {
              return const [
                {'total': 123},
              ];
            }
            return const [
              {
                'entryorguid': 123456,
                'source_type': 0,
                'id': 99,
                'link': 100,
                'eventEntry': 1,
              },
            ];
          },
        );

        await tester.pumpWidget(
          wrapApp(
            Builder(
              builder: (context) => ShadButton(
                onPressed: () => WhereUsedSheet.show(
                  context,
                  target: const WhereUsedTarget(
                    table: 'game_event',
                    column: 'eventEntry',
                    id: 1,
                    recordKey: '#1',
                  ),
                  queryUseCase: useCase,
                  routeResolver: resolver,
                  routerFacade: _RecordingRouterFacade(),
                ),
                child: const Text('打开'),
              ),
            ),
          ),
        );
        await tester.tap(find.text('打开'));
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);
        expect(find.byType(SelectionArea), findsOneWidget);
        expect(find.text('#123456'), findsOneWidget);
      },
    );

    testWidgets(
      'shows per-row match roles only when a table matches multiple roles and compacts composite keys',
      (tester) async {
        final graph = ReferenceGraph.fromSemantics(const {
          'quest_template': {
            'RewardItem1': ColumnSemantics.reference(
              label: '奖励物品 1',
              reference: ColumnReference(
                table: 'item_template',
                column: 'entry',
              ),
            ),
            'RequiredItemId1': ColumnSemantics.reference(
              label: '需要物品 1',
              reference: ColumnReference(
                table: 'item_template',
                column: 'entry',
              ),
            ),
          },
          'creature_loot_template': {
            'Item': ColumnSemantics.reference(
              label: '物品',
              reference: ColumnReference(
                table: 'item_template',
                column: 'entry',
              ),
            ),
          },
        }, matchModeOverrides: const {});

        final useCase = WhereUsedQueryUseCase(
          graph: graph,
          routeKeyColumnsFor: resolver.routeKeyColumns,
          query: (sql, _) async {
            if (sql.contains('information_schema.columns')) {
              return const [
                {
                  'TABLE_SCHEMA': 'acore_world',
                  'TABLE_NAME': 'quest_template',
                  'COLUMN_NAME': 'ID',
                },
                {
                  'TABLE_SCHEMA': 'acore_world',
                  'TABLE_NAME': 'quest_template',
                  'COLUMN_NAME': 'LogTitle',
                },
                {
                  'TABLE_SCHEMA': 'acore_world',
                  'TABLE_NAME': 'quest_template',
                  'COLUMN_NAME': 'RewardItem1',
                },
                {
                  'TABLE_SCHEMA': 'acore_world',
                  'TABLE_NAME': 'quest_template',
                  'COLUMN_NAME': 'RequiredItemId1',
                },
                {
                  'TABLE_SCHEMA': 'acore_world',
                  'TABLE_NAME': 'creature_loot_template',
                  'COLUMN_NAME': 'Entry',
                },
                {
                  'TABLE_SCHEMA': 'acore_world',
                  'TABLE_NAME': 'creature_loot_template',
                  'COLUMN_NAME': 'Item',
                },
                {
                  'TABLE_SCHEMA': 'acore_world',
                  'TABLE_NAME': 'creature_loot_template',
                  'COLUMN_NAME': 'Reference',
                },
                {
                  'TABLE_SCHEMA': 'acore_world',
                  'TABLE_NAME': 'creature_loot_template',
                  'COLUMN_NAME': 'GroupId',
                },
                {
                  'TABLE_SCHEMA': 'acore_world',
                  'TABLE_NAME': 'creature_loot_template',
                  'COLUMN_NAME': 'Comment',
                },
              ];
            }
            if (sql.startsWith('SELECT COUNT(*)')) {
              return const [
                {'total': 2},
              ];
            }
            if (sql.contains('`quest_template`')) {
              return const [
                {
                  'ID': 8786,
                  'LogTitle': '逐风者的祝福',
                  'RewardItem1': 25,
                  'RequiredItemId1': 0,
                },
                {
                  'ID': 8787,
                  'LogTitle': '收集短剑',
                  'RewardItem1': 0,
                  'RequiredItemId1': 25,
                },
              ];
            }
            return const [
              {
                'Entry': 19994,
                'Item': 25,
                'Reference': 0,
                'GroupId': 0,
                'Comment': 'Bloodmaul Warlock - Worn Shortsword',
              },
              {
                'Entry': 21382,
                'Item': 25,
                'Reference': 0,
                'GroupId': 0,
                'Comment': 'Wyrmcult Zealot - Worn Shortsword',
              },
            ];
          },
        );

        await tester.pumpWidget(
          wrapApp(
            Builder(
              builder: (context) => ShadButton(
                onPressed: () => WhereUsedSheet.show(
                  context,
                  target: const WhereUsedTarget(
                    table: 'item_template',
                    column: 'entry',
                    id: 25,
                    recordKey: '#25',
                    displayName: 'Worn Shortsword',
                  ),
                  queryUseCase: useCase,
                  routeResolver: resolver,
                  routerFacade: _RecordingRouterFacade(),
                ),
                child: const Text('打开'),
              ),
            ),
          ),
        );

        await tester.tap(find.text('打开'));
        await tester.pumpAndSettle();

        expect(find.text('全部折叠'), findsOneWidget);
        expect(find.text('#19994'), findsOneWidget);
        expect(find.text('#21382'), findsOneWidget);
        expect(
          find.text('Bloodmaul Warlock - Worn Shortsword'),
          findsOneWidget,
        );
        expect(find.text('Wyrmcult Zealot - Worn Shortsword'), findsOneWidget);
        expect(find.textContaining('Reference=0'), findsNothing);
        expect(find.text('物品'), findsNothing);
        expect(find.text('奖励物品 1'), findsOneWidget);
        expect(find.text('需要物品 1'), findsOneWidget);
      },
    );
  });
}

final class _RecordingRouterFacade extends RouterFacade {
  final List<(PageRouteInfo, RouterMenu)> pushedRoutes = [];

  @override
  void pushDetail({
    required PageRouteInfo route,
    required RouterMenu menu,
    VoidCallback? onPopped,
  }) {
    pushedRoutes.add((route, menu));
  }
}
