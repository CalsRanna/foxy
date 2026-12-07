import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/agent/tool/search_game_entities_tool.dart';
import 'package:foxy_agent/foxy_agent.dart';

void main() {
  group('search_game_entities', () {
    test('searches the 5 core types by name with zhCN localization and skips missing DBC tables', () async {
      final executed = <({String sql, List<Object?> params})>[];
      final tool = SearchGameEntitiesTool(
        catalog: _partialCatalog,
        query: (sql, [params = const []]) async {
          executed.add((sql: sql, params: params));
          if (sql.contains('`item_template`')) {
            return [
              {
                'id': 19019,
                'name': 'Thunderfury',
                'localizedName': '雷霆之怒，逐风者的祝福之剑',
              },
            ];
          }
          return const [];
        },
      );

      final result =
          await tool.call({'query': '雷霆_50%'}) as Map<String, Object?>;

      expect(result['matchMode'], 'name');
      expect(result['locale'], 'zhCN');
      expect(result['searchedTypes'], [
        'creature',
        'item',
        'quest',
        'gameobject',
      ]);
      expect(result['skipped'], [
        {'type': 'spell', 'table': 'foxy.dbc_spell'},
      ]);
      expect(result['matches'], [
        {
          'type': 'item',
          'table': 'item_template',
          'items': [
            {
              'id': 19019,
              'name': 'Thunderfury',
              'localizedName': '雷霆之怒，逐风者的祝福之剑',
            },
          ],
          'truncated': false,
        },
      ]);
      expect(executed, hasLength(4));
      expect(
        executed[1].sql,
        allOf(
          contains('LEFT JOIN `item_template_locale`'),
          contains('LIMIT 11'),
        ),
      );
      expect(executed[1].params, ['zhCN', r'%雷霆\_50\%%', r'%雷霆\_50\%%']);
    });

    test('matches exact ID first for pure integers and falls back to name search when empty', () async {
      final hitQueries = <String>[];
      final hitTool = SearchGameEntitiesTool(
        catalog: _fullCatalog,
        query: (sql, [params = const []]) async {
          hitQueries.add(sql);
          if (sql.contains('`foxy`.`dbc_spell`') && sql.contains('= ?')) {
            return [
              {'id': 133, 'name': 'Fireball', 'localizedName': '火球术'},
            ];
          }
          return const [];
        },
      );

      final hitResult =
          await hitTool.call({'query': '133'}) as Map<String, Object?>;
      expect(hitResult['matchMode'], 'id');
      expect(hitQueries.every((sql) => !sql.contains('LIKE')), isTrue);
      expect(hitResult['matches'], [
        {
          'type': 'spell',
          'table': 'foxy.dbc_spell',
          'items': [
            {'id': 133, 'name': 'Fireball', 'localizedName': '火球术'},
          ],
          'truncated': false,
        },
      ]);

      final fallbackQueries = <String>[];
      final fallbackTool = SearchGameEntitiesTool(
        catalog: _fullCatalog,
        query: (sql, [params = const []]) async {
          fallbackQueries.add(sql);
          if (sql.contains('`item_template`') && sql.contains('LIKE ?')) {
            return [
              {'id': 20001, 'name': 'Super Bot 2000', 'localizedName': ''},
            ];
          }
          return const [];
        },
      );

      final fallbackResult =
          await fallbackTool.call({'query': '2000'}) as Map<String, Object?>;
      expect(fallbackResult['matchMode'], 'name_fallback');
      expect(fallbackQueries.any((sql) => sql.contains('= ?')), isTrue);
      expect(fallbackQueries.any((sql) => sql.contains('LIKE ?')), isTrue);
      expect(fallbackResult['matches'], [
        {
          'type': 'item',
          'table': 'item_template',
          'items': [
            {'id': 20001, 'name': 'Super Bot 2000'},
          ],
          'truncated': false,
        },
      ]);
    });

    test(
      'supports types=["all"], custom limit and truncation detection',
      () async {
        final tool = SearchGameEntitiesTool(
          catalog: _fullCatalog,
          query: (sql, [params = const []]) async {
            if (sql.contains('`game_tele`')) {
              return [
                {'id': 1, 'name': 'Stormwind'},
                {'id': 2, 'name': 'StormwindKeep'},
                {'id': 3, 'name': 'StormwindHarbor'},
              ];
            }
            return const [];
          },
        );

        final result = await tool.call({
          'query': 'Stormwind',
          'types': ['all'],
          'limit': 2,
        }) as Map<String, Object?>;

        expect(
          result['searchedTypes'],
          containsAll(['creature', 'area', 'game_tele']),
        );
        expect(result['matches'], [
          {
            'type': 'game_tele',
            'table': 'game_tele',
            'items': [
              {'id': 1, 'name': 'Stormwind'},
              {'id': 2, 'name': 'StormwindKeep'},
            ],
            'truncated': true,
          },
        ]);
      },
    );

    test('falls back to base table when locale table is absent', () async {
      final executed = <String>[];
      final tool = SearchGameEntitiesTool(
        catalog: const TableCatalog([
          TableInfo(
            name: 'creature_template',
            columns: [
              ColumnInfo(name: 'entry'),
              ColumnInfo(name: 'name'),
            ],
          ),
        ]),
        query: (sql, [params = const []]) async {
          executed.add(sql);
          return [
            {'id': 64, 'name': 'Hogger'},
          ];
        },
      );

      final result = await tool.call({
        'query': 'Hogger',
        'types': ['creature'],
      }) as Map<String, Object?>;

      expect(executed.single, isNot(contains('LEFT JOIN')));
      expect(result['matches'], [
        {
          'type': 'creature',
          'table': 'creature_template',
          'items': [
            {'id': 64, 'name': 'Hogger'},
          ],
          'truncated': false,
        },
      ]);
    });

    test('rejects invalid arguments without querying', () async {
      var calls = 0;
      final tool = SearchGameEntitiesTool(
        catalog: _fullCatalog,
        query: (sql, [params = const []]) async {
          calls++;
          return const [];
        },
      );

      expect(await tool.call({'query': '  '}), isA<String>());
      expect(
        await tool.call({
          'query': 'test',
          'types': ['unknown'],
        }),
        contains('Unknown entity type'),
      );
      expect(
        await tool.call({'query': 'test', 'limit': 99}),
        contains('between 1 and'),
      );
      expect(calls, 0);
    });
  });
}

