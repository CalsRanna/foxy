import 'package:foxy/app/catalog/reference_graph.dart';
import 'package:foxy/feature/integrity/model/integrity_models.dart';
import 'package:foxy/feature/integrity/use_case/integrity_cycle_check.dart';
import 'package:foxy/feature/integrity/use_case/integrity_reference_check.dart';
import 'package:foxy/feature/integrity/use_case/integrity_scan_reader.dart';
import 'package:foxy/feature/integrity/use_case/integrity_scan_results.dart';
import 'package:foxy_core/foxy_core.dart';

/// The configured checks and the tables they depend on.
final class IntegrityScanRules {
  /// Upper threshold for loot group `SUM(Chance)` checks.
  ///
  /// `*_loot_template.Chance` is stored as a MySQL single-precision `FLOAT`, so
  /// groups whose decimal values sum to exactly 100 can evaluate slightly above
  /// 100 (e.g. `100.0000014`). A 0.001 tolerance absorbs float drift while
  /// keeping every reported total strictly above 100 when formatted to 4
  /// decimal places.
  static const lootGroupChanceLimit = 100.001;

  /// All loot template tables carrying `Entry`, `Item`, `Reference`, `Chance`
  /// and `GroupId` columns.
  static const lootTables = <String>[
    'creature_loot_template',
    'disenchant_loot_template',
    'fishing_loot_template',
    'gameobject_loot_template',
    'item_loot_template',
    'mail_loot_template',
    'milling_loot_template',
    'pickpocketing_loot_template',
    'prospecting_loot_template',
    'reference_loot_template',
    'skinning_loot_template',
    'spell_loot_template',
  ];

  // Keep the scan scope and table order independent of unrelated references.
  static const _questRelationColumns = <String, Set<String>>{
    'creature_queststarter': {'id', 'quest'},
    'creature_questender': {'id', 'quest'},
    'gameobject_queststarter': {'id', 'quest'},
    'gameobject_questender': {'id', 'quest'},
    'game_event_creature_quest': {'eventEntry', 'id', 'quest'},
    'game_event_gameobject_quest': {'eventEntry', 'id', 'quest'},
    'game_event_seasonal_questrelation': {'eventEntry', 'questId'},
  };

  final ReferenceGraph _graph;
  final IntegrityScanReader _reader;
  final IntegrityScanResults _results;

  late final _references = IntegrityReferenceCheck(_reader, _results);
  late final _cycles = IntegrityCycleCheck(_reader, _results);
  late final _questRelationEdges = <ReferenceEdge>[
    for (final entry in _questRelationColumns.entries)
      for (final edge in _graph.outgoingEdges(entry.key))
        if (entry.value.contains(edge.sourceColumn)) edge,
  ];

  IntegrityScanRules(this._graph, this._reader, this._results);

  Set<String> requiredTables() {
    final result = <String>{
      ...lootTables,
      'item_template',
      'npc_vendor',
      'game_event_npc_vendor',
      for (final edge in _questRelationEdges) ...[
        edge.sourceTable,
        edge.targetTable,
      ],
      'creature',
      'creature_addon',
      'creature_formations',
      'creature_movement_override',
      'creature_template',
      'gameobject',
      'gameobject_addon',
      'gameobject_template',
      'waypoint_data',
      'smart_scripts',
      'gossip_menu',
      'pool_template',
      'pool_pool',
      'pool_creature',
      'pool_gameobject',
      'pool_quest',
      'game_event',
      'game_event_creature',
      'game_event_gameobject',
      'game_event_pool',
      'game_event_prerequisite',
      'foxy.dbc_item',
    };
    for (final edge in _graph.allEdges) {
      if (!edge.isSourceDbcTable && edge.isTargetDbcTable) {
        result.add(edge.sourceTable);
        result.add(edge.targetTable);
        final overrideTable = _worldDbcOverrideTable(edge.targetTable);
        if (overrideTable != null) result.add(overrideTable);
      }
    }
    return result;
  }

  /// Returns true when the rule was skipped because DBC data is missing.
  Future<bool> runRule(IntegrityRuleId rule) {
    return switch (rule) {
      IntegrityRuleId.lootItemMissing => _ruleLootItemMissing(),
      IntegrityRuleId.vendorItemMissing => _ruleVendorItemMissing(),
      IntegrityRuleId.questRelationMissing => _ruleQuestRelationMissing(),
      IntegrityRuleId.creatureConfigBroken => _ruleCreatureConfigBroken(),
      IntegrityRuleId.spawnReferenceBroken => _ruleSpawnReferenceBroken(),
      IntegrityRuleId.lootGroupChanceExceeded => _ruleLootGroupChanceExceeded(),
      IntegrityRuleId.poolEventBroken => _rulePoolEventBroken(),
      IntegrityRuleId.referenceLootBroken => _ruleReferenceLootBroken(),
      IntegrityRuleId.itemNotSyncedDbc => _ruleItemNotSyncedDbc(),
      IntegrityRuleId.worldDbcReferenceMissing =>
        _ruleWorldDbcReferenceMissing(),
    };
  }

