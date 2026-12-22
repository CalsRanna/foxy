import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/catalog/feature_entity.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/agent/tool/find_foxy_feature_tool.dart';
import 'package:foxy/feature/agent/tool/list_foxy_table_coverage_tool.dart';
import 'package:foxy/feature/agent/use_case/agent_chat_use_case.dart';
import 'package:foxy_agent/foxy_agent.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  final modules = [
    _module(RouterMenu.creatureTemplate, '生物模板', isPinned: true),
    _module(RouterMenu.npcVendor, 'NPC 商人'),
    _module(RouterMenu.questTemplate, '任务'),
    _module(RouterMenu.spell, '法术'),
  ];
  final catalog = TableCatalog([
    _table('creature_template'),
    _table('creature_template_addon'),
    _table('creature_template_locale'),
    _table('creature_queststarter'),
    _table('npc_vendor'),
    _table('quest_offer_reward_locale'),
    _table('access_requirement'),
    _table('world_summary_view', isBaseTable: false),
    _table('dbc_spell', database: 'foxy'),
    _table('dbc_map', database: 'foxy'),
    _table('account', database: 'acore_auth'),
  ]);
  final tool = ListFoxyTableCoverageTool(modules: modules, catalog: catalog);

  group('list_foxy_table_coverage', () {
    test(
      'computes exact world coverage including primary, sub-tabs, multi-table '
      'tabs, and inline locale editors',
      () async {
        final result = await tool.call(const {}) as Map<String, Object?>;

        expect(result['database'], 'world');
        expect(result['includeLocale'], isTrue);
        expect(result['total'], 7);
        expect(result['coveredCount'], 6);
        expect(result['uncoveredCount'], 1);
        expect(result['uncovered'], ['access_requirement']);

        final covered = (result['covered'] as List<Object?>)
            .cast<Map<String, Object?>>();
        final byTable = {
          for (final item in covered)
            item['table'] as String: (item['entries'] as List<Object?>)
                .cast<Map<String, Object?>>(),
        };

        expect(byTable['creature_template'], [
          {
            'menu': 'creatureTemplate',
            'kind': 'primary',
            'path': ['生物模板列表'],
          },
        ]);
        expect(byTable['creature_template_addon'], [
          {
            'menu': 'creatureTemplate',
            'kind': 'tab_form',
            'tab': '附加属性',
            'path': ['生物模板列表', '生物模板详情', '附加属性'],
          },
        ]);
        expect(byTable['creature_template_locale'], [
          {
            'menu': 'creatureTemplate',
            'kind': 'locale',
            'path': ['生物模板列表', '生物模板详情', '本地化'],
          },
        ]);
        expect(byTable['quest_offer_reward_locale'], [
          {
            'menu': 'questTemplate',
            'kind': 'locale',
            'tab': '奖励对话',
            'path': ['更多', '任务', '任务列表', '任务详情', '奖励对话', '本地化'],
          },
        ]);
        expect(byTable['npc_vendor'], [
          {
            'menu': 'creatureTemplate',
            'kind': 'tab_table',
            'tab': '商人',
            'path': ['生物模板列表', '生物模板详情', '商人'],
          },
          {
            'menu': 'npcVendor',
            'kind': 'primary',
            'path': ['更多', 'NPC 商人', 'NPC 商人列表'],
          },
        ]);
        expect(byTable['creature_queststarter'], [
          {
            'menu': 'creatureTemplate',
            'kind': 'tab_table',
            'tab': '关联任务',
            'path': ['生物模板列表', '生物模板详情', '关联任务'],
          },
          {
            'menu': 'questTemplate',
            'kind': 'tab_table',
            'tab': '接取 NPC',
            'path': ['更多', '任务', '任务列表', '任务详情', '接取 NPC'],
          },
        ]);
      },
    );

    test(
      'excludes inline locale tables when include_locale is false',
      () async {
        final result = await tool.call({
          'include_locale': false,
          'status': 'uncovered',
        }) as Map<String, Object?>;

        expect(result['total'], 7);
        expect(result['coveredCount'], 4);
        expect(result['uncoveredCount'], 3);
        expect(result.containsKey('covered'), isFalse);
        expect(result['uncovered'], [
          'access_requirement',
          'creature_template_locale',
          'quest_offer_reward_locale',
        ]);
      },
    );

    test('filters by database schema and status', () async {
      final foxyResult = await tool.call({
        'database': 'foxy',
        'status': 'covered',
      }) as Map<String, Object?>;

      expect(foxyResult['total'], 2);
      expect(foxyResult['coveredCount'], 1);
      expect(foxyResult['uncoveredCount'], 1);
      expect(foxyResult.containsKey('uncovered'), isFalse);
      expect(foxyResult['covered'], [
        {
          'table': 'foxy.dbc_spell',
          'entries': [
            {
              'menu': 'spell',
              'kind': 'primary',
              'path': ['更多', '法术', '法术列表'],
            },
          ],
        },
      ]);

      final allResult = await tool.call({
        'database': 'all',
        'status': 'uncovered',
      }) as Map<String, Object?>;
      expect(allResult['total'], 10);
      expect(allResult['uncovered'], [
        'access_requirement',
        'acore_auth.account',
        'foxy.dbc_map',
      ]);
    });

    test('validates argument types and values', () async {
      expect(await tool.call({'database': 123}), contains('"database"'));
      expect(await tool.call({'status': 'invalid'}), contains('"status"'));
      expect(
        await tool.call({'include_locale': 'yes'}),
        contains('"include_locale"'),
      );
    });
  });

  test(
    'chat advertises list_foxy_table_coverage and returns its output',
    () async {
      var requests = 0;
      final chat = AgentChatUseCase(
        provider: const AgentProviderConfig(
          baseUrl: 'https://example.test/v1',
          apiKey: 'test-key',
          model: 'test-model',
        ),
        catalog: catalog,
        dataSource: _UnusedSqlDataSource(),
        featureTool: FindFoxyFeatureTool(modules),
        coverageTool: tool,
        httpClient: MockClient((request) async {
          requests++;
          final body = jsonDecode(request.body) as Map<String, Object?>;
          if (requests == 1) {
            final tools = (body['tools'] as List<Object?>)
                .cast<Map<String, Object?>>();
            expect(
              tools.map((item) => item['name']),
              containsAll(['find_foxy_feature', 'list_foxy_table_coverage']),
            );
            expect(
              body['instructions'],
              contains('调用 list_foxy_table_coverage'),
            );
            return _completedResponse([
              {
                'type': 'function_call',
                'call_id': 'coverage_1',
                'name': 'list_foxy_table_coverage',
                'arguments': jsonEncode({
                  'database': 'world',
                  'status': 'uncovered',
                }),
              },
            ]);
          }

          final input = body['input'] as List<Object?>;
          final output = input.last as Map<String, Object?>;
          expect(output['call_id'], 'coverage_1');
          expect(jsonDecode(output['output'] as String), {
            'database': 'world',
            'includeLocale': true,
            'total': 7,
            'coveredCount': 6,
            'uncoveredCount': 1,
            'uncovered': ['access_requirement'],
          });
          return _completedResponse([]);
        }),
      );
      addTearDown(chat.close);

      final events = await chat
          .run(AgentSession(), 'world 库哪些表目前没有任何界面入口？')
          .toList();
      expect(events.last, isA<AgentCompletedEvent>());
      expect(requests, 2);
    },
  );
}

http.Response _completedResponse(List<Map<String, Object?>> output) {
  final event = {
    'type': 'response.completed',
    'response': {'status': 'completed', 'output': output},
  };
  return http.Response(
    'data: ${jsonEncode(event)}\n\n',
    200,
    headers: {'content-type': 'text/event-stream; charset=utf-8'},
  );
}

FeatureEntity _module(RouterMenu menu, String name, {bool isPinned = false}) =>
    FeatureEntity(
      id: menu.index,
      name: name,
      description: '测试模块',
      icon: '',
      routerMenu: menu.name,
      isPinned: isPinned,
      createdAt: DateTime(2026),
      updatedAt: DateTime(2026),
    );

TableInfo _table(
  String name, {
  String database = '',
  bool isBaseTable = true,
}) => TableInfo(
  name: name,
  database: database,
  isBaseTable: isBaseTable,
  columns: const [],
);

class _UnusedSqlDataSource extends Fake implements ReadOnlyDataSource {}
