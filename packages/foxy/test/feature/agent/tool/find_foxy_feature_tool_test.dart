import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/catalog/dashboard_feature.dart';
import 'package:foxy/app/catalog/feature_entity.dart';
import 'package:foxy/app/catalog/foxy_feature_catalog.dart';
import 'package:foxy/app/catalog/foxy_shortcut.dart';
import 'package:foxy/app/catalog/setting_entry.dart';
import 'package:foxy/app/catalog/setting_section.dart';
import 'package:foxy/app/router/router.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/agent/tool/find_foxy_feature_tool.dart';
import 'package:foxy/feature/agent/use_case/agent_chat_use_case.dart';
import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  final creature = _module(RouterMenu.creatureTemplate, '生物模板');
  final tool = FindFoxyFeatureTool([creature]);

  group('find_foxy_feature', () {
    test('indexes every menu using its registered route', () async {
      final sidebar = RouterMenu.sidebarMenus(const []);
      final catalog = FindFoxyFeatureTool(
        RouterMenu.values
            .where((menu) => !sidebar.contains(menu))
            .map(
              (menu) => _module(menu, '${menu.listTitle(FoxyTexts.chinese)}卡片'),
            )
            .toList(),
      );
      final registeredRoutes = FoxyRouter.router.routes
          .expand((route) => route.children ?? [])
          .map((route) => route.name);

      await Future.wait(
        RouterMenu.values.map((menu) async {
          expect(registeredRoutes, contains(menu.route.routeName));
          expect(await catalog.call({'query': menu.route.routeName}), {
            'features': [
              containsPair('path', [
                if (!sidebar.contains(menu)) ...[
                  RouterMenu.more.listTitle(FoxyTexts.chinese),
                  '${menu.listTitle(FoxyTexts.chinese)}卡片',
                ],
                menu.listTitle(FoxyTexts.chinese),
              ]),
            ],
          });
        }),
      );
    });

    test(
      'maps every data module menu to a primary table for table lookup',
      () async {
        const shellMenus = {
          RouterMenu.dashboard,
          RouterMenu.integrityCheck,
          RouterMenu.agent,
          RouterMenu.more,
          RouterMenu.setting,
        };
        final dataMenus = RouterMenu.values
            .where((menu) => !shellMenus.contains(menu))
            .toList();
        final catalog = FindFoxyFeatureTool(
          dataMenus
              .map(
                (menu) => _module(menu, FoxyTexts.chinese.resolve(menu.title)),
              )
              .toList(),
        );

        for (final menu in dataMenus) {
          expect(
            FoxyFeatureCatalog.modules.containsKey(menu.name),
            isTrue,
            reason: '${menu.name} should exist in generated FoxyFeatureCatalog',
          );
          final result = await catalog.call({
            'query': FoxyTexts.chinese.resolve(menu.title),
          }) as Map<String, Object?>;
          final features = (result['features'] as List<Object?>)
              .cast<Map<String, Object?>>();
          final matched = features.where(
            (entry) => (entry['path'] as List<Object?>).contains(
              menu.listTitle(FoxyTexts.chinese),
            ),
          );
          expect(
            matched,
            isNotEmpty,
            reason: '${menu.name} should be searchable by its title',
          );
        }

        // Spot-check newly mapped and generated sub-tab tables.
        for (final pair in const {
          'trainer': RouterMenu.trainer,
          'dbc_emotes_text_data': RouterMenu.emoteText,
          'game_event': RouterMenu.gameEvent,
          'waypoint_data': RouterMenu.waypointData,
          'pool_template': RouterMenu.poolTemplate,
          'npc_vendor': RouterMenu.npcVendor,
          'gossip_menu_option': RouterMenu.gossipMenuOption,
          'creature_loot_template': RouterMenu.creatureLootTemplate,
          'gameobject_loot_template': RouterMenu.gameObjectLootTemplate,
          'item_loot_template': RouterMenu.itemTemplate,
          'spell_ranks': RouterMenu.spell,
          'creature_template_addon': RouterMenu.creatureTemplate,
          'spell_group': RouterMenu.spellGroup,
          'spell_group_stack_rules': RouterMenu.spellGroup,
        }.entries) {
          final result =
              await catalog.call({'query': pair.key}) as Map<String, Object?>;
          final features = (result['features'] as List<Object?>)
              .cast<Map<String, Object?>>();
          expect(
            features.any(
              (entry) => (entry['path'] as List<Object?>).contains(
                pair.value.listTitle(FoxyTexts.chinese),
              ),
            ),
            isTrue,
            reason: '${pair.key} should match ${pair.value.name}',
          );
        }
      },
    );

    test('resolves aliases without repeating template prefixes', () async {
      final catalog = FindFoxyFeatureTool([
        creature,
        _module(RouterMenu.gameObjectTemplate, '游戏对象模板'),
      ]);
      for (final pair in const {
        '生物': '生物模板',
        '游戏对象': '游戏对象模板',
        'creature_template_addon': '生物模板附加属性',
        'gameobject_template_addon': '游戏对象模板附加属性',
        'creature_text': '生物台词',
      }.entries) {
        expect(await catalog.call({'query': pair.key}), {
          'features': [containsPair('name', pair.value)],
        });
      }
    });

    test(
      'uses the pinned sidebar entry or the actual More card name',
      () async {
        final gem = _module(RouterMenu.gemProperty, '宝石属性配置');
        const query = {'query': 'foxy.dbc_gem_properties'};
        final unpinned = FindFoxyFeatureTool([gem]);
        final pinned = FindFoxyFeatureTool([gem.copyWith(isPinned: true)]);

        expect(await unpinned.call(query), {
          'features': [
            containsPair('path', ['更多', '宝石属性配置', '宝石属性列表']),
          ],
        });
        expect(await pinned.call(query), {
          'features': [
            allOf(
              containsPair('path', ['宝石属性列表']),
              containsPair('steps', startsWith('在侧栏打开「宝石属性配置」。')),
            ),
          ],
        });
        expect(
          await pinned.call({'query': '宝石属性详情'}),
          await pinned.call(query),
        );
      },
    );

    test('indexes settings sections and their visible controls', () async {
      await Future.wait(
        SettingSection.values.map((section) async {
          expect(
            await tool.call({
              'query': FoxyTexts.chinese.resolve(section.label),
            }),
            {
              'features': [
                containsPair('path', [
                  '设置',
                  FoxyTexts.chinese.resolve(section.label),
                ]),
              ],
            },
          );
        }),
      );
      await Future.wait(
        SettingEntry.values.map((entry) async {
          expect(
            await tool.call({
              'query': FoxyTexts.chinese.resolve(entry.actionLabel),
            }),
            {
              'features': [
                containsPair(
                  'path',
                  containsAllInOrder([
                    '设置',
                    FoxyTexts.chinese.resolve(entry.section.label),
                    FoxyTexts.chinese.resolve(entry.actionLabel),
                  ]),
                ),
              ],
            },
          );
        }),
      );
      expect(await tool.call({'query': '服务端目录'}), {
        'features': [
          containsPair('path', ['设置', '游戏环境', '目录设置', '服务端目录']),
        ],
      });
    });

    test(
      'finds the merchant tab by keyword and qualified table name',
      () async {
        final result = await tool.call({'query': ' NPC 商人 '});
        expect(result, {
          'features': [
            {
              'name': 'NPC 商人',
              'path': ['更多', '生物模板', '生物模板列表', '生物模板详情', '商人'],
              'steps': allOf(contains('编号（entry）'), contains('双击现有行编辑')),
            },
          ],
        });
        expect(await tool.call({'query': 'ACORE_WORLD.NPC_VENDOR'}), result);
      },
    );

    test(
      'describes replacement before the automatic DBC import step',
      () async {
        expect(await tool.call({'query': '导入 DBC'}), {
          'features': [
            {
              'name': '导入 DBC 文件',
              'path': ['设置', '数据工具', '导入 DBC'],
              'steps': stringContainsInOrder([
                '整表替换',
                'foxy.dbc_*',
                '设置 → 游戏环境 → 目录设置 → 服务端目录',
                '点击「导入 DBC」会弹出确认弹窗，点击「开始导入」后开始导入',
              ]),
            },
          ],
        });
      },
    );

    test(
      'uses generated list filter placeholders in lookup guidance',
      () async {
        final quest = FeatureEntity(menu: RouterMenu.questTemplate);
        final questTool = FindFoxyFeatureTool([quest]);
        expect(await questTool.call({'query': 'quest_template'}), {
          'features': [
            containsPair(
              'steps',
              allOf(contains('编号（ID）'), contains('标题（LogTitle）')),
            ),
          ],
        });
      },
    );

    test(
      'finds inline locale tables for primary modules and sub-tabs',
      () async {
        final quest = FeatureEntity(menu: RouterMenu.questTemplate);
        final combined = FindFoxyFeatureTool([creature, quest]);

        expect(await combined.call({'query': 'creature_template_locale'}), {
          'features': [
            {
              'name': '生物模板本地化',
              'path': ['更多', '生物模板', '生物模板列表', '生物模板详情', '本地化'],
              'steps': contains('本地化按钮'),
            },
          ],
        });
        expect(await combined.call({'query': 'quest_offer_reward_locale'}), {
          'features': [
            {
              'name': '任务模板奖励对话本地化',
              'path': ['更多', '任务模板', '任务模板列表', '任务模板详情', '奖励对话', '本地化'],
              'steps': allOf(contains('奖励对话'), contains('本地化按钮')),
            },
          ],
        });
      },
    );

    test('indexes dashboard capabilities and registered shortcuts', () async {
      await Future.wait(
        DashboardFeature.values.map((feature) async {
          expect(
            await tool.call({
              'query': FoxyTexts.chinese.resolve(feature.label),
            }),
            {
              'features': [
                containsPair(
                  'path',
                  containsAllInOrder([
                    '工作台',
                    FoxyTexts.chinese.resolve(feature.label),
                  ]),
                ),
              ],
            },
          );
        }),
      );
      await Future.wait(
        FoxyShortcut.values.map((shortcut) async {
          expect(
            await tool.call({'query': shortcut.displayLabel(isMac: true)}),
            {
              'features': [
                containsPair('name', FoxyTexts.chinese.resolve(shortcut.label)),
              ],
            },
          );
        }),
      );
      expect(await tool.call({'query': '导出 SQL'}), {
        'features': [containsPair('steps', contains('MySQL 补丁'))],
      });
      expect(await tool.call({'query': '回滚'}), {
        'features': [containsPair('name', '撤销变更')],
      });
      expect(await tool.call({'query': '引用查询'}), {
        'features': [
          {
            'name': FoxyTexts.chinese.resolve(FoxyShortcut.whereUsed.label),
            'path': [
              '工作台',
              '快捷操作',
              FoxyTexts.chinese.resolve(FoxyShortcut.whereUsed.label),
            ],
            'steps': allOf(
              contains('顶栏右上角'),
              contains('⌘U'),
              contains('Ctrl+U'),
            ),
          },
        ],
      });
      expect(await tool.call({'query': '问博学者'}), {
        'features': [
          {
            'name': FoxyTexts.chinese.resolve(FoxyShortcut.askAgent.label),
            'path': [
              '工作台',
              '快捷操作',
              FoxyTexts.chinese.resolve(FoxyShortcut.askAgent.label),
            ],
            'steps': allOf(
              contains('顶栏右上角'),
              contains('⌘L'),
              contains('Ctrl+L'),
            ),
          },
        ],
      });
    });

    test('includes precondition guidance for conditional loot tabs', () async {
      expect(await tool.call({'query': '怪物掉落'}), {
        'features': [containsPair('steps', contains('lootid'))],
      });
    });

    test('returns no GUI path for an unsupported table', () async {
      expect(await tool.call({'query': 'acore_auth.account_banned'}), {
        'features': isEmpty,
      });
    });

    test('rejects a blank query', () async {
      expect(await tool.call({'query': '  '}), contains('non-empty'));
    });
  });

  test(
    'chat advertises the GUI tool and returns its output to the model',
    () async {
      var requests = 0;
      final chat = AgentChatUseCase(
        provider: const AgentProviderConfig(
          baseUrl: 'https://example.test/v1',
          apiKey: 'test-key',
          model: 'test-model',
        ),
        catalog: const TableCatalog([]),
        dataSource: _UnusedSqlDataSource(),
        featureTool: tool,
        httpClient: MockClient((request) async {
          requests++;
          final body = jsonDecode(request.body) as Map<String, Object?>;
          if (requests == 1) {
            final tools = (body['tools'] as List<Object?>)
                .cast<Map<String, Object?>>();
            expect(
              tools.map((tool) => tool['name']),
              unorderedEquals([
                'list_tables',
                'describe_table',
                'describe_field_values',
                'describe_references',
                'server_time',
                'query_sql',
                'find_foxy_feature',
              ]),
            );
            expect(body['instructions'], contains('读取记录统一用 query_sql'));
            expect(
              body['instructions'],
              isNot(
                matches(
                  r'explain_sql|query_rows|get_row|count_rows|aggregate_rows',
                ),
              ),
            );
            expect(body['instructions'], contains('调用 find_foxy_feature'));
            expect(
              body['instructions'],
              allOf([
                contains('查询全量 DBC 数据一律查 `foxy.dbc_*`'),
                contains('不是仅供查询的参考表'),
                contains('导出为 `.dbc` 文件'),
                contains('默认为空（0 行）属正常现象'),
                contains('所需的 `foxy.dbc_*` 表缺失或整表为空'),
                contains('调用 find_foxy_feature 搜索「导入 DBC」'),
                contains('先按工具结果说明确认弹窗和整表替换范围'),
                contains('搜索「一键导出」「导出 DBC」或「导出 MPQ」'),
                contains("locale = 'zhCN'"),
              ]),
            );
            return _completedResponse([
              {
                'type': 'function_call',
                'call_id': 'find_feature',
                'name': 'find_foxy_feature',
                'arguments': jsonEncode({'query': 'npc_vendor'}),
              },
            ]);
          }

          final input = body['input'] as List<Object?>;
          final output = input.last as Map<String, Object?>;
          expect(output['type'], 'function_call_output');
          expect(output['call_id'], 'find_feature');
          expect(jsonDecode(output['output'] as String), {
            'features': [
              containsPair('path', ['更多', '生物模板', '生物模板列表', '生物模板详情', '商人']),
            ],
          });
          return _completedResponse([]);
        }),
      );
      addTearDown(chat.close);

      final events = await chat.run(AgentSession(), '去哪里编辑 NPC 商人？').toList();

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

FeatureEntity _module(RouterMenu menu, String name) =>
    FeatureEntity(name: name, description: '测试模块', menu: menu);

class _UnusedSqlDataSource extends Fake implements ReadOnlyDataSource {}