  String _reachableParentSql(String table, String column, String valueSql) {
    final parent = _reader.tableSql(table);
    final key = _reader.columnName(table, column);
    if (parent == null || key == null) return 'FALSE';
    return 'EXISTS (SELECT 1 FROM $parent p WHERE p.${_reader.quote(key)} = $valueSql)';
  }

  Future<bool> _ruleCreatureConfigBroken() async {
    await _references.check(
      sourceTable: 'creature_template',
      sourceColumn: 'lootid',
      targetTable: 'creature_loot_template',
      targetColumn: 'Entry',
      reasonBuilder: (value, _) =>
          '掉落编号 lootid = $value 在 creature_loot_template 中不存在',
    );
    await _references.check(
      sourceTable: 'creature_template',
      sourceColumn: 'gossip_menu_id',
      targetTable: 'gossip_menu',
      targetColumn: 'MenuID',
      reasonBuilder: (value, _) =>
          '对话菜单 gossip_menu_id = $value 在 gossip_menu 中不存在',
    );
    return false;
  }

  Future<bool> _ruleItemNotSyncedDbc() async {
    const dbcTable = 'foxy.dbc_item';
    if (!_reader.hasTable(dbcTable)) {
      _results.recordSkippedDbc(dbcTable);
      return true;
    }
    final itemSql = _reader.tableSql('item_template');
    final dbcSql = _reader.tableSql(dbcTable);
    final entryCol = _reader.columnName('item_template', 'entry');
    final idCol = _reader.columnName(dbcTable, 'ID');
    if (itemSql == null || dbcSql == null) return false;
    if (entryCol == null || idCol == null) return false;

    final whereSql =
        'NOT EXISTS (SELECT 1 FROM $dbcSql d '
        'WHERE d.${_reader.quote(idCol)} = t.${_reader.quote(entryCol)})';
    final cursorCols = _reader.cursorKeyFor('item_template');
    final dbcFile = _results.dbcFileName(dbcTable);
    Future<void> handleRows(List<Map<String, Object?>> rows) async {
      _results.addCount(rows.length);
      for (final row in rows) {
        final entry = row[entryCol.toLowerCase()];
        await _results.addIssue(
          table: 'item_template',
          reason: '世界库中存在，$dbcFile 中没有对应记录',
          keyValues: {entryCol: entry},
          recordKey: '$entry',
        );
      }
    }

    await _reader.forEachPage(
      selectSql: 'SELECT ${_reader.selectColumns([entryCol], cursorCols)}',
      fromSql: 'FROM $itemSql t',
      whereSql: whereSql,
      cursorColumns: cursorCols,
      orderBySql: _reader.cursorOrderBy('t', cursorCols ?? [entryCol]),
      onBatch: handleRows,
    );
    _results.recordScanned('item_template');
    return false;
  }

