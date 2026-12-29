import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_agent/src/tools/describe_references_tool.dart';
import 'package:foxy_agent/src/tools/read_only_tools.dart';
import 'package:foxy_i18n/message.dart';
import 'package:test/test.dart';

void main() {
  test('list_tables returns every table and filters by query', () async {
    const tool = ListTablesTool(_catalog);

    final all = _asMap(await tool.call({}));
    expect(all['count'], 3);
    expect(_asList(all['tables']), hasLength(3));

    final filtered = _asMap(await tool.call({'query': '物品'}));
    expect(_asList(filtered['tables']).single, {
      'name': 'item_template',
      'label': '物品模板',
    });

    final byName = _asMap(await tool.call({'query': 'CREATURE'}));
    expect(_asList(byName['tables']).single, {
      'name': 'creature_template',
      'label': '生物模板',
    });
  });

  test('list_tables exposes qualified names for other databases', () async {
    const tool = ListTablesTool(_catalog);

    final result = _asMap(await tool.call({'query': 'foxy'}));

    expect(_asList(result['tables']).single, {
      'name': 'foxy.activity_log',
      'database': 'foxy',
      'label': '操作日志',
    });
  });

  test(
    'describe_table returns the schema and column semantics summaries',
    () async {
      const tool = DescribeTableTool(_catalog);

      final result = _asMap(await tool.call({'table': 'creature_template'}));

      final table = _asMap(result['table']);
      expect(table['name'], 'creature_template');
      expect(table['label'], '生物模板');
      final columns = _asList(table['columns']);
      expect(columns, hasLength(5));
      final entry = _asMap(columns.first);
      expect(entry['name'], 'entry');
      expect(entry['primaryKey'], true);
      expect(entry['type'], 'int');

      final type = _asMap(
        columns.firstWhere((column) => _asMap(column)['name'] == 'type'),
      );
      final semantics = _asMap(type['semantics']);
      expect(semantics['kind'], 'enum');
      expect(semantics['label'], '生物类型');
      expect(semantics.containsKey('values'), isFalse);

      final plain = _asMap(
        columns.firstWhere((column) => _asMap(column)['name'] == 'name'),
      );
      expect(plain.containsKey('semantics'), isFalse);
    },
  );

  test('describe_table resolves unique bare names', () async {
    const tool = DescribeTableTool(_catalog);

    final result = _asMap(await tool.call({'table': 'activity_log'}));

    final table = _asMap(result['table']);
    expect(table['name'], 'foxy.activity_log');
    expect(table['database'], 'foxy');
  });

  test('describe_table rejects ambiguous bare names', () async {
    const catalog = TableCatalog([
      TableInfo(name: 'activity_log', database: 'world'),
      TableInfo(name: 'activity_log', database: 'foxy'),
    ]);
    const tool = DescribeTableTool(catalog);

    final result = await tool.call({'table': 'activity_log'});

    expect(result, contains('Ambiguous table name "activity_log"'));
  });

  test('describe_table reports unknown tables', () async {
    const tool = DescribeTableTool(_catalog);

    final result = await tool.call({'table': 'nope'});

    expect(result, contains('Unknown table "nope"'));
  });

  test('describe_field_values returns the full enum mapping', () async {
    const tool = DescribeFieldValuesTool(_catalog);

    final result = _asMap(
      await tool.call({'table': 'creature_template', 'column': 'type'}),
    );

    final semantics = _asMap(result['semantics']);
    expect(semantics['kind'], 'enum');
    expect(semantics['label'], '生物类型');
    expect(_asMap(semantics['values'])['4'], '元素生物');
  });

  test('describe_field_values returns flag definitions', () async {
    const tool = DescribeFieldValuesTool(_catalog);

    final result = _asMap(
      await tool.call({'table': 'creature_template', 'column': 'unit_flags'}),
    );

    final semantics = _asMap(result['semantics']);
    expect(semantics['kind'], 'flags');
    final flags = _asList(semantics['flags']);
    expect(flags, hasLength(2));
    expect(_asMap(flags.last)['value'], 64);
  });

  test('describe_field_values reports columns without semantics', () async {
    const tool = DescribeFieldValuesTool(_catalog);

    final result = await tool.call({
      'table': 'creature_template',
      'column': 'name',
    });

    expect(result, contains('No semantic definition'));
  });

  test('createReadOnlyTools builds the full toolset', () {
    final tools = createReadOnlyTools(
      catalog: _catalog,
      dataSource: _FakeDataSource([]),
    );

    expect(tools.map((tool) => tool.name), [
      'list_tables',
      'describe_table',
      'describe_field_values',
      'describe_references',
      'server_time',
      'query_sql',
    ]);
  });

  test(
    'the same target retains distinct positive and negative joins',
    () async {
      const target = ColumnSemantics.reference(
        label: FoxyMessage.literal('目标'),
        reference: ColumnReference(table: 'records', column: 'id'),
      );
      final tool = DescribeReferencesTool(
        TableCatalog([
          TableInfo(
            name: 'records',
            columns: [
              const ColumnInfo(name: 'id'),
              ColumnInfo(
                name: 'link',
                semantics: ColumnSemantics.conditional(
                  label: FoxyMessage.literal('关联'),
                  dependsOn: const ['link'],
                  branches: (_) => const [
                    ColumnSemanticBranch(
                      label: FoxyMessage.literal('正值'),
                      when: [ColumnSemanticCondition.greaterThan('link', 0)],
                      semantics: target,
                    ),
                    ColumnSemanticBranch(
                      label: FoxyMessage.literal('负值'),
                      when: [ColumnSemanticCondition.lessThan('link', 0)],
                      semantics: target,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ]),
      );
      final result = _asMap(await tool.call({'table': 'records'}));
      final edges = _asList(result['incoming']).cast<Map<String, Object?>>();
      expect(edges.map((edge) => edge['matchMode'] ?? 'exact'), [
        'exact',
        'negated',
      ]);
      expect(result['outgoing'], edges);
    },
  );

  test('describe_references reports incoming and outgoing edges', () async {
    const catalog = TableCatalog([
      TableInfo(
        name: 'items',
        database: 'foxy',
        columns: [
          ColumnInfo(name: 'id', type: 'int', primaryKey: true),
          ColumnInfo(name: 'name'),
        ],
      ),
      TableInfo(
        name: 'links',
        columns: [
          ColumnInfo(name: 'id', type: 'int', primaryKey: true),
          ColumnInfo(
            name: 'item',
            type: 'int',
            semantics: ColumnSemantics.reference(
              label: FoxyMessage.literal('物品'),
              reference: ColumnReference(table: 'foxy.items', column: 'id'),
            ),
          ),
          ColumnInfo(
            name: 'many',
            type: 'int',
            semantics: ColumnSemantics.reference(
              label: FoxyMessage.literal('多项'),
              reference: ColumnReference(table: 'foxy.items', column: 'name'),
            ),
          ),
        ],
      ),
    ]);
    const tool = DescribeReferencesTool(catalog);

    final result = _asMap(await tool.call({'table': 'items'}));

    final incoming = _asList(result['incoming']).cast<Map<String, Object?>>();
    expect(incoming.map((edge) => edge['sourceColumn']), ['item', 'many']);
    expect(incoming.first, {
      'sourceTable': 'links',
      'sourceColumn': 'item',
      'targetTable': 'foxy.items',
      'targetColumn': 'id',
    });
    expect(_asList(result['outgoing']), isEmpty);

    final links = _asMap(await tool.call({'table': 'links'}));
    expect(_asList(links['incoming']), isEmpty);
    expect(_asList(links['outgoing']), incoming);
  });

  test(
    'describe_references reports deduplicated conditional references',
    () async {
      final catalog = TableCatalog([
        const TableInfo(
          name: 'dbc_spell',
          database: 'foxy',
          columns: [ColumnInfo(name: 'ID', type: 'int', primaryKey: true)],
        ),
        const TableInfo(
          name: 'quest_template',
          columns: [ColumnInfo(name: 'ID', type: 'int', primaryKey: true)],
        ),
        TableInfo(
          name: 'disables',
          columns: [
            const ColumnInfo(name: 'sourceType', type: 'int', primaryKey: true),
            ColumnInfo(
              name: 'entry',
              type: 'int',
              primaryKey: true,
              semantics: ColumnSemantics.conditional(
                label: FoxyMessage.literal('目标 ID'),
                dependsOn: const ['sourceType'],
                branches: (_) => const [
                  ColumnSemanticBranch(
                    label: FoxyMessage.literal('法术'),
                    when: [ColumnSemanticCondition.equals('sourceType', 0)],
                    semantics: ColumnSemantics.reference(
                      label: FoxyMessage.literal('法术 ID'),
                      reference: ColumnReference(
                        table: 'foxy.dbc_spell',
                        column: 'ID',
                      ),
                    ),
                  ),
                  ColumnSemanticBranch(
                    label: FoxyMessage.literal('法术（重复目标）'),
                    when: [ColumnSemanticCondition.equals('sourceType', 9)],
                    semantics: ColumnSemantics.reference(
                      label: FoxyMessage.literal('法术 ID'),
                      reference: ColumnReference(
                        table: 'foxy.dbc_spell',
                        column: 'ID',
                      ),
                    ),
                  ),
                  ColumnSemanticBranch(
                    label: FoxyMessage.literal('任务'),
                    when: [ColumnSemanticCondition.equals('sourceType', 1)],
                    semantics: ColumnSemantics.reference(
                      label: FoxyMessage.literal('任务 ID'),
                      reference: ColumnReference(
                        table: 'quest_template',
                        column: 'ID',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ]);
      final tool = DescribeReferencesTool(catalog);

      final spellRefs = _asMap(await tool.call({'table': 'foxy.dbc_spell'}));
      expect(spellRefs['incoming'], [
        {
          'sourceTable': 'disables',
          'sourceColumn': 'entry',
          'targetTable': 'foxy.dbc_spell',
          'targetColumn': 'ID',
          'conditional': true,
          'dependsOn': ['sourceType'],
        },
      ]);
      expect(_asList(spellRefs['outgoing']), isEmpty);

      final disableRefs = _asMap(await tool.call({'table': 'disables'}));
      expect(_asList(disableRefs['incoming']), isEmpty);
      expect(disableRefs['outgoing'], [
        {
          'sourceTable': 'disables',
          'sourceColumn': 'entry',
          'targetTable': 'foxy.dbc_spell',
          'targetColumn': 'ID',
          'conditional': true,
          'dependsOn': ['sourceType'],
        },
        {
          'sourceTable': 'disables',
          'sourceColumn': 'entry',
          'targetTable': 'quest_template',
          'targetColumn': 'ID',
          'conditional': true,
          'dependsOn': ['sourceType'],
        },
      ]);
    },
  );

  test('describe_references resolves target column case-insensitively and emits canonical column name', () async {
    const catalog = TableCatalog([
      TableInfo(
        name: 'creature_template',
        columns: [
          ColumnInfo(
            name: 'lootid',
            type: 'int',
            semantics: ColumnSemantics.reference(
              label: FoxyMessage.literal('击杀掉落'),
              reference: ColumnReference(
                table: 'creature_loot_template',
                column: 'entry',
              ),
            ),
          ),
        ],
      ),
      TableInfo(
        name: 'creature_loot_template',
        columns: [ColumnInfo(name: 'Entry', type: 'int', primaryKey: true)],
      ),
    ]);
    final tool = DescribeReferencesTool(catalog);

    final creatureRefs = _asMap(
      await tool.call({'table': 'creature_template'}),
    );
    expect(creatureRefs['outgoing'], [
      {
        'sourceTable': 'creature_template',
        'sourceColumn': 'lootid',
        'targetTable': 'creature_loot_template',
        'targetColumn': 'Entry',
      },
    ]);

    final lootRefs = _asMap(
      await tool.call({'table': 'creature_loot_template'}),
    );
    expect(lootRefs['incoming'], [
      {
        'sourceTable': 'creature_template',
        'sourceColumn': 'lootid',
        'targetTable': 'creature_loot_template',
        'targetColumn': 'Entry',
      },
    ]);
  });

  test(
    'describe_field_values evaluates greaterThan conditional branches',
    () async {
      final catalog = TableCatalog([
        TableInfo(
          name: 'creature_loot_template',
          columns: [
            const ColumnInfo(name: 'Reference', type: 'int'),
            ColumnInfo(
              name: 'Item',
              type: 'int',
              semantics: ColumnSemantics.conditional(
                label: FoxyMessage.literal('掉落物品或引用槽位'),
                dependsOn: const ['Reference'],
                branches: (deps) => [
                  ColumnSemanticBranch(
                    label: FoxyMessage.literal('直接掉落'),
                    when: [ColumnSemanticCondition.equals(deps.single, 0)],
                    semantics: const ColumnSemantics.reference(
                      label: FoxyMessage.literal('物品'),
                      reference: ColumnReference(
                        table: 'item_template',
                        column: 'entry',
                      ),
                    ),
                  ),
                  ColumnSemanticBranch(
                    label: FoxyMessage.literal('引用槽位'),
                    when: [ColumnSemanticCondition.greaterThan(deps.single, 0)],
                    semantics: const ColumnSemantics.number(
                      label: FoxyMessage.literal('槽位标识'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ]);
      final tool = DescribeFieldValuesTool(catalog);

      const args = {'table': 'creature_loot_template', 'column': 'Item'};
      final summary = _asMap(_asMap(await tool.call(args))['semantics']);
      expect(summary['status'], 'needsContext');
      expect(summary['missingContext'], ['Reference']);
      expect(summary['branchCount'], 2);
      expect(summary['branchKinds'], unorderedEquals(['reference', 'number']));
      expect(summary, isNot(contains('branches')));
      final expanded = _asMap(
        _asMap(
          await tool.call({...args, 'includeBranches': true}),
        )['semantics'],
      );
      expect(expanded['branches'], hasLength(2));
      for (final invalid in ['yes', 1, null]) {
        expect(
          await tool.call({...args, 'includeBranches': invalid}),
          '"includeBranches" must be a boolean.',
        );
      }

      final refRow = _asMap(
        await tool.call({
          'table': 'creature_loot_template',
          'column': 'Item',
          'context': {'Reference': 10001},
        }),
      );
      final semantics = _asMap(refRow['semantics']);
      expect(_asMap(semantics['branch'])['label'], '引用槽位');
    },
  );

  test('server_time returns the data source clock', () async {
    final source = _FakeDataSource([]);
    expect(await ServerTimeTool(source).call({}), {
      'localTime': '2026-11-21 12:00:00',
      'sessionTimeZone': '+08:00',
    });
  });

  test(
    'describe_table and describe_field_values include column description',
    () async {
      const catalog = TableCatalog([
        TableInfo(
          name: 'item_template',
          label: '物品模板',
          columns: [
            ColumnInfo(
              name: 'delay',
              label: '攻击速度',
              type: 'int',
              semantics: ColumnSemantics.number(
                label: FoxyMessage.literal('攻击速度'),
                description: FoxyMessage.literal('单位毫秒，2000 表示 2.0 秒。'),
              ),
            ),
            ColumnInfo(
              name: 'ScriptName',
              label: '脚本名',
              type: 'varchar',
              semantics: ColumnSemantics.text(
                label: FoxyMessage.literal('脚本名'),
                description: FoxyMessage.literal('绑定服务端 C++ 脚本名称。'),
              ),
            ),
          ],
        ),
      ]);

      final tableResult = _asMap(
        await const DescribeTableTool(catalog).call({'table': 'item_template'}),
      );
      final columns = _asList(_asMap(tableResult['table'])['columns']);
      final delay = _asMap(columns.first);
      expect(_asMap(delay['semantics'])['description'], '单位毫秒，2000 表示 2.0 秒。');
      final script = _asMap(columns.last);
      expect(_asMap(script['semantics'])['kind'], 'text');
      expect(_asMap(script['semantics'])['description'], '绑定服务端 C++ 脚本名称。');

      final fieldResult = _asMap(
        await const DescribeFieldValuesTool(catalog)
            .call({'table': 'item_template', 'column': 'delay'}),
      );
      expect(
        _asMap(fieldResult['semantics'])['description'],
        '单位毫秒，2000 表示 2.0 秒。',
      );
    },
  );
}

const _catalog = TableCatalog([
  TableInfo(
    name: 'creature_template',
    label: '生物模板',
    columns: [
      ColumnInfo(name: 'entry', label: '编号', type: 'int', primaryKey: true),
      ColumnInfo(name: 'name', label: '名称'),
      ColumnInfo(name: 'minlevel', label: '最低等级', type: 'int'),
      ColumnInfo(
        name: 'type',
        label: '生物类型',
        type: 'int',
        semantics: ColumnSemantics.enumValues(
          label: FoxyMessage.literal('生物类型'),
          values: {
            1: FoxyMessage.literal('野兽'),
            4: FoxyMessage.literal('元素生物'),
          },
        ),
      ),
      ColumnInfo(
        name: 'unit_flags',
        label: '单位标志',
        type: 'int',
        semantics: ColumnSemantics.flags(
          label: FoxyMessage.literal('单位标志'),
          flags: [
            ColumnFlag(value: 1, label: FoxyMessage.literal('不可攻击')),
            ColumnFlag(value: 64, label: FoxyMessage.literal('不可选择')),
          ],
        ),
      ),
    ],
  ),
  TableInfo(
    name: 'item_template',
    label: '物品模板',
    columns: [
      ColumnInfo(name: 'entry', label: '编号', type: 'int', primaryKey: true),
      ColumnInfo(name: 'name', label: '名称'),
    ],
  ),
  TableInfo(
    name: 'activity_log',
    database: 'foxy',
    label: '操作日志',
    columns: [
      ColumnInfo(name: 'id', label: '编号', type: 'int', primaryKey: true),
      ColumnInfo(name: 'module', label: '模块'),
      ColumnInfo(name: 'action_type', label: '操作类型'),
      ColumnInfo(name: 'entity_name', label: '实体名称'),
      ColumnInfo(name: 'created_at', label: '时间'),
    ],
  ),
]);

List<Object?> _asList(Object? value) => value! as List<Object?>;

Map<String, Object?> _asMap(Object? value) => value! as Map<String, Object?>;

final class _FakeDataSource implements ReadOnlyDataSource {
  final List<Map<String, Object?>> rows;

  _FakeDataSource(this.rows);

  @override
  Future<List<Map<String, Object?>>> querySql(ReadOnlySql sql) async => rows;

  @override
  Future<Map<String, Object?>> serverTime() async => {
    'localTime': '2026-11-21 12:00:00',
    'sessionTimeZone': '+08:00',
  };
}