const _fullCatalog = TableCatalog([
  TableInfo(
    name: 'creature_template',
    columns: [
      ColumnInfo(name: 'entry'),
      ColumnInfo(name: 'name'),
    ],
  ),
  TableInfo(
    name: 'item_template',
    columns: [
      ColumnInfo(name: 'entry'),
      ColumnInfo(name: 'name'),
    ],
  ),
  TableInfo(
    name: 'quest_template',
    columns: [
      ColumnInfo(name: 'ID'),
      ColumnInfo(name: 'LogTitle'),
    ],
  ),
  TableInfo(
    name: 'gameobject_template',
    columns: [
      ColumnInfo(name: 'entry'),
      ColumnInfo(name: 'name'),
    ],
  ),
  TableInfo(
    name: 'dbc_spell',
    database: 'foxy',
    columns: [
      ColumnInfo(name: 'ID'),
      ColumnInfo(name: 'Name_lang_enUS'),
      ColumnInfo(name: 'Name_lang_zhCN'),
    ],
  ),
  TableInfo(
    name: 'dbc_area_table',
    database: 'foxy',
    columns: [
      ColumnInfo(name: 'ID'),
      ColumnInfo(name: 'AreaName_lang_enUS'),
      ColumnInfo(name: 'AreaName_lang_zhCN'),
    ],
  ),
  TableInfo(
    name: 'game_tele',
    columns: [
      ColumnInfo(name: 'id'),
      ColumnInfo(name: 'name'),
    ],
  ),
]);

const _partialCatalog = TableCatalog([
  TableInfo(
    name: 'creature_template',
    columns: [
      ColumnInfo(name: 'entry'),
      ColumnInfo(name: 'name'),
    ],
  ),
  TableInfo(
    name: 'creature_template_locale',
    columns: [
      ColumnInfo(name: 'entry'),
      ColumnInfo(name: 'locale'),
      ColumnInfo(name: 'Name'),
    ],
  ),
  TableInfo(
    name: 'item_template',
    columns: [
      ColumnInfo(name: 'entry'),
      ColumnInfo(name: 'name'),
    ],
  ),
  TableInfo(
    name: 'item_template_locale',
    columns: [
      ColumnInfo(name: 'ID'),
      ColumnInfo(name: 'locale'),
      ColumnInfo(name: 'Name'),
    ],
  ),
  TableInfo(
    name: 'quest_template',
    columns: [
      ColumnInfo(name: 'ID'),
      ColumnInfo(name: 'LogTitle'),
    ],
  ),
  TableInfo(
    name: 'quest_template_locale',
    columns: [
      ColumnInfo(name: 'ID'),
      ColumnInfo(name: 'locale'),
      ColumnInfo(name: 'Title'),
    ],
  ),
  TableInfo(
    name: 'gameobject_template',
    columns: [
      ColumnInfo(name: 'entry'),
      ColumnInfo(name: 'name'),
    ],
  ),
  TableInfo(
    name: 'gameobject_template_locale',
    columns: [
      ColumnInfo(name: 'entry'),
      ColumnInfo(name: 'locale'),
      ColumnInfo(name: 'name'),
    ],
  ),
]);
