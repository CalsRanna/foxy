import 'dart:async';
import 'dart:ui' show PointerDeviceKind;

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/catalog/foxy_shortcut.dart';
import 'package:foxy/app/catalog/reference_graph.dart';
import 'package:foxy/app/router/route_resolver.dart';
import 'package:foxy/app/router/router.gr.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/game_data/semantics/game_data_field_semantics.dart';
import 'package:foxy/feature/integrity/model/where_used_models.dart';
import 'package:foxy/feature/integrity/page/where_used_action_button.dart';
import 'package:foxy/feature/integrity/page/where_used_sheet.dart';
import 'package:foxy/feature/integrity/use_case/where_used_query_use_case.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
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
          label: FoxyMessage.literal('物品'),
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

      expect(find.byType(FoxyIconButton), findsNothing);
    });

    testWidgets('allows only the appropriate non-positive record keys', (
      tester,
    ) async {
      final references = ReferenceGraph.fromSemantics(
        GameDataFieldSemantics.values,
      );
      for (final (table, id, visible) in [
        ('dbc_map', 0, true),
        ('foxy.dbc_map', -1, false),
        ('creature_immunities', -426, true),
        ('creature_immunities', 0, false),
        ('dbc_spell', 0, false),
      ]) {
        await tester.pumpWidget(
          wrapApp(
            WhereUsedActionButton(
              table: table,
              column: 'id',
              id: id,
              graph: references,
            ),
          ),
        );
        expect(
          find.byType(FoxyIconButton),
          visible ? findsOneWidget : findsNothing,
          reason: '$table $id',
        );
      }
    });

    testWidgets('shows the shortcut on hover', (tester) async {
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

      final expectedTooltip = FoxyTexts.chinese.resolve(
        FoxyShortcut.whereUsed.label,
      );
      final button = find.byType(FoxyIconButton);
      expect(find.text(expectedTooltip), findsNothing);

      final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
      addTearDown(gesture.removePointer);
      await gesture.addPointer(location: Offset.zero);
      await tester.pump();
      await gesture.moveTo(tester.getCenter(button));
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
                    required persistedKey,
                    required recordKey,
                    required recordName,
                  }) => [
                    if (persistedKey is int)
                      WhereUsedActionButton(
                        table: 'item_template',
                        column: 'entry',
                        id: persistedKey,
                        recordKey: recordKey,
                        recordName: recordName,
                        graph: graph,
                      ),
                  ],
              child: const FoxyDetailPageLayout(
                title: '物品详情',
                persistedKey: 19019,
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
        expect(find.byType(WhereUsedActionButton), findsOneWidget);
      },
    );
  });

  group('WhereUsedSheet', () {
    testWidgets(
      'displays grouped hits in the side sheet and navigates on click',
      (tester) async {
        final routerFacade = _RecordingRouterFacade();
        final graph = ReferenceGraph.fromSemantics(const {
          'quest_template': {
            'RewardItem1': ColumnSemantics.reference(
              label: FoxyMessage.literal('奖励物品 1'),
              reference: ColumnReference(
                table: 'item_template',
                column: 'entry',
              ),
            ),
          },
          'foxy.dbc_currency_types': {
            'ItemID': ColumnSemantics.reference(
              label: FoxyMessage.literal('货币物品'),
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
        expect(find.text('共 72 条引用 · 1 张命中表'), findsOneWidget);
        expect(find.text('任务模板'), findsOneWidget);
        expect(find.text('前 1 / 72 条'), findsOneWidget);
        expect(find.text('仅预览前 1 条，共 72 条引用（剩余 71 条未展开）'), findsOneWidget);
        expect(find.text('#8786'), findsOneWidget);
        expect(find.text('逐风者的祝福'), findsOneWidget);
        expect(find.textContaining('已跳过 1 张未导入的 DBC 表'), findsOneWidget);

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
            label: FoxyMessage.literal('奖励物品 1'),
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
            label: FoxyMessage.literal('奖励物品 1'),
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
              label: FoxyMessage.literal('节日事件'),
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
              label: FoxyMessage.literal('奖励物品 1'),
              reference: ColumnReference(
                table: 'item_template',
                column: 'entry',
              ),
            ),
            'RequiredItemId1': ColumnSemantics.reference(
              label: FoxyMessage.literal('需要物品 1'),
              reference: ColumnReference(
                table: 'item_template',
                column: 'entry',
              ),
            ),
          },
          'creature_loot_template': {
            'Item': ColumnSemantics.reference(
              label: FoxyMessage.literal('物品'),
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
        expect(find.text('物品'), findsNothing);
        expect(find.text('奖励物品 1'), findsOneWidget);
        expect(find.text('需要物品 1'), findsOneWidget);
      },
    );

    testWidgets(
      'excludes failed tables from hit count, keeps errors inspectable, and explains truncation over 50 rows',
      (tester) async {
        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        final graph = ReferenceGraph.fromSemantics(const {
          'quest_template': {
            'RewardItem1': ColumnSemantics.reference(
              label: FoxyMessage.literal('奖励物品 1'),
              reference: ColumnReference(
                table: 'item_template',
                column: 'entry',
              ),
            ),
          },
          'npc_vendor': {
            'item': ColumnSemantics.reference(
              label: FoxyMessage.literal('出售物品'),
              reference: ColumnReference(
                table: 'item_template',
                column: 'entry',
              ),
            ),
          },
          'creature_loot_template': {
            'Item': ColumnSemantics.reference(
              label: FoxyMessage.literal('掉落物品'),
              reference: ColumnReference(
                table: 'item_template',
                column: 'entry',
              ),
            ),
          },
          'skinning_loot_template': {
            'Item': ColumnSemantics.reference(
              label: FoxyMessage.literal('剥皮物品'),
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
                  'TABLE_NAME': 'npc_vendor',
                  'COLUMN_NAME': 'entry',
                },
                {
                  'TABLE_SCHEMA': 'acore_world',
                  'TABLE_NAME': 'npc_vendor',
                  'COLUMN_NAME': 'item',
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
                  'TABLE_NAME': 'skinning_loot_template',
                  'COLUMN_NAME': 'Entry',
                },
                {
                  'TABLE_SCHEMA': 'acore_world',
                  'TABLE_NAME': 'skinning_loot_template',
                  'COLUMN_NAME': 'Item',
                },
              ];
            }
            if (sql.contains('`quest_template`')) {
              if (sql.startsWith('SELECT COUNT(*)')) {
                return const [
                  {'total': 50},
                ];
              }
              return [
                for (var i = 1; i <= 50; i++)
                  {'ID': i, 'LogTitle': '任务 $i', 'RewardItem1': 19019},
              ];
            }
            if (sql.contains('`npc_vendor`')) {
              if (sql.startsWith('SELECT COUNT(*)')) {
                return const [
                  {'total': 51},
                ];
              }
              return [
                for (var i = 1; i <= 50; i++)
                  {'entry': 1000 + i, 'item': 19019},
              ];
            }
            if (sql.contains('`creature_loot_template`')) {
              return const [
                {'total': 0},
              ];
            }
            if (sql.contains('`skinning_loot_template`')) {
              throw const DatabaseNotConnectedException(
                'skinning_loot_template read timeout',
              );
            }
            return const [];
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
                  routerFacade: _RecordingRouterFacade(),
                ),
                child: const Text('打开'),
              ),
            ),
          ),
        );

        await tester.tap(find.text('打开'));
        await tester.pumpAndSettle();

        expect(find.text('共 101 条引用 · 2 张命中表 · 1 张查询失败'), findsOneWidget);
        expect(find.text('50 条'), findsOneWidget);
        expect(find.text('前 50 / 51 条'), findsOneWidget);
        expect(find.text('查询异常'), findsOneWidget);
        expect(find.text('仅预览前 50 条，共 51 条引用（剩余 1 条未展开）'), findsOneWidget);
        expect(
          find.text(
            FoxyTexts.chinese.resolve(
              FoxyExceptions.describe(
                const DatabaseNotConnectedException(
                  'skinning_loot_template read timeout',
                ),
              ),
            ),
          ),
          findsOneWidget,
        );
      },
    );

    testWidgets('shows zero hit tables when every group query fails', (
      tester,
    ) async {
      const failure = DatabaseNotConnectedException('query failed');
      final graph = ReferenceGraph.fromSemantics(const {
        'skinning_loot_template': {
          'Item': ColumnSemantics.reference(
            label: FoxyMessage.literal('剥皮物品'),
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
                'TABLE_NAME': 'skinning_loot_template',
                'COLUMN_NAME': 'Entry',
              },
              {
                'TABLE_SCHEMA': 'acore_world',
                'TABLE_NAME': 'skinning_loot_template',
                'COLUMN_NAME': 'Item',
              },
            ];
          }
          throw failure;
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

      expect(find.text('共 0 条引用 · 0 张命中表 · 1 张查询失败'), findsOneWidget);
      expect(find.text('查询异常'), findsOneWidget);
      expect(
        find.text(FoxyTexts.chinese.resolve(FoxyExceptions.describe(failure))),
        findsOneWidget,
      );
    });

    testWidgets(
      'handles very long compactKey alongside preview text without overflow',
      (tester) async {
        tester.view.physicalSize = const Size(420, 800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        final graph = ReferenceGraph.fromSemantics(const {
          'smart_scripts': {
            'action_param1': ColumnSemantics.reference(
              label: FoxyMessage.literal('动作参数 1'),
              reference: ColumnReference(
                table: 'item_template',
                column: 'entry',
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
                  'TABLE_NAME': 'smart_scripts',
                  'COLUMN_NAME': 'entryorguid',
                },
                {
                  'TABLE_SCHEMA': 'acore_world',
                  'TABLE_NAME': 'smart_scripts',
                  'COLUMN_NAME': 'source_type',
                },
                {
                  'TABLE_SCHEMA': 'acore_world',
                  'TABLE_NAME': 'smart_scripts',
                  'COLUMN_NAME': 'id',
                },
                {
                  'TABLE_SCHEMA': 'acore_world',
                  'TABLE_NAME': 'smart_scripts',
                  'COLUMN_NAME': 'link',
                },
                {
                  'TABLE_SCHEMA': 'acore_world',
                  'TABLE_NAME': 'smart_scripts',
                  'COLUMN_NAME': 'comment',
                },
                {
                  'TABLE_SCHEMA': 'acore_world',
                  'TABLE_NAME': 'smart_scripts',
                  'COLUMN_NAME': 'action_param1',
                },
              ];
            }
            if (sql.startsWith('SELECT COUNT(*)')) {
              return const [
                {'total': 2},
              ];
            }
            return const [
              {
                'entryorguid': 1234567890123456789,
                'source_type': 1000000000001,
                'id': 2000000000001,
                'link': 3000000000001,
                'comment': '超长脚本说明文本用于验证紧凑主键与预览文案并排时不会触发溢出错误',
                'action_param1': 19019,
              },
              {
                'entryorguid': 1234567890123456790,
                'source_type': 1000000000002,
                'id': 2000000000002,
                'link': 3000000000002,
                'comment': '第二条脚本说明文本',
                'action_param1': 19019,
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
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);
        expect(
          find.text(
            '#1234567890123456789:1000000000001:2000000000001:3000000000001',
          ),
          findsOneWidget,
        );
        expect(find.text('超长脚本说明文本用于验证紧凑主键与预览文案并排时不会触发溢出错误'), findsOneWidget);
      },
    );

    testWidgets(
      'WhereUsedSheet group headers and record rows support keyboard focus, Enter/Space activation, and reduced motion',
      (tester) async {
        final routerFacade = _RecordingRouterFacade();
        final graph = ReferenceGraph.fromSemantics(const {
          'quest_template': {
            'RewardItem1': ColumnSemantics.reference(
              label: FoxyMessage.literal('奖励物品 1'),
              reference: ColumnReference(
                table: 'item_template',
                column: 'entry',
              ),
            ),
          },
        }, matchModeOverrides: const {});
        final useCase = WhereUsedQueryUseCase(
          graph: graph,
          routeKeyColumnsFor: (_) => const ['ID'],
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
            if (sql.startsWith('SELECT COUNT(*)')) {
              return const [
                {'total': 1},
              ];
            }
            return const [
              {'ID': 8786, 'RewardItem1': 19019},
            ];
          },
        );

        Widget buildHost({required bool disableAnimations}) {
          return MediaQuery(
            data: MediaQueryData(disableAnimations: disableAnimations),
            child: ShadApp(
              theme: FoxyTheme.light(),
              home: Scaffold(
                body: Builder(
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
                      routerFacade: routerFacade,
                    ),
                    child: const Text('打开'),
                  ),
                ),
              ),
            ),
          );
        }

        // Reduced motion disables AnimatedContainer transition duration.
        await tester.pumpWidget(buildHost(disableAnimations: true));
        await tester.tap(find.text('打开'));
        await tester.pumpAndSettle();
        final sheetRows = find.descendant(
          of: find.byType(WhereUsedSheet),
          matching: find.byType(AnimatedContainer),
        );
        expect(sheetRows, findsNWidgets(2));
        for (final container in tester.widgetList<AnimatedContainer>(
          sheetRows,
        )) {
          expect(container.duration, Duration.zero);
        }

        // Normal motion keeps FoxyTheme.motionFast.
        await tester.pumpWidget(buildHost(disableAnimations: false));
        await tester.pumpAndSettle();
        for (final container in tester.widgetList<AnimatedContainer>(
          sheetRows,
        )) {
          expect(container.duration, FoxyTheme.motionFast);
        }

        // Focus group header and toggle collapse/expand once via Space.
        final groupHeaderText = find.text(
          FoxyTexts.chinese.resolve(
            resolver.tableDisplayMessage('quest_template'),
          ),
        );
        expect(find.text('#8786'), findsOneWidget);
        Focus.of(tester.element(groupHeaderText)).requestFocus();
        await tester.pump();
        await tester.sendKeyEvent(LogicalKeyboardKey.shiftLeft);
        await tester.pump();
        expect(
          find.ancestor(
            of: groupHeaderText,
            matching: find.byWidgetPredicate(
              (w) => w is AnimatedContainer && w.foregroundDecoration != null,
            ),
          ),
          findsOneWidget,
        );

        await tester.sendKeyEvent(LogicalKeyboardKey.space);
        await tester.pumpAndSettle();
        expect(find.text('#8786'), findsNothing);

        await tester.sendKeyEvent(LogicalKeyboardKey.enter);
        await tester.pumpAndSettle();
        expect(find.text('#8786'), findsOneWidget);

        // Tab to the record row and press Enter to navigate once.
        await tester.sendKeyEvent(LogicalKeyboardKey.tab);
        await tester.pump();
        expect(
          find.ancestor(
            of: find.text('#8786'),
            matching: find.byWidgetPredicate(
              (w) => w is AnimatedContainer && w.foregroundDecoration != null,
            ),
          ),
          findsOneWidget,
        );
        await tester.sendKeyEvent(LogicalKeyboardKey.enter);
        await tester.pumpAndSettle();
        expect(routerFacade.pushedRoutes.length, 1);
      },
    );

    testWidgets(
      'header and group titles resolve table display names in the active language',
      (tester) async {
        final useCase = WhereUsedQueryUseCase(
          graph: ReferenceGraph.fromSemantics({
            'creature_loot_template':
                GameDataFieldSemantics.values['creature_loot_template']!,
          }),
          routeKeyColumnsFor: resolver.routeKeyColumns,
          query: (sql, _) async {
            if (sql.contains('information_schema.columns')) {
              return const [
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
              ];
            }
            if (sql.startsWith('SELECT COUNT(*)')) {
              return const [
                {'total': 1},
              ];
            }
            return const [
              {'Entry': 11502, 'Item': 19019, 'Reference': 0},
            ];
          },
        );
        final routerFacade = _RecordingRouterFacade();

        await tester.pumpWidget(
          FoxyTextScope(
            texts: FoxyTexts.english,
            child: ShadApp(
              theme: FoxyTheme.light(),
              home: Scaffold(
                body: Builder(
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
                      routerFacade: routerFacade,
                    ),
                    child: const Text('Open'),
                  ),
                ),
              ),
            ),
          ),
        );

        await tester.tap(find.text('Open'));
        await tester.pumpAndSettle();
        expect(find.text('Item template #19019'), findsOneWidget);
        expect(find.text('Creature loot'), findsOneWidget);
        expect(find.textContaining('物品模板'), findsNothing);
        expect(find.textContaining('生物击杀掉落'), findsNothing);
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
