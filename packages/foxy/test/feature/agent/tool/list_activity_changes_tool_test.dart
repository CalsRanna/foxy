import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/agent/tool/list_activity_changes_tool.dart';
import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_core/foxy_core.dart';

void main() {
  group('list_activity_changes', () {
    test(
      'restricts migrated logs to the active world before limiting',
      () async {
        final tool = ListActivityChangesTool(
          catalog: const TableCatalog([
            TableInfo(
              name: 'activity_log',
              database: 'foxy',
              columns: [ColumnInfo(name: 'world_database')],
            ),
          ]),
          query: (sql, [params = const []]) async {
            expect(sql, contains('WHERE `world_database` = DATABASE()'));
            return [];
          },
        );
        await tool.call({});
      },
    );

    test(
      'flattens update changes and omits delete beforeRow in list mode',
      () async {
        final updateDetails = const ActivityLogDetails(
          [
            ActivityRowChange(
              table: 'creature_template',
              beforeKey: {'entry': 36597},
              afterKey: {'entry': 36597},
              changes: {
                'minlevel': ActivityFieldChange(80, 83),
                'maxlevel': ActivityFieldChange(80, 83),
              },
            ),
          ],
          sourceKey: {'entry': 36597},
        ).toJson();

        final deleteDetails = const ActivityLogDetails([
          ActivityRowChange(
            table: 'creature_template',
            beforeKey: {'entry': 99999},
            afterKey: null,
            beforeRow: {'entry': 99999, 'name': 'Test NPC', 'minlevel': 10},
          ),
        ]).toJson();

        final tool = ListActivityChangesTool(
          catalog: _catalog,
          query: (sql, [params = const []]) async => [
            {
              'id': 12,
              'module': 'creature_template',
              'action_type': 'update',
              'entity_name': '巫妖王',
              'created_at': DateTime.utc(2026, 12, 7, 10, 0),
              'details': updateDetails,
            },
            {
              'id': 11,
              'module': 'creature_template',
              'action_type': 'delete',
              'entity_name': 'Test NPC',
              'created_at': '2026-12-07 09:00:00',
              'details': deleteDetails,
            },
            {
              'id': 10,
              'module': 'item_template',
              'action_type': 'create',
              'entity_name': 'Legacy Item',
              'created_at': '2026-12-06 08:00:00',
              'details': null,
            },
          ],
        );

        final result = await tool.call({}) as Map<String, Object?>;

        expect(result['truncated'], isFalse);
        expect(result['entries'], [
          {
            'logId': 12,
            'module': 'creature_template',
            'actionType': 'update',
            'entityName': '巫妖王',
            'createdAt': '2026-12-07T10:00:00.000Z',
            'sourceKey': {'entry': 36597},
            'changes': [
              {
                'table': 'creature_template',
                'key': {'entry': 36597},
                'column': 'minlevel',
                'before': 80,
                'after': 83,
              },
              {
                'table': 'creature_template',
                'key': {'entry': 36597},
                'column': 'maxlevel',
                'before': 80,
                'after': 83,
              },
            ],
          },
          {
            'logId': 11,
            'module': 'creature_template',
            'actionType': 'delete',
            'entityName': 'Test NPC',
            'createdAt': '2026-12-07 09:00:00',
            'rowEvents': [
              {
                'table': 'creature_template',
                'kind': 'delete',
                'beforeKey': {'entry': 99999},
                'beforeRowFieldCount': 3,
              },
            ],
          },
          {
            'logId': 10,
            'module': 'item_template',
            'actionType': 'create',
            'entityName': 'Legacy Item',
            'createdAt': '2026-12-06 08:00:00',
            'hasDetails': false,
          },
        ]);
      },
    );

    test('expands beforeRow automatically when logId is provided or includeBeforeRow is true', () async {
      final deleteDetails = const ActivityLogDetails([
        ActivityRowChange(
          table: 'npc_vendor',
          beforeKey: {'entry': 100, 'item': 200},
          afterKey: null,
          beforeRow: {'entry': 100, 'item': 200, 'maxcount': 5},
        ),
      ]).toJson();

      final executedParams = <List<Object?>>[];
      final tool = ListActivityChangesTool(
        catalog: _catalog,
        query: (sql, [params = const []]) async {
          executedParams.add(params);
          return [
            {
              'id': 42,
              'module': 'npc_vendor',
              'action_type': 'delete',
              'entity_name': 'Vendor #100',
              'created_at': '2026-12-07 09:30:00',
              'details': deleteDetails,
            },
          ];
        },
      );

      final byId = await tool.call({'logId': 42}) as Map<String, Object?>;
      expect(executedParams.single, [42]);
      expect(byId['entries'], [
        {
          'logId': 42,
          'module': 'npc_vendor',
          'actionType': 'delete',
          'entityName': 'Vendor #100',
          'createdAt': '2026-12-07 09:30:00',
          'rowEvents': [
            {
              'table': 'npc_vendor',
              'kind': 'delete',
              'beforeKey': {'entry': 100, 'item': 200},
              'beforeRowFieldCount': 3,
              'beforeRow': {'entry': 100, 'item': 200, 'maxcount': 5},
            },
          ],
        },
      ]);
    });

    test(
      'filters rows by table and handles malformed JSON and truncation',
      () async {
        final multiTableDetails = const ActivityLogDetails([
          ActivityRowChange(
            table: 'creature_template',
            beforeKey: {'entry': 1},
            afterKey: {'entry': 2},
            changes: {'name': ActivityFieldChange('Old', 'New')},
          ),
          ActivityRowChange(
            table: 'npc_vendor',
            beforeKey: null,
            afterKey: {'entry': 2, 'item': 3},
          ),
        ]).toJson();

        final tool = ListActivityChangesTool(
          catalog: _catalog,
          query: (sql, [params = const []]) async => [
            {
              'id': 3,
              'module': 'creature_template',
              'action_type': 'update',
              'entity_name': 'Mixed',
              'created_at': '2026-12-07 12:00:00',
              'details': multiTableDetails,
            },
            {
              'id': 2,
              'module': 'npc_vendor',
              'action_type': 'update',
              'entity_name': 'Corrupt',
              'created_at': '2026-12-07 11:00:00',
              'details': '{not-valid-json',
            },
          ],
        );

        final result = await tool.call({
          'table': 'npc_vendor',
          'limit': 1,
        }) as Map<String, Object?>;

        expect(result['truncated'], isTrue);
        expect(result['entries'], [
          {
            'logId': 3,
            'module': 'creature_template',
            'actionType': 'update',
            'entityName': 'Mixed',
            'createdAt': '2026-12-07 12:00:00',
            'rowEvents': [
              {
                'table': 'npc_vendor',
                'kind': 'insert',
                'afterKey': {'entry': 2, 'item': 3},
              },
            ],
          },
        ]);

        final corruptResult = await tool.call({
          'table': 'npc_vendor',
          'limit': 2,
        }) as Map<String, Object?>;
        expect(
          (corruptResult['entries'] as List).last,
          containsPair('detailsParseError', true),
        );
      },
    );

    test(
      'returns an error message when foxy.activity_log is unavailable',
      () async {
        final tool = ListActivityChangesTool(
          catalog: const TableCatalog([]),
          query: (sql, [params = const []]) async => const [],
        );

        expect(await tool.call({}), contains('foxy.activity_log'));
      },
    );
  });
}

const _catalog = TableCatalog([
  TableInfo(
    name: 'activity_log',
    database: 'foxy',
    columns: [
      ColumnInfo(name: 'id'),
      ColumnInfo(name: 'module'),
      ColumnInfo(name: 'action_type'),
      ColumnInfo(name: 'entity_name'),
      ColumnInfo(name: 'created_at'),
      ColumnInfo(name: 'details'),
    ],
  ),
]);