  Future<bool> _ruleLootGroupChanceExceeded() async {
    for (final table in lootTables) {
      final tableSql = _reader.tableSql(table);
      if (tableSql == null) continue;
      final entryCol = _reader.columnName(table, 'Entry');
      final groupCol = _reader.columnName(table, 'GroupId');
      final chanceCol = _reader.columnName(table, 'Chance');
      final itemCol = _reader.columnName(table, 'Item');
      if (entryCol == null || groupCol == null || chanceCol == null) continue;

      final keyCols = _reader.routeKeyColumns(table);
      final effectiveKeyCols = keyCols.isEmpty ? [entryCol, ?itemCol] : keyCols;
      final entry = _reader.quote(entryCol);
      final groupId = _reader.quote(groupCol);
      final rowKeys = [
        for (final column in effectiveKeyCols)
          if (column != entryCol && column != groupCol) _reader.quote(column),
      ];
      // Only the first key can use MIN: the lowest Item and Reference may
      // belong to different rows. Take remaining keys from the same first row.
      final rowOrder = rowKeys.map((column) => 'r.$column').join(', ');
      final selectParts = [
        't.$entry',
        't.$groupId',
        if (rowKeys.isNotEmpty) 'MIN(t.${rowKeys.first}) AS ${rowKeys.first}',
        for (final column in rowKeys.skip(1))
          '(SELECT r.$column FROM $tableSql r '
              'WHERE r.$entry = t.$entry AND r.$groupId = t.$groupId '
              'ORDER BY $rowOrder LIMIT 1) AS $column',
      ];

      final totalAlias = 'total_chance';
      final selectSql =
          'SELECT ${selectParts.join(', ')}, '
          'SUM(t.${_reader.quote(chanceCol)}) AS $totalAlias';
      final whereSql = 't.$groupId > 0';
      final groupBySql =
          'GROUP BY t.$entry, t.$groupId '
          'HAVING SUM(t.${_reader.quote(chanceCol)}) > '
          '$lootGroupChanceLimit';
      final orderBySql = 'ORDER BY t.$entry, t.$groupId';
      Future<void> handleRows(List<Map<String, Object?>> rows) async {
        _results.addCount(rows.length);
        for (final row in rows) {
          final total = _parseNum(row[totalAlias.toLowerCase()]);
          final formatted = total == null ? '?' : _formatNumber(total);
          final group = row[groupCol.toLowerCase()];
          await _results.addIssue(
            table: table,
            reason: '分组 $group 概率合计 $formatted%，超过 100%',
            keyValues: _results.keyValues(effectiveKeyCols, row),
            recordKey: _results.formatRecordKey([entryCol, groupCol], row),
          );
        }
      }

      final cursorCols = _reader.nonNullableCursorColumns(table, [
        entryCol,
        groupCol,
      ]);
      await _reader.forEachPage(
        selectSql: selectSql,
        fromSql: 'FROM $tableSql t',
        whereSql: whereSql,
        groupBySql: groupBySql,
        cursorColumns: cursorCols,
        orderBySql: orderBySql,
        onBatch: handleRows,
      );
      _results.recordScanned(table);
    }
    return false;
  }

  Future<bool> _ruleLootItemMissing() async {
    for (final table in lootTables) {
      final referenceCol = _reader.columnName(table, 'Reference');
      if (referenceCol == null) continue;
      await _references.check(
        sourceTable: table,
        sourceColumn: 'Item',
        targetTable: 'item_template',
        targetColumn: 'entry',
        extraWhereSql: 't.${_reader.quote(referenceCol)} = 0',
        displayColumns: const ['Entry', 'Item'],
        reasonBuilder: (value, _) => '物品 $value 在 item_template 中不存在',
      );
    }
    return false;
  }

  Future<bool> _rulePoolEventBroken() async {
    Future<void> check(
      String sourceTable,
      String sourceColumn,
      String targetTable,
      String targetColumn,
      String Function(Object? value) reason,
    ) {
      return _references.check(
        sourceTable: sourceTable,
        sourceColumn: sourceColumn,
        targetTable: targetTable,
        targetColumn: targetColumn,
        reasonBuilder: (value, _) => reason(value),
      );
    }

    await check(
      'pool_pool',
      'mother_pool',
      'pool_template',
      'entry',
      (value) => '父刷新池 mother_pool = $value 在 pool_template 中不存在',
    );
    await check(
      'pool_pool',
      'pool_id',
      'pool_template',
      'entry',
      (value) => '子刷新池 pool_id = $value 在 pool_template 中不存在',
    );
    for (final table in const [
      'pool_creature',
      'pool_gameobject',
      'game_event_creature',
      'game_event_gameobject',
      'game_event_npc_vendor',
    ]) {
      final pool = table.startsWith('pool_');
      final parentKey = pool ? 'pool_entry' : 'eventEntry';
      final columns = [
        parentKey,
        'guid',
        if (table == 'game_event_npc_vendor') 'item',
      ];
      if (pool) {
        await _references.check(
          sourceTable: table,
          sourceColumn: parentKey,
          targetTable: 'pool_template',
          targetColumn: 'entry',
          displayColumns: columns,
          canLocateSql: 'FALSE',
          reasonBuilder: (value, _) =>
              '刷新池 pool_entry = $value 在 pool_template 中不存在',
        );
      }
      if (_reader.columnName(table, parentKey) == null) continue;
      for (final edge in _graph.outgoingEdges(table)) {
        if (edge.sourceColumn != 'guid') continue;
        final parent = pool ? '刷新池' : '事件';
        final parentSql = pool
            ? _reachableParentSql('pool_template', 'entry', 't.`pool_entry`')
            : _reachableParentSql(
                'game_event',
                'eventEntry',
                table == 'game_event_npc_vendor'
                    ? 't.`eventEntry`'
                    : 'ABS(t.`eventEntry`)',
              );
        await _references.check(
          sourceTable: table,
          sourceColumn: edge.sourceColumn,
          targetTable: edge.targetTable,
          targetColumn: edge.targetColumn,
          requiredKey: true,
          displayColumns: columns,
          canLocateSql: parentSql,
          reasonBuilder: (value, row) =>
              '$parent ${row[parentKey.toLowerCase()]} 引用的${edge.fieldLabel} GUID $value 不存在',
        );
      }
    }
    await check(
      'pool_quest',
      'pool_entry',
      'pool_template',
      'entry',
      (value) => '刷新池 pool_entry = $value 在 pool_template 中不存在',
    );
    await check(
      'pool_quest',
      'entry',
      'quest_template',
      'ID',
      (value) => '任务 entry = $value 在 quest_template 中不存在',
    );
    await check(
      'game_event_pool',
      'eventEntry',
      'game_event',
      'eventEntry',
      (value) => '世界事件 eventEntry = $value 在 game_event 中不存在',
    );
    await check(
      'game_event_pool',
      'pool_entry',
      'pool_template',
      'entry',
      (value) => '刷新池 pool_entry = $value 在 pool_template 中不存在',
    );
    await check(
      'game_event_prerequisite',
      'eventEntry',
      'game_event',
      'eventEntry',
      (value) => '世界事件 eventEntry = $value 在 game_event 中不存在',
    );
    await check(
      'game_event_prerequisite',
      'prerequisite_event',
      'game_event',
      'eventEntry',
      (value) => '前置事件 prerequisite_event = $value 在 game_event 中不存在',
    );
    await _cycles.checkRelation(
      table: 'pool_pool',
      sourceColumn: 'mother_pool',
      targetColumn: 'pool_id',
      reason: (node) => '刷新池嵌套形成循环（刷新池 $node）',
    );
    await _cycles.checkRelation(
      table: 'game_event_prerequisite',
      sourceColumn: 'eventEntry',
      targetColumn: 'prerequisite_event',
      reason: (node) => '事件前置关系形成循环（事件 $node）',
    );
    return false;
  }

