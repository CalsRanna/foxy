import 'package:foxy/app/catalog/reference_graph.dart';
import 'package:foxy/feature/integrity/model/integrity_models.dart';
import 'package:foxy/feature/integrity/use_case/integrity_cycle_check.dart';
import 'package:foxy/feature/integrity/use_case/integrity_reference_check.dart';
import 'package:foxy/feature/integrity/use_case/integrity_scan_reader.dart';
import 'package:foxy/feature/integrity/use_case/integrity_scan_results.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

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

  static const _requirementKeys = [
    'dungeon_access_id',
    'requirement_type',
    'requirement_id',
  ];
  static const _formationKeys = ['leaderGUID', 'memberGUID'];
  static const _poolMembers = ['pool_creature', 'pool_gameobject'];
  static const _eventMembers = [
    'game_event_creature',
    'game_event_gameobject',
    'game_event_npc_vendor',
  ];

  final ReferenceGraph _graph;
  final IntegrityScanReader _reader;
  final IntegrityScanResults _results;

  late final _references = IntegrityReferenceCheck(_reader, _results);
  late final _cycles = IntegrityCycleCheck(_reader, _results);

  // Rules select source columns in report order. The graph owns the targets,
  // predicates and value matching for each column, including conditional edges.
  late final _lootItems = [
    for (final table in lootTables) ..._edges(table, 'Item'),
  ];
  late final _lootReferences = [
    for (final table in lootTables) ..._edges(table, 'Reference'),
  ];
  late final _vendorItems = [
    for (final table in const ['npc_vendor', 'game_event_npc_vendor'])
      ..._edges(table, 'item'),
  ];
  late final _creatureConfig = _orderedEdges(const {
    'creature_template': ['lootid', 'gossip_menu_id'],
  });
  late final _questRelationEdges = _orderedEdges(const {
    'creature_queststarter': ['id', 'quest'],
    'creature_questender': ['id', 'quest'],
    'gameobject_queststarter': ['id', 'quest'],
    'gameobject_questender': ['id', 'quest'],
    'game_event_creature_quest': ['eventEntry', 'id', 'quest'],
    'game_event_gameobject_quest': ['eventEntry', 'id', 'quest'],
    'game_event_seasonal_questrelation': ['eventEntry', 'questId'],
  });
  late final _poolEventEdges = _orderedEdges({
    'pool_pool': ['mother_pool', 'pool_id'],
    for (final table in _poolMembers) table: ['pool_entry', 'guid'],
    for (final table in _eventMembers) table: ['guid'],
    'pool_quest': ['pool_entry', 'entry'],
    'game_event_pool': ['eventEntry', 'pool_entry'],
    'game_event_prerequisite': ['eventEntry', 'prerequisite_event'],
  });
  late final _spawnOwners = [
    for (final table in const ['creature', 'gameobject']) ...[
      ..._edges(table, 'id'),
      ..._edges('${table}_addon', 'guid'),
    ],
  ];
  late final _addonPaths = _edges('creature_addon', 'path_id');
  late final _movementOverrides = _edges(
    'creature_movement_override',
    'SpawnId',
  );
  late final _formations = _orderedEdges(const {
    'creature_formations': _formationKeys,
  });
  late final _smartSpawns = [
    for (final edge in _edges('smart_scripts', 'entryorguid'))
      if (edge.matchMode == ReferenceMatchMode.negated &&
          const {'creature', 'gameobject'}.contains(edge.targetTable))
        edge,
  ];
  late final _entranceEdges = _orderedEdges(const {
    'areatrigger_teleport': ['ID'],
    'areatrigger_involvedrelation': ['id', 'quest'],
    'areatrigger_tavern': ['id'],
    'dungeon_access_template': ['map_id'],
    'dungeon_access_requirements': ['dungeon_access_id', 'requirement_id'],
  }).where((edge) => !edge.isTargetDbcTable);
  late final _worldDbcEdges = [
    for (final edge in _graph.allEdges)
      if (!edge.isSourceDbcTable && edge.isTargetDbcTable) edge,
  ];

  IntegrityScanRules(this._graph, this._reader, this._results);

  Set<String> requiredTables() => {
    // Aggregate, cycle and synchronization checks also run without edges.
    ...lootTables,
    'pool_pool',
    'game_event_prerequisite',
    'item_template',
    'foxy.dbc_item',
    for (final edge in [
      ..._lootItems,
      ..._lootReferences,
      ..._vendorItems,
      ..._creatureConfig,
      ..._questRelationEdges,
      ..._poolEventEdges,
      ..._spawnOwners,
      ..._addonPaths,
      ..._movementOverrides,
      ..._formations,
      ..._smartSpawns,
      ..._entranceEdges,
      ..._worldDbcEdges,
      // Event membership checks use the event only as a repair destination.
      for (final table in _eventMembers) ..._edges(table, 'eventEntry'),
    ]) ...[edge.sourceTable, edge.targetTable],
    for (final edge in _worldDbcEdges)
      ?_worldDbcOverrideTable(edge.targetTable),
  };

  /// Returns true when the rule was skipped because DBC data is missing.
  Future<bool> runRule(IntegrityRuleId rule) {
    return switch (rule) {
      IntegrityRuleId.lootItemMissing => _ruleLootItemMissing(),
      IntegrityRuleId.vendorItemMissing => _ruleVendorItemMissing(),
      IntegrityRuleId.questRelationMissing => _ruleQuestRelationMissing(),
      IntegrityRuleId.creatureConfigBroken => _ruleCreatureConfigBroken(),
      IntegrityRuleId.entranceReferenceBroken => _ruleEntranceReferenceBroken(),
      IntegrityRuleId.spawnReferenceBroken => _ruleSpawnReferenceBroken(),
      IntegrityRuleId.lootGroupChanceExceeded => _ruleLootGroupChanceExceeded(),
      IntegrityRuleId.poolEventBroken => _rulePoolEventBroken(),
      IntegrityRuleId.referenceLootBroken => _ruleReferenceLootBroken(),
      IntegrityRuleId.itemNotSyncedDbc => _ruleItemNotSyncedDbc(),
      IntegrityRuleId.worldDbcReferenceMissing =>
        _ruleWorldDbcReferenceMissing(),
    };
  }

  Iterable<ReferenceEdge> _edges(String table, String column) =>
      _graph.outgoingEdges(table).where((edge) => edge.sourceColumn == column);

  String? _entranceParentSql(ReferenceEdge edge) => switch (edge.sourceTable) {
    'areatrigger_teleport' => _reachableParentSql(edge.sourceTable, 'ID'),
    'areatrigger_involvedrelation' ||
    'areatrigger_tavern' => _reachableParentSql(edge.sourceTable, 'id'),
    'dungeon_access_requirements' => _reachableParentSql(
      edge.sourceTable,
      'dungeon_access_id',
    ),
    _ => null,
  };

  List<ReferenceEdge> _orderedEdges(Map<String, List<String>> columns) => [
    for (final entry in columns.entries)
      for (final column in entry.value) ..._edges(entry.key, column),
  ];

  String _reachableParentSql(String table, String column) =>
      _references.reachableParentSql(_edges(table, column).singleOrNull);

  Future<bool> _ruleCreatureConfigBroken() async {
    for (final edge in _creatureConfig) {
      final label = edge.sourceColumn == 'lootid'
          ? FoxyDefaults.metadataLootPickerLootId
          : edge.fieldLabel;
      await _references.check(
        edge,
        reasonBuilder: (value, _) => FoxyTexts.msg.integrity.integrityScanRules
            .ruleCreatureConfigBrokenReasonBuilder(
              label: FoxyTexts.metadataMessage(label),
              sourceColumn: edge.sourceColumn,
              value: '$value',
              targetTable: edge.targetTable,
            ),
      );
    }
    return false;
  }

  Future<bool> _ruleEntranceReferenceBroken() async {
    for (final edge in _entranceEdges) {
      await _references.check(
        edge,
        requiredKey: true,
        displayColumns: edge.sourceTable == 'dungeon_access_requirements'
            ? _requirementKeys
            : const [],
        canLocateSql: _entranceParentSql(edge),
        reasonBuilder: (value, _) => FoxyTexts.msg.integrity.integrityScanRules
            .ruleEntranceReferenceBrokenReasonBuilder(
              fieldLabel: FoxyTexts.metadataMessage(edge.fieldLabel),
              value: '$value',
              targetTable: edge.targetTable,
            ),
      );
    }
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
          reason: FoxyTexts.msg.integrity.integrityScanRules
              .ruleItemNotSyncedDbcReason(dbcFile),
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
            reason: FoxyTexts.msg.integrity.integrityScanRules
                .ruleLootGroupChanceExceededReason(
                  group: '$group',
                  formatted: formatted,
                ),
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
    for (final edge in _lootItems) {
      await _references.check(
        edge,
        displayColumns: const ['Entry', 'Item'],
        reasonBuilder: (value, _) => FoxyTexts.msg.integrity.integrityScanRules
            .ruleLootItemMissingReasonBuilder(
              value: '$value',
              targetTable: edge.targetTable,
            ),
      );
    }
    return false;
  }

  Future<bool> _rulePoolEventBroken() async {
    for (final edge in _poolEventEdges) {
      final table = edge.sourceTable;
      final poolMember = _poolMembers.contains(table);
      final parentKey = poolMember ? 'pool_entry' : 'eventEntry';
      final columns = [
        parentKey,
        'guid',
        if (table == 'game_event_npc_vendor') 'item',
      ];
      if (edge.sourceColumn == 'guid') {
        if (_reader.columnName(table, parentKey) == null) continue;
        final parent = poolMember
            ? FoxyDefaults.metadataMenuPoolTemplateTitle
            : FoxyDefaults.metadataIntegrityScanRulesEvents;
        await _references.check(
          edge,
          requiredKey: true,
          displayColumns: columns,
          canLocateSql: _reachableParentSql(table, parentKey),
          reasonBuilder: (value, row) => FoxyTexts
              .msg
              .integrity
              .integrityScanRules
              .rulePoolEventBrokenReasonBuilder(
                parent: FoxyTexts.metadataMessage(parent),
                toLowerCase: '${row[parentKey.toLowerCase()]}',
                fieldLabel: FoxyTexts.metadataMessage(edge.fieldLabel),
                value: '$value',
              ),
        );
      } else {
        await _references.check(
          edge,
          displayColumns: poolMember ? columns : const [],
          canLocateSql: poolMember ? 'FALSE' : null,
          reasonBuilder: (value, _) => FoxyTexts
              .msg
              .integrity
              .integrityScanRules
              .rulePoolEventBrokenReasonBuilder2(
                fieldLabel: FoxyTexts.metadataMessage(edge.fieldLabel),
                sourceColumn: edge.sourceColumn,
                value: '$value',
                targetTable: edge.targetTable,
              ),
        );
      }
    }
    await _cycles.checkRelation(
      table: 'pool_pool',
      sourceColumn: 'mother_pool',
      targetColumn: 'pool_id',
      reason: (node) => FoxyTexts.msg.integrity.integrityScanRules
          .rulePoolEventBrokenReason('$node'),
    );
    await _cycles.checkRelation(
      table: 'game_event_prerequisite',
      sourceColumn: 'eventEntry',
      targetColumn: 'prerequisite_event',
      reason: (node) => FoxyTexts.msg.integrity.integrityScanRules
          .rulePoolEventBrokenReason2('$node'),
    );
    return false;
  }

  Future<bool> _ruleQuestRelationMissing() async {
    for (final edge in _questRelationEdges) {
      final noun = switch ((edge.sourceTable, edge.sourceColumn)) {
        ('game_event_creature_quest', 'id') =>
          FoxyDefaults.metadataCreatureDefaultTrainerCreatureId,
        ('game_event_gameobject_quest', 'id') =>
          FoxyDefaults.metadataGameObjectQuestEnderId,
        _ => edge.fieldLabel,
      };
      await _references.check(
        edge,
        reasonBuilder: (value, _) => FoxyTexts.msg.integrity.integrityScanRules
            .ruleQuestRelationMissingReasonBuilder(
              noun: FoxyTexts.metadataMessage(noun),
              value: '$value',
              targetTable: edge.targetTable,
            ),
      );
    }
    return false;
  }

  Future<bool> _ruleReferenceLootBroken() async {
    for (final edge in _lootReferences) {
      await _references.check(
        edge,
        displayColumns: const ['Entry', 'Item', 'Reference'],
        reasonBuilder: (value, _) => FoxyTexts.msg.integrity.integrityScanRules
            .ruleReferenceLootBrokenReasonBuilder(
              value: '$value',
              targetTable: edge.targetTable,
            ),
      );
    }
    await _cycles.checkReferenceLoot();
    return false;
  }

  Future<bool> _ruleSpawnReferenceBroken() async {
    for (final edge in _spawnOwners) {
      final addon = edge.sourceColumn == 'guid';
      await _references.check(
        edge,
        requiredKey: true,
        canLocateSql: addon ? 'FALSE' : null,
        reasonBuilder: (value, _) => addon
            ? FoxyTexts.msg.integrity.integrityScanRules
                  .ruleSpawnReferenceBrokenReasonBuilder(
                    targetTableLabel: FoxyTexts.metadataMessage(
                      edge.targetTableLabel,
                    ),
                    value: '$value',
                  )
            : FoxyTexts.msg.integrity.integrityScanRules
                  .quotedTemplatesDoesNotExist(
                    sourceTableLabel: FoxyTexts.metadataMessage(
                      edge.sourceTableLabel,
                    ),
                    value: '$value',
                  ),
      );
    }

    for (final edge in _addonPaths) {
      if (_reader.columnName(edge.sourceTable, 'guid') == null) continue;
      await _references.check(
        edge,
        extraWhereSql: _reachableParentSql(edge.sourceTable, 'guid'),
        reasonBuilder: (value, _) => FoxyTexts.msg.integrity.integrityScanRules
            .ruleSpawnReferenceBrokenReasonBuilder2(
              value: '$value',
              targetTable: edge.targetTable,
            ),
      );
    }

    for (final edge in _movementOverrides) {
      await _references.check(
        edge,
        requiredKey: true,
        canLocateSql: 'FALSE',
        reasonBuilder: (value, _) => FoxyTexts.msg.integrity.integrityScanRules
            .ruleSpawnReferenceBrokenReasonBuilder3('$value'),
      );
    }

    for (final edge in _formations) {
      final table = edge.sourceTable;
      if (_formationKeys.any(
        (column) => _reader.columnName(table, column) == null,
      )) {
        continue;
      }
      final leader = edge.sourceColumn == 'leaderGUID';
      await _references.check(
        edge,
        requiredKey: true,
        displayColumns: _formationKeys,
        // The leader's own membership is already checked as a member.
        extraWhereSql: leader ? 't.`leaderGUID` <> t.`memberGUID`' : null,
        canLocateSql: leader
            ? _reachableParentSql(table, 'memberGUID')
            : 'FALSE',
        reasonBuilder: (value, _) => FoxyTexts.msg.integrity.integrityScanRules
            .ruleSpawnReferenceBrokenReasonBuilder4(
              leader: leader
                  ? FoxyTexts.msg.integrity.scan.leader
                  : FoxyTexts.msg.integrity.scan.member,
              value: '$value',
            ),
      );
    }

    for (final edge in _smartSpawns) {
      await _references.check(
        edge,
        // The reason identifies the source type; keep both id and link visible.
        displayColumns: const ['entryorguid', 'id', 'link'],
        reasonBuilder: (value, _) => FoxyTexts.msg.integrity.integrityScanRules
            .ruleSpawnReferenceBrokenReasonBuilder5(
              targetTableLabel: FoxyTexts.metadataMessage(
                edge.targetTableLabel,
              ),
              abs: '${IntegrityScanReader.asInt(value)!.abs()}',
            ),
      );
    }
    return false;
  }

  Future<bool> _ruleVendorItemMissing() async {
    for (final edge in _vendorItems) {
      await _references.check(
        edge,
        displayColumns: const ['entry', 'item'],
        reasonBuilder: (value, _) => edge.targetTable == 'npc_vendor'
            ? FoxyTexts.msg.integrity.integrityScanRules
                  .ruleVendorItemMissingReasonBuilder(
                    '${IntegrityScanReader.asInt(value)!.abs()}',
                  )
            : FoxyTexts.msg.integrity.integrityScanRules
                  .ruleVendorItemMissingReasonBuilder2(
                    value: '$value',
                    targetTable: edge.targetTable,
                  ),
      );
    }
    return false;
  }

  Future<bool> _ruleWorldDbcReferenceMissing() async {
    var executed = false;
    for (final edge in _worldDbcEdges) {
      final target = edge.targetTable;
      if (!_reader.hasTable(target)) {
        _results.recordSkippedDbc(target);
        continue;
      }
      if (!_reader.hasTable(edge.sourceTable)) continue;
      final targetFile = _results.dbcFileName(target);
      await _references.check(
        edge,
        overrideTable: _worldDbcOverrideTable(target),
        canLocateSql: _entranceParentSql(edge),
        displayColumns: edge.sourceTable == 'dungeon_access_requirements'
            ? _requirementKeys
            : const [],
        reasonBuilder: (value, _) => FoxyTexts.msg.integrity.integrityScanRules
            .ruleWorldDbcReferenceMissingReasonBuilder(
              fieldLabel: FoxyTexts.metadataMessage(edge.fieldLabel),
              value: '$value',
              targetFile: targetFile,
            ),
      );
      executed = true;
    }
    return _worldDbcEdges.isNotEmpty && !executed;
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
