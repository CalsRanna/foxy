import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/agent/use_case/agent_read_only_data_source.dart';
import 'package:foxy/feature/game_data/semantics/game_data_field_semantics.dart';
import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:laconic/laconic.dart';
import 'package:laconic_mysql/laconic_mysql.dart';

void main() {
  test(
    'spell fields use the current slot and return branches only on request',
    () async {
      const field = 'EffectMiscValue0';
      final catalog = AgentReadOnlyDataSource.buildCatalog(
        [
          for (final name in ['Effect0', 'EffectAura0', field])
            _row(Database.foxySchema, 'dbc_spell', name, 'int', '', ''),
        ],
        worldDatabase: 'world',
        semantics: GameDataFieldSemantics.values,
      );
      final driver = _ReadOnlyDriver(const []);
      final tool = createReadOnlyTools(
        catalog: catalog,
        dataSource: AgentReadOnlyDataSource(
          _AgentConfig({'database': 'world'}),
          laconic: Laconic(driver),
        ),
      ).firstWhere((tool) => tool.name == 'describe_field_values');
      Future<Map<String, Object?>> describe({
        Map<String, int>? context,
        bool includeBranches = false,
      }) async {
        final result = await tool.call({
          'table': 'foxy.dbc_spell',
          'column': field,
          'context': ?context,
          if (includeBranches) 'includeBranches': true,
        }) as Map<String, Object?>;
        return result['semantics']! as Map<String, Object?>;
      }

      final summary = await describe();
      expect(summary['dependsOn'], ['Effect0', 'EffectAura0']);
      expect(summary['branchKinds'], contains('enum'));
      expect(summary, isNot(contains('branches')));
      final full = await describe(includeBranches: true);
      final definition =
          GameDataFieldSemantics.values['foxy.dbc_spell']![field]!;
      expect(
        full['branches'],
        definition.toJson(column: field, texts: FoxyTexts.chinese)['branches'],
      );
      expect(summary['branchCount'], definition.branches.length);

      final partial = await describe(
        context: {'Effect0': 6, 'EffectAura1': 29, field: -2},
      );
      expect(partial['missingContext'], ['EffectAura0']);
      expect(partial, isNot(contains('branches')));
      expect(partial['value'], -2);
      expect(partial, isNot(contains('valueLabel')));
      final row = await describe(
        context: {'Effect0': 6, 'EffectAura0': 29, field: -2},
      );
      expect(row['status'], 'resolved');
      expect(row['valueLabel'], '全部属性（-2）');
      expect(row, isNot(contains('branches')));
      expect(driver.queries, isEmpty);
    },
  );

  test('builds the catalog for world and foxy tables', () {
    final catalog = AgentReadOnlyDataSource.buildCatalog([
      _row('acore_world', 'creature_template', 'entry', 'int', 'PRI', '编号'),
      _row('acore_world', 'creature_template', 'name', 'varchar', '', '名称'),
      _row(
        'acore_world',
        'creature_template',
        'created_at',
        'datetime',
        '',
        '',
      ),
      _row('acore_world', 'gameobject_template', 'entry', 'int', 'PRI', '编号'),
      _row(Database.foxySchema, 'activity_log', 'id', 'int', 'PRI', '编号'),
      _row(Database.foxySchema, 'activity_log', 'module', 'varchar', '', '模块'),
    ], worldDatabase: 'acore_world');

    final creature = catalog.find('creature_template');
    expect(creature, isNotNull);
    expect(creature!.database, '');
    expect(creature.qualifiedName, 'creature_template');
    expect(creature.label, '生物模板');
    expect(creature.columns, hasLength(3));
    final entry = creature.findColumn('entry')!;
    expect(entry.primaryKey, isTrue);
    expect(entry.label, '编号');
    expect(entry.type, 'int');
    expect(creature.findColumn('created_at')!.type, 'datetime');
    expect(catalog.find('gameobject_template')!.label, '游戏对象模板');

    final log = catalog.find('foxy.activity_log');
    expect(log, isNotNull);
    expect(log!.database, 'foxy');
    expect(catalog.find('activity_log'), isNotNull);
  });

  test('labels world *_dbc override tables separately from foxy.dbc_*', () {
    final catalog = AgentReadOnlyDataSource.buildCatalog([
      _row('acore_world', 'spell_dbc', 'ID', 'int', 'PRI', ''),
      _row(Database.foxySchema, 'dbc_spell', 'ID', 'int', 'PRI', ''),
      _row(Database.foxySchema, 'custom_dbc', 'id', 'int', 'PRI', ''),
    ], worldDatabase: 'acore_world');

    expect(catalog.find('spell_dbc')!.label, 'DBC 服务端覆写表（通常为空）');
    expect(catalog.find('foxy.dbc_spell')!.label, '法术');
    expect(catalog.find('foxy.custom_dbc')!.label, '');
  });

  test(
    'uses default characters and auth schemas on the existing connection',
    () async {
      final driver = _ReadOnlyDriver([]);
      final source = AgentReadOnlyDataSource(
        _AgentConfig({'database': 'acore_world'}),
        laconic: Laconic(driver),
      );

      await source.getCatalog();

      expect(
        driver.queries.single.sql,
        contains('from information_schema.columns'),
      );
      expect(driver.queries.single.params, [
        'acore_world',
        Database.foxySchema,
        'acore_characters',
        'acore_auth',
      ]);
    },
  );

  test(
    'loads newly added tables and updated columns on the next read',
    () async {
      final driver = _ReadOnlyDriver([
        _row(Database.foxySchema, 'dbc_spell', 'ID', 'int', 'PRI', ''),
        _row(Database.foxySchema, 'dbc_spell', 'old_column', 'int', '', ''),
      ]);
      final source = AgentReadOnlyDataSource(
        _AgentConfig({'database': 'acore_world'}),
        laconic: Laconic(driver),
      );
      final before = await source.getCatalog();
      expect(before.find('foxy.dbc_spell_icon'), isNull);
      expect(
        before.find('foxy.dbc_spell')!.findColumn('old_column'),
        isNotNull,
      );

      driver.catalogRows
        ..removeLast()
        ..addAll([
          _row(Database.foxySchema, 'dbc_spell', 'SpellIconID', 'int', '', ''),
          _row(Database.foxySchema, 'dbc_spell_icon', 'ID', 'int', 'PRI', ''),
        ]);

      final after = await source.getCatalog();
      expect(after.find('foxy.dbc_spell_icon'), isNotNull);
      final spell = after.find('foxy.dbc_spell')!;
      expect(spell.columns.map((column) => column.name), ['ID', 'SpellIconID']);
    },
  );

  test(
    'reads configured characters and auth tables without selecting credentials',
    () async {
      final driver = _ReadOnlyDriver([
        _row('world', 'shared', 'id', 'int', 'PRI', ''),
        _row('players', 'shared', 'guid', 'int', 'PRI', ''),
        _row('login', 'account', 'id', 'int', 'PRI', ''),
        _row('login', 'account', 'username', 'varchar', '', ''),
        _row('login', 'account', 'salt', 'binary', '', ''),
        _row('login', 'account', 'verifier', 'binary', '', ''),
        _row('login', 'account', 'session_key', 'binary', '', ''),
        _row('login', 'account', 'totp_secret', 'binary', '', ''),
        _row('login', 'secret_digest', 'id', 'int', 'PRI', ''),
      ]);
      final source = AgentReadOnlyDataSource(
        _AgentConfig({
          'database': 'world',
          'characters_database': 'players',
          'auth_database': 'login',
        }),
        laconic: Laconic(driver),
      );

      final catalog = await source.getCatalog();
      expect(driver.queries.single.params, [
        'world',
        Database.foxySchema,
        'players',
        'login',
      ]);
      expect(catalog.find('shared')!.qualifiedName, 'shared');
      expect(catalog.find('players.shared')!.database, 'players');
      expect(catalog.find('login.secret_digest'), isNull);
      expect(
        catalog.find('login.account')!.columns.map((column) => column.name),
        ['id', 'username'],
      );
    },
  );

  test(
    'drops credential columns from every auth table, not just account',
    () async {
      final driver = _ReadOnlyDriver([
        _row('login', 'account', 'id', 'int', 'PRI', ''),
        _row('login', 'account', 'salt', 'binary', '', ''),
        _row('login', 'battlenet_accounts', 'id', 'int', 'PRI', ''),
        _row('login', 'battlenet_accounts', 'email', 'varchar', '', ''),
        _row('login', 'battlenet_accounts', 'salt', 'binary', '', ''),
        _row('login', 'battlenet_accounts', 'verifier', 'binary', '', ''),
        _row(
          'login',
          'rbac_account_permissions',
          'accountId',
          'int',
          'PRI',
          '',
        ),
        _row('login', 'rbac_account_permissions', 'granted', 'tinyint', '', ''),
        _row('login', 'realmlist', 'id', 'int', 'PRI', ''),
        _row('login', 'realmlist', 'address', 'varchar', '', ''),
      ]);
      final source = AgentReadOnlyDataSource(
        _AgentConfig({'database': 'world', 'auth_database': 'login'}),
        laconic: Laconic(driver),
      );

      final catalog = await source.getCatalog();
      expect(
        catalog.find('login.battlenet_accounts')!.columns.map((c) => c.name),
        ['id', 'email'],
      );
      // Unrelated auth tables stay intact.
      expect(
        catalog
            .find('login.rbac_account_permissions')!
            .columns
            .map((c) => c.name),
        ['accountId', 'granted'],
      );
      expect(catalog.find('login.realmlist')!.columns.map((c) => c.name), [
        'id',
        'address',
      ]);
    },
  );

  test('maps common MySQL types to logical types', () {
    final catalog = AgentReadOnlyDataSource.buildCatalog([
      _row('acore_world', 't', 'a', 'bigint', '', ''),
      _row('acore_world', 't', 'b', 'decimal', '', ''),
      _row('acore_world', 't', 'c', 'tinyint', '', ''),
      _row('acore_world', 't', 'd', 'varchar', '', ''),
      _row('acore_world', 't', 'e', 'bit', '', ''),
    ], worldDatabase: 'acore_world');

    final table = catalog.find('t')!;
    expect(table.findColumn('a')!.type, 'int');
    expect(table.findColumn('b')!.type, 'decimal');
    expect(table.findColumn('c')!.type, 'int');
    expect(table.findColumn('d')!.type, 'text');
    expect(table.findColumn('e')!.type, 'bool');
  });

  test(
    'exposes logical inventory links using the configured character schema',
    () async {
      final driver = _ReadOnlyDriver([
        _row('players', 'character_inventory', 'item', 'int', 'PRI', ''),
        _row('players', 'item_instance', 'guid', 'int', 'PRI', ''),
        _row('players', 'item_instance', 'itemEntry', 'mediumint', '', ''),
        _row('world', 'item_template', 'entry', 'int', 'PRI', ''),
        _row('world', 'item_instance', 'guid', 'int', 'PRI', ''),
      ]);
      final source = AgentReadOnlyDataSource(
        _AgentConfig({'database': 'world', 'characters_database': 'players'}),
        laconic: Laconic(driver),
      );
      final catalog = await source.getCatalog();
      final describeReferences = createReadOnlyTools(
        catalog: catalog,
        dataSource: source,
      ).firstWhere((tool) => tool.name == 'describe_references');
      final result = await describeReferences.call({
        'table': 'players.item_instance',
      }) as Map<String, Object?>;
      expect(result['incoming'], [
        {
          'sourceTable': 'players.character_inventory',
          'sourceColumn': 'item',
          'targetTable': 'players.item_instance',
          'targetColumn': 'guid',
        },
      ]);
      expect(result['outgoing'], [
        {
          'sourceTable': 'players.item_instance',
          'sourceColumn': 'itemEntry',
          'targetTable': 'item_template',
          'targetColumn': 'entry',
        },
      ]);
      expect(driver.queries, hasLength(1));
    },
  );

  test('attaches field semantics from the generated registry', () {
    final catalog = AgentReadOnlyDataSource.buildCatalog(
      [_row('acore_world', 'creature_template', 'type', 'int', '', '')],
      worldDatabase: 'acore_world',
      semantics: const {
        'creature_template': {
          'type': ColumnSemantics.enumValues(
            label: FoxyMessage.literal('生物类型'),
            values: {1: FoxyMessage.literal('野兽')},
          ),
        },
      },
    );

    final column = catalog.find('creature_template')!.findColumn('type')!;
    expect(column.semantics, isNotNull);
    expect(FoxyTexts.chinese.resolve(column.semantics!.label), '生物类型');
    expect(FoxyTexts.chinese.resolve(column.semantics!.values[1]!), '野兽');
  });

  group('conditional field meanings', () {
    const type = 'ConditionTypeOrReference';
    const value1 = 'ConditionValue1';
    const value2 = 'ConditionValue2';
    const value3 = 'ConditionValue3';
    const rows = [
      {type: 2, value1: 67, value2: 123},
      {type: 31, value1: 3, value2: 123},
      {type: 31, value1: 5, value2: 123},
    ];

    late _ReadOnlyDriver driver;
    late List<AgentTool> tools;

    AgentTool tool(String name) =>
        tools.singleWhere((tool) => tool.name == name);

    Future<Map<String, Object?>> describe(
      String column, [
      Map<String, Object?>? context,
      bool includeBranches = false,
    ]) async {
      final result = await tool('describe_field_values').call({
        'table': 'conditions',
        'column': column,
        'context': ?context,
        if (includeBranches) 'includeBranches': true,
      }) as Map<String, Object?>;
      return result['semantics']! as Map<String, Object?>;
    }

    setUp(() async {
      driver = _ReadOnlyDriver(
        [type, value1, value2, value3]
            .map(
              (column) => _row('world', 'conditions', column, 'int', 'PRI', ''),
            )
            .toList(),
        resultRows: rows,
      );
      final source = AgentReadOnlyDataSource(
        _AgentConfig({'database': 'world'}),
        laconic: Laconic(driver),
      );
      tools = createReadOnlyTools(
        catalog: await source.getCatalog(),
        dataSource: source,
      );
    });

    test(
      'discovers the exact predicates before querying three equal values',
      () async {
        final schema = await tool(
          'describe_table',
        ).call({'table': 'conditions'}) as Map<String, Object?>;
        final table = schema['table']! as Map<String, Object?>;
        final columns = table['columns']! as List<Map<String, Object?>>;
        expect(columns.skip(1).map((column) => column['semantics']), [
          containsPair('dependsOn', [type]),
          containsPair('dependsOn', [type, value1]),
          containsPair('dependsOn', [type]),
        ]);
        final summary = await describe(value2);
        expect(summary['missingContext'], [type, value1]);
        expect(summary, isNot(contains('branches')));
        final discovery = await describe(value2, null, true);
        final branches = discovery['branches']! as List<Map<String, Object?>>;
        final creatureBranch = branches.singleWhere((branch) {
          final semantics = branch['semantics']! as Map<String, Object?>;
          final reference = semantics['reference'] as Map<String, Object?>?;
          return reference?['table'] == 'creature_template';
        });
        final conditions =
            creatureBranch['when']! as List<Map<String, Object?>>;
        expect(conditions, [
          {'column': type, 'operator': 'equals', 'value': 31},
          {'column': value1, 'operator': 'equals', 'value': 3},
        ]);

        const select = 'SELECT $type, $value1, $value2 FROM conditions';
        final querySql = tool('query_sql');
        final all =
            await querySql.call({'sql': select}) as Map<String, Object?>;
        final rawRows = all['rows']! as List<Map<String, Object?>>;
        expect(rawRows, rows);
        final explanations = await Future.wait(
          rawRows.map((row) => describe(value2, row)),
        );
        expect(
          explanations.map((result) => result['status']),
          everyElement('resolved'),
        );
        expect(explanations.map((result) => result['value']), [123, 123, 123]);
        expect(
          explanations.map(
            (result) =>
                (result['branch']! as Map<String, Object?>)['semantics'],
          ),
          [
            {'kind': 'number', 'label': '数量'},
            containsPair('reference', {
              'table': 'creature_template',
              'column': 'entry',
            }),
            containsPair('reference', {
              'table': 'gameobject_template',
              'column': 'entry',
            }),
          ],
        );

        expect(
          rawRows.where(
            (row) =>
                row[value2] == 123 &&
                conditions.every(
                  (condition) => row[condition['column']] == condition['value'],
                ),
          ),
          [rows[1]],
        );
        final predicates = conditions.map(
          (condition) => '${condition['column']} = ${condition['value']}',
        );
        await querySql.call({
          'sql': '$select WHERE ${predicates.join(' AND ')} AND $value2 = 123',
        });
        expect(
          driver.queries.last.sql,
          contains('WHERE $type = 31 AND $value1 = 3 AND $value2 = 123'),
        );
      },
    );

    test(
      'handles partial context, unknown selectors, unused and special values',
      () async {
        final partial = await describe(value2, {type: 31});
        expect(partial['status'], 'needsContext');
        expect(partial['missingContext'], [value1]);
        expect(partial['branchCount'], 4);
        expect(partial, isNot(contains('branches')));
        final expanded = await describe(value2, {type: 31}, true);
        expect(expanded['branches'], hasLength(4));

        final unknown = await describe(value2, {
          type: 31,
          value1: 99,
          value2: 123,
        });
        expect(unknown['status'], 'unknown');
        expect(unknown['value'], 123);

        final template = await describe(value2, {type: -3, value2: 0});
        expect(
          template['branch'],
          containsPair('semantics', {'kind': 'unused', 'label': '未使用'}),
        );

        final anyEntry = await describe(value2, {
          type: 31,
          value1: 3,
          value2: 0,
        });
        expect(anyEntry['valueLabel'], '不限制对象条目，无需联表');

        final standState = await describe(value2, {
          type: 42,
          value1: 0,
          value2: 1,
        });
        final standCategory = await describe(value2, {
          type: 42,
          value1: 1,
          value2: 1,
        });
        expect(standState['valueLabel'], '坐下');
        expect(standCategory['valueLabel'], isNot(standState['valueLabel']));

        expect(
          await tool('describe_field_values').call({
            'table': 'conditions',
            'column': value2,
            'context': {type: '31'},
          }),
          'Context column "$type" must be an integer.',
        );
      },
    );

    test(
      'resolves conditional meanings for smart_scripts, gameobject_template, '
      'disables, and item_template.subclass',
      () async {
        final catalog = AgentReadOnlyDataSource.buildCatalog(
          [
            _row('acore_world', 'smart_scripts', 'event_type', 'int', '', ''),
            _row('acore_world', 'smart_scripts', 'event_param6', 'int', '', ''),
            _row('acore_world', 'smart_scripts', 'action_type', 'int', '', ''),
            _row(
              'acore_world',
              'smart_scripts',
              'action_param1',
              'int',
              '',
              '',
            ),
            _row('acore_world', 'smart_scripts', 'target_type', 'int', '', ''),
            _row(
              'acore_world',
              'smart_scripts',
              'target_param1',
              'int',
              '',
              '',
            ),
            _row('acore_world', 'gameobject_template', 'type', 'int', '', ''),
            _row('acore_world', 'gameobject_template', 'Data1', 'int', '', ''),
            _row('acore_world', 'gameobject_template', 'Data23', 'int', '', ''),
            _row('acore_world', 'disables', 'sourceType', 'int', 'PRI', ''),
            _row('acore_world', 'disables', 'entry', 'int', 'PRI', ''),
            _row('acore_world', 'disables', 'flags', 'int', '', ''),
            _row('acore_world', 'item_template', 'class', 'int', '', ''),
            _row('acore_world', 'item_template', 'subclass', 'int', '', ''),
          ],
          worldDatabase: 'acore_world',
          semantics: GameDataFieldSemantics.values,
        );
        final describeValues = createReadOnlyTools(
          catalog: catalog,
          dataSource: AgentReadOnlyDataSource(
            _AgentConfig({'database': 'acore_world'}),
            laconic: Laconic(_ReadOnlyDriver(const [])),
          ),
        ).firstWhere((item) => item.name == 'describe_field_values');

        Future<Map<String, Object?>> resolve(
          String table,
          String column,
          Map<String, Object?> context,
        ) async {
          final result = await describeValues.call({
            'table': table,
            'column': column,
            'context': context,
          }) as Map<String, Object?>;
          return result['semantics']! as Map<String, Object?>;
        }

        final castSpell = await resolve('smart_scripts', 'action_param1', {
          'action_type': 11,
        });
        expect(castSpell['status'], 'resolved');
        expect(castSpell['branch'], {
          'label': contains('CAST'),
          'when': [
            {'column': 'action_type', 'operator': 'equals', 'value': 11},
          ],
          'semantics': containsPair('reference', {
            'table': 'foxy.dbc_spell',
            'column': 'ID',
          }),
        });

        final smartTarget = await resolve('smart_scripts', 'target_param1', {
          'target_type': 9,
        });
        expect(smartTarget['status'], 'resolved');
        expect(
          (smartTarget['branch']! as Map<String, Object?>)['semantics'],
          containsPair('reference', {
            'table': 'creature_template',
            'column': 'entry',
          }),
        );

        final unusedEventParam = await resolve(
          'smart_scripts',
          'event_param6',
          {'event_type': 0},
        );
        expect(
          (unusedEventParam['branch']! as Map<String, Object?>)['semantics'],
          containsPair('kind', 'unused'),
        );

        final chestLoot = await resolve('gameobject_template', 'Data1', {
          'type': 3,
        });
        expect(chestLoot['status'], 'resolved');
        expect(
          (chestLoot['branch']! as Map<String, Object?>)['semantics'],
          containsPair('reference', {
            'table': 'gameobject_loot_template',
            'column': 'Entry',
          }),
        );

        final unusedGoData = await resolve('gameobject_template', 'Data23', {
          'type': 0,
        });
        expect(
          (unusedGoData['branch']! as Map<String, Object?>)['semantics'],
          containsPair('kind', 'unused'),
        );

        final disableEntry = await resolve('disables', 'entry', {
          'sourceType': 0,
        });
        expect(
          (disableEntry['branch']! as Map<String, Object?>)['semantics'],
          containsPair('reference', {
            'table': 'foxy.dbc_spell',
            'column': 'ID',
          }),
        );

        final disableFlags = await resolve('disables', 'flags', {
          'sourceType': 0,
        });
        expect(
          (disableFlags['branch']! as Map<String, Object?>)['semantics'],
          containsPair('kind', 'flags'),
        );

        final unusedDisableFlags = await resolve('disables', 'flags', {
          'sourceType': 1,
        });
        expect(
          (unusedDisableFlags['branch']! as Map<String, Object?>)['semantics'],
          containsPair('kind', 'unused'),
        );

        final swordSubclass = await resolve('item_template', 'subclass', {
          'class': 2,
          'subclass': 7,
        });
        expect(swordSubclass['status'], 'resolved');
        expect(swordSubclass['valueLabel'], '单手剑');
      },
    );
  });

  test('skips rows with missing identifiers', () {
    final catalog = AgentReadOnlyDataSource.buildCatalog([
      _row('acore_world', '', 'x', 'int', '', ''),
      _row('', 't', 'x', 'int', '', ''),
      _row('acore_world', 't', '', 'int', '', ''),
    ], worldDatabase: 'acore_world');

    expect(catalog.tables, isEmpty);
  });
}