  Future<bool> _ruleQuestRelationMissing() async {
    for (final edge in _questRelationEdges) {
      final noun = switch ((edge.sourceTable, edge.sourceColumn)) {
        ('game_event_creature_quest', 'id') => '生物',
        ('game_event_gameobject_quest', 'id') => '游戏对象',
        _ => edge.fieldLabel,
      };
      await _references.check(
        sourceTable: edge.sourceTable,
        sourceColumn: edge.sourceColumn,
        targetTable: edge.targetTable,
        targetColumn: edge.targetColumn,
        matchMode: edge.matchMode,
        conditions: edge.conditions,
        reasonBuilder: (value, _) => '$noun $value 在 ${edge.targetTable} 中不存在',
      );
    }
    return false;
  }

  Future<bool> _ruleReferenceLootBroken() async {
    for (final table in lootTables) {
      if (_reader.columnName(table, 'Reference') == null) continue;
      await _references.check(
        sourceTable: table,
        sourceColumn: 'Reference',
        targetTable: 'reference_loot_template',
        targetColumn: 'Entry',
        displayColumns: const ['Entry', 'Item', 'Reference'],
        reasonBuilder: (value, _) =>
            '引用的掉落分组 $value 在 reference_loot_template 中不存在',
      );
    }
    await _cycles.checkReferenceLoot();
    return false;
  }

