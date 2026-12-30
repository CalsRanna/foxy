import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/catalog/reference_graph.dart';
import 'package:foxy/app/router/route_resolver.dart';
import 'package:foxy/feature/game_data/semantics/game_data_field_semantics.dart';
import 'package:foxy/feature/integrity/model/where_used_models.dart';
import 'package:foxy/feature/integrity/use_case/where_used_query_use_case.dart';
import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

void main() {
  const resolver = RouteResolver();

  group('WhereUsedQueryUseCase SQL and filtering', () {
    test('skips database queries for an empty item ID', () async {
      var calls = 0;
      final graph = ReferenceGraph.fromSemantics(const {
        'npc_vendor': {
          'item': ColumnSemantics.reference(
            label: FoxyMessage.literal('物品'),
            reference: ColumnReference(table: 'item_template', column: 'entry'),
          ),
        },
      }, matchModeOverrides: const {});
      final useCase = WhereUsedQueryUseCase(
        graph: graph,
        routeKeyColumnsFor: resolver.routeKeyColumns,
        query: (_, _) async {
          calls++;
          return const [];
        },
      );

      final report = await useCase.execute(
        const WhereUsedTarget(
          table: 'item_template',
          column: 'entry',
          id: 0,
          recordKey: '#0',
        ),
      );

      expect(calls, 0);
      expect(report.groups, isEmpty);
      expect(report.scannedTableCount, 0);
    });

    test('looks up map zero and negative immunity keys without changing their sign', () async {
      final graph = ReferenceGraph.fromSemantics(GameDataFieldSemantics.values);
      for (final (table, id, schema, source, column) in [
        ('dbc_map', 0, 'acore_world', 'playercreateinfo', 'map'),
        ('foxy.dbc_map', 0, 'foxy', 'dbc_area_table', 'ContinentID'),
        (
          'world.creature_immunities',
          -426,
          'acore_world',
          'creature_template',
          'CreatureImmunitiesId',
        ),
      ]) {
        final parameters = <List<Object?>>[];
        final useCase = WhereUsedQueryUseCase(
          graph: graph,
          routeKeyColumnsFor: resolver.routeKeyColumns,
          query: (sql, params) async {
            if (sql.contains('information_schema.columns')) {
              return [
                {
                  'TABLE_SCHEMA': schema,
                  'TABLE_NAME': source,
                  'COLUMN_NAME': column,
                },
              ];
            }
            parameters.add(params);
            return [
              if (sql.startsWith('SELECT COUNT(*)'))
                {'total': 1}
              else
                {column: id},
            ];
          },
        );

        final report = await useCase.execute(
          WhereUsedTarget(
            table: table,
            column: 'ID',
            id: id,
            recordKey: '#$id',
          ),
        );

        expect(parameters, [
          [id],
          [id],
        ], reason: source);
        expect(report.groups.single.records.single.matchedColumns, [column]);
      }
    });

    test(
      'rejects non-positive values outside the matching target keys',
      () async {
        final useCase = WhereUsedQueryUseCase(
          graph: ReferenceGraph.fromSemantics(GameDataFieldSemantics.values),
          routeKeyColumnsFor: resolver.routeKeyColumns,
          query: (_, _) async =>
              fail('Invalid IDs must not query the database'),
        );
        for (final (table, id) in [
          ('foxy.dbc_map', -1),
          ('creature_immunities', 0),
          ('foxy.dbc_spell', 0),
          ('foxy.dbc_spell', -1),
        ]) {
          final report = await useCase.execute(
            WhereUsedTarget(
              table: table,
              column: 'ID',
              id: id,
              recordKey: '#$id',
            ),
          );
          expect(report.scannedTableCount, 0);
        }
      },
    );

    test('inactive learning item slots are excluded from spell lookups', () {
      final edges = ReferenceGraph.fromSemantics(GameDataFieldSemantics.values)
          .incomingEdges('foxy.dbc_spell', targetColumn: 'ID');
      final edge = edges.singleWhere(
        (e) =>
            e.sourceTable == 'item_template' && e.sourceColumn == 'spellid_3',
      );
      final clause = WhereUsedQueryUseCase.buildWhereClause(
        edges: [edge],
        targetId: 42,
        actualColumns: const {
          'spellid_1': 'spellid_1',
          'spellid_3': 'spellid_3',
        },
      )!;
      expect(clause.sql, contains('`spellid_1` <> ? AND `spellid_1` <> ?'));
      expect(clause.params, [42, 483, 55884, 0]);
    });

    test('builds parameterized clauses for exact, signed, negated, and conditional edges', () {
      final clause = WhereUsedQueryUseCase.buildWhereClause(
        edges: const [
          ReferenceEdge(
            sourceTable: 'quest_template',
            sourceColumn: 'RewardItem1',
            fieldLabel: FoxyMessage.literal('奖励物品 1'),
            targetTable: 'item_template',
            targetColumn: 'entry',
          ),
          ReferenceEdge(
            sourceTable: 'quest_template',
            sourceColumn: 'RewardItem2',
            fieldLabel: FoxyMessage.literal('奖励物品 2'),
            targetTable: 'item_template',
            targetColumn: 'entry',
            matchMode: ReferenceMatchMode.signed,
          ),
          ReferenceEdge(
            sourceTable: 'quest_template',
            sourceColumn: 'RequiredNpcOrGo1',
            fieldLabel: FoxyMessage.literal('需求游戏对象'),
            targetTable: 'gameobject_template',
            targetColumn: 'entry',
            conditions: [
              ColumnSemanticCondition.equals('QuestType', 2),
              ColumnSemanticCondition.lessThan('RequiredNpcOrGo1', 0),
            ],
            matchMode: ReferenceMatchMode.negated,
          ),
        ],
        targetId: 19019,
        actualColumns: const {
          'rewarditem1': 'RewardItem1',
          'rewarditem2': 'RewardItem2',
          'requirednpcorgo1': 'RequiredNpcOrGo1',
          'questtype': 'QuestType',
        },
      );

      expect(clause, isNotNull);
      expect(
        clause!.sql,
        '(`RewardItem1` = ?) OR (`RewardItem2` IN (?, ?)) OR '
        '(`RequiredNpcOrGo1` = ? AND `QuestType` = ? AND `RequiredNpcOrGo1` < ?)',
      );
      expect(clause.params, [19019, 19019, -19019, -19019, 2, 0]);
    });

    test('aggregates multi-column hits, skips missing DBC tables, and enforces preview limit', () async {
      final graph = ReferenceGraph.fromSemantics({
        'quest_template': {
          'RewardItem1': const ColumnSemantics.reference(
            label: FoxyMessage.literal('奖励物品 1'),
            reference: ColumnReference(table: 'item_template', column: 'entry'),
          ),
          'RequiredItemId1': const ColumnSemantics.reference(
            label: FoxyMessage.literal('需求物品 1'),
            reference: ColumnReference(table: 'item_template', column: 'entry'),
          ),
        },
        'creature_loot_template': {
          'Item': ColumnSemantics.conditional(
            label: FoxyMessage.literal('掉落物品'),
            dependsOn: const ['Reference'],
            branches: (_) => const [
              ColumnSemanticBranch(
                label:
                    FoxyConstMessages.metadataLootFieldSemanticsDirectItemDrop,
                when: [ColumnSemanticCondition.equals('Reference', 0)],
                semantics: ColumnSemantics.reference(
                  label: FoxyConstMessages.metadataCreatureQuestItemItemId,
                  reference: ColumnReference(
                    table: 'item_template',
                    column: 'entry',
                  ),
                ),
              ),
            ],
          ),
        },
        'foxy.dbc_currency_types': {
          'ItemID': const ColumnSemantics.reference(
            label: FoxyMessage.literal('货币物品'),
            reference: ColumnReference(table: 'item_template', column: 'entry'),
          ),
        },
      }, matchModeOverrides: const {});

      final queries = <String>[];
      final useCase = WhereUsedQueryUseCase(
        graph: graph,
        routeKeyColumnsFor: resolver.routeKeyColumns,
        query: (sql, params) async {
          queries.add(sql);
          if (sql.contains('information_schema.columns')) {
            // `foxy.dbc_currency_types` is intentionally absent (not imported).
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
            ];
          }
          if (sql.contains('`quest_template`')) {
            if (sql.startsWith('SELECT COUNT(*)')) {
              return const [
                {'total': 65},
              ];
            }
            return const [
              {
                'ID': 8786,
                'LogTitle': '逐风者的祝福',
                'RewardItem1': 19019,
                'RequiredItemId1': 19019,
              },
            ];
          }
          if (sql.contains('`creature_loot_template`')) {
            if (sql.startsWith('SELECT COUNT(*)')) {
              return const [
                {'total': 1},
              ];
            }
            return const [
              {'Entry': 11502, 'Item': 19019, 'Reference': 0, 'GroupId': 1},
            ];
          }
          return const [];
        },
      );

      final report = await useCase.execute(
        const WhereUsedTarget(
          table: 'item_template',
          column: 'entry',
          id: 19019,
          recordKey: '#19019',
          displayName: '雷霆之怒',
        ),
      );

      expect(report.cancelled, isFalse);
      expect(report.scannedTableCount, 2);
      expect(report.hitTableCount, 2);
      expect(report.totalHitCount, 66);
      expect(report.skippedDbcTables, hasLength(1));
      expect(report.skippedDbcTables.single.table, 'foxy.dbc_currency_types');

      final questGroup = report.groups.singleWhere(
        (group) => group.sourceTable == 'quest_template',
      );
      expect(questGroup.totalCount, 65);
      expect(questGroup.hasMore, isTrue);
      expect(questGroup.records, hasLength(1));
      expect(questGroup.records.single.displayKey, '#8786');
      expect(questGroup.records.single.previewText, '逐风者的祝福');
      expect(questGroup.records.single.matchedColumns, [
        'RequiredItemId1',
        'RewardItem1',
      ]);

      final lootGroup = report.groups.singleWhere(
        (group) => group.sourceTable == 'creature_loot_template',
      );
      expect(lootGroup.records.single.matchedColumns, ['Item']);
      expect(lootGroup.records.single.matchedLabelsFor(FoxyTexts.chinese), [
        '物品（直接掉落物品（Reference = 0））',
      ]);
      expect(lootGroup.records.single.matchedLabelsFor(FoxyTexts.english), [
        'Item (Direct item drop (Reference = 0))',
      ]);
      expect(
        queries.any(
          (sql) => sql.contains('LIMIT ${WhereUsedQueryUseCase.previewLimit}'),
        ),
        isTrue,
      );
    });

    test('counts full matches and caps each preview at 50 rows', () async {
      const counts = {'exact': 50, 'over': 51, 'empty': 0, 'failed': 3};
      final graph = ReferenceGraph.fromSemantics({
        for (final table in counts.keys)
          table: const {
            'item': ColumnSemantics.reference(
              label: FoxyMessage.literal('物品'),
              reference: ColumnReference(
                table: 'item_template',
                column: 'entry',
              ),
            ),
          },
      }, matchModeOverrides: const {});
      final queries = <String>[];
      final useCase = WhereUsedQueryUseCase(
        graph: graph,
        routeKeyColumnsFor: (_) => const ['id'],
        query: (sql, _) async {
          if (sql.contains('information_schema.columns')) {
            return [
              for (final table in counts.keys)
                for (final column in ['id', 'item'])
                  {
                    'TABLE_SCHEMA': 'acore_world',
                    'TABLE_NAME': table,
                    'COLUMN_NAME': column,
                  },
            ];
          }
          final table = counts.keys.singleWhere(
            (name) => sql.contains('`$name`'),
          );
          if (sql.startsWith('SELECT COUNT(*)')) {
            return [
              {'total': counts[table]},
            ];
          }
          queries.add(sql);
          if (table == 'failed') throw StateError('preview unavailable');
          return [
            for (var i = 1; i <= 50; i++) {'id': i, 'item': 42},
          ];
        },
      );

      final report = await useCase.execute(
        const WhereUsedTarget(table: 'item_template', id: 42, recordKey: '#42'),
      );
      expect(WhereUsedQueryUseCase.previewLimit, 50);
      expect(queries, hasLength(3));
      expect(queries, everyElement(endsWith('LIMIT 50')));
      expect(report.scannedTableCount, 4);
      expect(report.groups, hasLength(3));
      expect(report.hitTableCount, 2);
      expect(report.totalHitCount, 101);
      final groups = {
        for (final group in report.groups) group.sourceTable: group,
      };
      expect(groups['empty'], isNull);
      expect(groups['exact']!.records, hasLength(50));
      expect(groups['exact']!.hasMore, isFalse);
      expect(groups['over']!.totalCount, 51);
      expect(groups['over']!.records, hasLength(50));
      expect(groups['over']!.records.last.displayKey, '#50');
      expect(groups['over']!.hasMore, isTrue);
      expect(groups['failed']!.errorFor(FoxyTexts.chinese), isNotEmpty);
      expect(groups['failed']!.totalCount, 0);
      expect(groups['failed']!.records, isEmpty);
      expect(groups['failed']!.hasMore, isFalse);
    });

    test(
      'respects maxConcurrency and discards results when cancelled',
      () async {
        final graph = ReferenceGraph.fromSemantics({
          for (var i = 0; i < 6; i++)
            'source_table_$i': const {
              'item': ColumnSemantics.reference(
                label: FoxyMessage.literal('物品'),
                reference: ColumnReference(
                  table: 'item_template',
                  column: 'entry',
                ),
              ),
            },
        }, matchModeOverrides: const {});

        var active = 0;
        var peakActive = 0;
        final gate = Completer<void>();
        final cancelToken = WhereUsedCancelToken();

        final useCase = WhereUsedQueryUseCase(
          graph: graph,
          routeKeyColumnsFor: (_) => const ['item'],
          maxConcurrency: 2,
          query: (sql, _) async {
            if (sql.contains('information_schema.columns')) {
              return [
                for (var i = 0; i < 6; i++)
                  {
                    'TABLE_SCHEMA': 'acore_world',
                    'TABLE_NAME': 'source_table_$i',
                    'COLUMN_NAME': 'item',
                  },
              ];
            }
            active++;
            if (active > peakActive) peakActive = active;
            if (!gate.isCompleted) {
              await gate.future;
            }
            active--;
            return const [
              {'total': 1},
            ];
          },
        );

        final future = useCase.execute(
          const WhereUsedTarget(
            table: 'item_template',
            column: 'entry',
            id: 42,
            recordKey: '#42',
          ),
          cancelToken: cancelToken,
        );

        await Future<void>.delayed(const Duration(milliseconds: 20));
        expect(peakActive, lessThanOrEqualTo(2));

        cancelToken.cancel();
        gate.complete();
        final report = await future;

        expect(report.cancelled, isTrue);
        expect(report.groups, isEmpty);
      },
    );

    test(
      'isolates single-table query errors without failing other tables',
      () async {
        final graph = ReferenceGraph.fromSemantics(const {
          'npc_vendor': {
            'item': ColumnSemantics.reference(
              label: FoxyMessage.literal('物品'),
              reference: ColumnReference(
                table: 'item_template',
                column: 'entry',
              ),
            ),
          },
          'achievement_reward': {
            'ItemID': ColumnSemantics.reference(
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
                  'TABLE_NAME': 'npc_vendor',
                  'COLUMN_NAME': 'ExtendedCost',
                },
                {
                  'TABLE_SCHEMA': 'acore_world',
                  'TABLE_NAME': 'achievement_reward',
                  'COLUMN_NAME': 'ID',
                },
                {
                  'TABLE_SCHEMA': 'acore_world',
                  'TABLE_NAME': 'achievement_reward',
                  'COLUMN_NAME': 'ItemID',
                },
              ];
            }
            if (sql.contains('`achievement_reward`')) {
              throw StateError('simulated database error');
            }
            if (sql.startsWith('SELECT COUNT(*)')) {
              return const [
                {'total': 1},
              ];
            }
            return const [
              {'entry': 54, 'item': 19019, 'ExtendedCost': 0},
            ];
          },
        );

        final report = await useCase.execute(
          const WhereUsedTarget(
            table: 'item_template',
            column: 'entry',
            id: 19019,
            recordKey: '#19019',
          ),
        );

        expect(report.groups, hasLength(2));
        expect(report.hitTableCount, 1);
        expect(report.totalHitCount, 1);
        final failed = report.groups.singleWhere(
          (group) => group.sourceTable == 'achievement_reward',
        );
        expect(failed.errorFor(FoxyTexts.chinese), isNotNull);

        final succeeded = report.groups.singleWhere(
          (group) => group.sourceTable == 'npc_vendor',
        );
        expect(succeeded.totalCount, 1);
        expect(succeeded.records.single.keyValues['entry'], 54);
      },
    );

    test('omits redundant branch labels for self-column sign dispatch without inspecting copy', () async {
      final graph = ReferenceGraph.fromSemantics(
        const {},
        matchModeOverrides: const {},
        supplementalEdges: [
          ReferenceEdge(
            sourceTable: 'spell_group',
            sourceColumn: 'spell_id',
            fieldLabel: FoxyConstMessages.metadataMenuSpellTitle,
            targetTable: 'foxy.dbc_spell',
            targetColumn: 'ID',
            conditions: [ColumnSemanticCondition.greaterThan('spell_id', 0)],
            branchLabel: const FoxyMessage.literal('Any non-Chinese label'),
          ),
          ReferenceEdge(
            sourceTable: 'conditions',
            sourceColumn: 'ConditionValue1',
            fieldLabel: FoxyConstMessages.metadataMenuSpellTitle,
            targetTable: 'foxy.dbc_spell',
            targetColumn: 'ID',
            conditions: [
              ColumnSemanticCondition.equals('ConditionTypeOrReference', 1),
            ],
            branchLabel: const FoxyMessage.literal('Aura branch'),
          ),
        ],
      );
      final useCase = WhereUsedQueryUseCase(
        graph: graph,
        routeKeyColumnsFor: resolver.routeKeyColumns,
        query: (sql, params) async {
          if (sql.contains('information_schema.columns')) {
            return const [
              {
                'TABLE_SCHEMA': 'acore_world',
                'TABLE_NAME': 'spell_group',
                'COLUMN_NAME': 'id',
              },
              {
                'TABLE_SCHEMA': 'acore_world',
                'TABLE_NAME': 'spell_group',
                'COLUMN_NAME': 'spell_id',
              },
              {
                'TABLE_SCHEMA': 'acore_world',
                'TABLE_NAME': 'conditions',
                'COLUMN_NAME': 'SourceTypeOrReferenceId',
              },
              {
                'TABLE_SCHEMA': 'acore_world',
                'TABLE_NAME': 'conditions',
                'COLUMN_NAME': 'SourceGroup',
              },
              {
                'TABLE_SCHEMA': 'acore_world',
                'TABLE_NAME': 'conditions',
                'COLUMN_NAME': 'SourceEntry',
              },
              {
                'TABLE_SCHEMA': 'acore_world',
                'TABLE_NAME': 'conditions',
                'COLUMN_NAME': 'SourceId',
              },
              {
                'TABLE_SCHEMA': 'acore_world',
                'TABLE_NAME': 'conditions',
                'COLUMN_NAME': 'ElseGroup',
              },
              {
                'TABLE_SCHEMA': 'acore_world',
                'TABLE_NAME': 'conditions',
                'COLUMN_NAME': 'ConditionTypeOrReference',
              },
              {
                'TABLE_SCHEMA': 'acore_world',
                'TABLE_NAME': 'conditions',
                'COLUMN_NAME': 'ConditionTarget',
              },
              {
                'TABLE_SCHEMA': 'acore_world',
                'TABLE_NAME': 'conditions',
                'COLUMN_NAME': 'ConditionValue1',
              },
              {
                'TABLE_SCHEMA': 'acore_world',
                'TABLE_NAME': 'conditions',
                'COLUMN_NAME': 'ConditionValue2',
              },
              {
                'TABLE_SCHEMA': 'acore_world',
                'TABLE_NAME': 'conditions',
                'COLUMN_NAME': 'ConditionValue3',
              },
            ];
          }
          if (sql.startsWith('SELECT COUNT(*)')) {
            return const [
              {'total': 1},
            ];
          }
          if (sql.contains('`spell_group`')) {
            return const [
              {'id': 7, 'spell_id': 42},
            ];
          }
          return const [
            {
              'SourceTypeOrReferenceId': 1,
              'SourceGroup': 0,
              'SourceEntry': 0,
              'SourceId': 0,
              'ElseGroup': 0,
              'ConditionTypeOrReference': 1,
              'ConditionTarget': 0,
              'ConditionValue1': 42,
              'ConditionValue2': 0,
              'ConditionValue3': 0,
            },
          ];
        },
      );

      final report = await useCase.execute(
        const WhereUsedTarget(
          table: 'foxy.dbc_spell',
          column: 'ID',
          id: 42,
          recordKey: '#42',
        ),
      );

      final signGroup = report.groups.singleWhere(
        (g) => g.sourceTable == 'spell_group',
      );
      expect(signGroup.records.single.matchedLabelsFor(FoxyTexts.english), [
        'Spell',
      ]);

      final condGroup = report.groups.singleWhere(
        (g) => g.sourceTable == 'conditions',
      );
      expect(condGroup.records.single.matchedLabelsFor(FoxyTexts.english), [
        'Spell (Aura branch)',
      ]);
    });
  });
}