Map<String, Object?> _row(
  String schema,
  String table,
  String column,
  String dataType,
  String columnKey,
  String comment,
) => {
  'TABLE_SCHEMA': schema,
  'TABLE_NAME': table,
  'TABLE_TYPE': 'BASE TABLE',
  'COLUMN_NAME': column,
  'DATA_TYPE': dataType,
  'COLUMN_KEY': columnKey,
  'COLUMN_COMMENT': comment,
};

class _AgentConfig extends ConfigUtil {
  final Map<String, Object?> values;

  _AgentConfig(this.values);

  @override
  Future<Map<String, Object?>> load() async => values;
}

class _ReadOnlyDriver extends Fake implements DatabaseDriver {
  @override
  final SqlGrammar grammar = MysqlGrammar();
  final List<Map<String, Object?>> catalogRows;
  List<Map<String, Object?>> resultRows;
  final queries = <({String sql, List<Object?> params})>[];

  _ReadOnlyDriver(this.catalogRows, {this.resultRows = const []});

  @override
  Future<List<LaconicResult>> select(
    String sql, [
    List<Object?> params = const [],
  ]) async {
    queries.add((sql: sql, params: params));
    return sql.contains('from information_schema.columns')
        ? catalogRows.map(LaconicResult.fromMap).toList()
        : resultRows.map(LaconicResult.fromMap).toList();
  }
}