  Future<bool> _ruleSpawnReferenceBroken() async {
    for (final table in const ['creature', 'gameobject']) {
      final label = _results.tableLabel(table);
      await _references.check(
        sourceTable: table,
        sourceColumn: 'id',
        targetTable: '${table}_template',
        targetColumn: 'entry',
        requiredKey: true,
        reasonBuilder: (value, _) => '$label引用的模板 $value 不存在',
      );
      await _references.check(
        sourceTable: '${table}_addon',
        sourceColumn: 'guid',
        targetTable: table,
        targetColumn: 'guid',
        requiredKey: true,
        canLocateSql: 'FALSE',
        reasonBuilder: (value, _) => '附加属性所属的$label GUID $value 不存在',
      );
    }

    if (_reader.columnName('creature_addon', 'guid') != null) {
      await _references.check(
        sourceTable: 'creature_addon',
        sourceColumn: 'path_id',
        targetTable: 'waypoint_data',
        targetColumn: 'id',
        extraWhereSql: _reachableParentSql('creature', 'guid', 't.`guid`'),
        reasonBuilder: (value, _) => '路径 $value 在 waypoint_data 中没有节点',
      );
    }

    await _references.check(
      sourceTable: 'creature_movement_override',
      sourceColumn: 'SpawnId',
      targetTable: 'creature',
      targetColumn: 'guid',
      requiredKey: true,
      canLocateSql: 'FALSE',
      reasonBuilder: (value, _) => '移动覆盖所属的生物实例 GUID $value 不存在',
    );

    const formation = 'creature_formations';
    const keys = ['leaderGUID', 'memberGUID'];
    if (keys.every((column) => _reader.columnName(formation, column) != null)) {
      for (final column in keys) {
        final leader = column == 'leaderGUID';
        await _references.check(
          sourceTable: formation,
          sourceColumn: column,
          targetTable: 'creature',
          targetColumn: 'guid',
          requiredKey: true,
          displayColumns: keys,
          // The leader's own membership is already checked as a member.
          extraWhereSql: leader ? 't.`leaderGUID` <> t.`memberGUID`' : null,
          canLocateSql: leader
              ? _reachableParentSql('creature', 'guid', 't.`memberGUID`')
              : 'FALSE',
          reasonBuilder: (value, _) =>
              '编队${leader ? '队长' : '成员'}对应的生物实例 GUID $value 不存在',
        );
      }
    }

    for (final edge in _graph.outgoingEdges('smart_scripts')) {
      if (edge.sourceColumn != 'entryorguid' ||
          edge.matchMode != ReferenceMatchMode.negated ||
          !const {'creature', 'gameobject'}.contains(edge.targetTable)) {
        continue;
      }
      await _references.check(
        sourceTable: edge.sourceTable,
        sourceColumn: edge.sourceColumn,
        targetTable: edge.targetTable,
        targetColumn: edge.targetColumn,
        matchMode: edge.matchMode,
        conditions: edge.conditions,
        // The reason identifies the source type; keep both id and link visible.
        displayColumns: const ['entryorguid', 'id', 'link'],
        reasonBuilder: (value, _) =>
            'SmartAI 脚本所属的${edge.targetTableLabel} GUID ${IntegrityScanReader.asInt(value)!.abs()} 不存在',
      );
    }
    return false;
  }

  Future<bool> _ruleVendorItemMissing() async {
    const tables = ['npc_vendor', 'game_event_npc_vendor'];
    for (final table in tables) {
      await _references.check(
        sourceTable: table,
        sourceColumn: 'item',
        targetTable: 'item_template',
        targetColumn: 'entry',
        displayColumns: const ['entry', 'item'],
        reasonBuilder: (value, _) => '出售物品 $value 在 item_template 中不存在',
      );
    }
    return false;
  }

  Future<bool> _ruleWorldDbcReferenceMissing() async {
    final edges = [
      for (final edge in _graph.allEdges)
        if (!edge.isSourceDbcTable && edge.isTargetDbcTable) edge,
    ];
    var executed = false;
    for (final edge in edges) {
      final target = edge.targetTable;
      if (!_reader.hasTable(target)) {
        _results.recordSkippedDbc(target);
        continue;
      }
      final source = edge.sourceTable;
      if (!_reader.hasTable(source)) continue;
      final targetFile = _results.dbcFileName(target);
      final overrideTable = _worldDbcOverrideTable(target);
      await _references.check(
        sourceTable: source,
        sourceColumn: edge.sourceColumn,
        targetTable: target,
        targetColumn: edge.targetColumn,
        additionalTargets: [
          if (overrideTable != null)
            (table: overrideTable, column: edge.targetColumn),
        ],
        matchMode: edge.matchMode,
        conditions: edge.conditions,
        reasonBuilder: (value, _) =>
            '${edge.fieldLabel} $value 在 $targetFile 中不存在',
      );
      executed = true;
    }
    return edges.isNotEmpty && !executed;
  }

  /// Returns the AzerothCore world-database override table name (`<name>_dbc`)
  /// corresponding to a `foxy.dbc_*` table, or `null` when unknown.
  String? _worldDbcOverrideTable(String normalizedTable) {
    final definition =
        DbcDefinitions.byTable[IntegrityScanReader.bareName(normalizedTable)];
    if (definition == null) return null;
    return '${definition.schema.name.toLowerCase()}_dbc';
  }

  static String _formatNumber(num value) {
    if (value == value.roundToDouble()) return value.round().toString();
    final text = value.toStringAsFixed(4);
    var end = text.length;
    while (end > 0 && text[end - 1] == '0') {
      end--;
    }
    if (end > 0 && text[end - 1] == '.') end--;
    return text.substring(0, end);
  }

  static num? _parseNum(Object? value) => switch (value) {
    final num number => number,
    final String text => num.tryParse(text.trim()),
    _ => null,
  };
}
