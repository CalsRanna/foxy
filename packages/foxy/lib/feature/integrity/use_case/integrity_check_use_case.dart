import 'dart:isolate';

import 'package:foxy/app/catalog/reference_graph.dart';
import 'package:foxy/app/catalog/table_display_names.dart';
import 'package:foxy/feature/integrity/model/integrity_models.dart';
import 'package:foxy/feature/integrity/repository/integrity_issue_repository.dart';
import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:graphs/graphs.dart';
import 'package:uuid/uuid.dart';

/// Executes a parameterized read-only SQL query and returns rows as maps.
typedef IntegrityQueryRunner = Future<List<Map<String, Object?>>> Function(
  String sql,
  List<Object?> params,
);

/// Runs the full integrity scan over world and imported DBC tables, streaming
/// all findings into [IntegrityIssueStore] for database-backed pagination.
///
/// Missing `foxy.dbc_*` tables are skipped cleanly and recorded in
/// [IntegrityReport.skippedDbcTables].
final class IntegrityCheckUseCase {
  /// Rows fetched per page while scanning rule matches into the issue store.
  static const scanBatchSize = 1000;

  /// Number of issues buffered before flushing a batch insert to the store.
  static const writeBatchSize = 500;

  /// Bound row decoding on the UI isolate before handing off the graph.
  static const cycleScanBatchSize = 1000;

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

  final ReferenceGraph graph;

  /// Returns the route key columns for a physical table.
  final List<String> Function(String table) routeKeyColumnsFor;

  /// Rules to run, in order.
  final List<IntegrityRuleId> rules;

  final IntegrityQueryRunner _query;
  final IntegrityIssueStore _issueStore;
  final String Function() _scanIdGenerator;

  IntegrityCheckUseCase({
    required this.graph,
    required this.routeKeyColumnsFor,
    IntegrityQueryRunner? query,
    IntegrityIssueStore? issueStore,
    String Function()? scanIdGenerator,
    List<IntegrityRuleId>? rules,
  }) : _query = query ?? _defaultQueryRunner,
       _issueStore = issueStore ?? IntegrityIssueRepository(),
       _scanIdGenerator = scanIdGenerator ?? _defaultScanId,
       rules = List.unmodifiable(rules ?? IntegrityRuleId.values);

  /// Runs all configured rules, persists every finding, and returns the report.
  Future<IntegrityReport> execute({
    IntegrityCancelToken? cancelToken,
    void Function(IntegrityProgress progress)? onProgress,
  }) async {
    if (cancelToken?.isCancelled ?? false) {
      return const IntegrityReport(
        scanId: '',
        ruleResults: [],
        skippedDbcTables: [],
        scannedTableCount: 0,
        scannedRuleCount: 0,
        cancelled: true,
      );
    }
    final scan = _IntegrityScan(
      useCase: this,
      scanId: _scanIdGenerator(),
      cancelToken: cancelToken,
      onProgress: onProgress,
    );
    return scan.run();
  }

  /// Loads the latest persisted scan report for the active world database, or
  /// `null` if no scan has completed yet.
  Future<IntegrityReport?> loadLatestReport() {
    return _issueStore.loadLatestReport();
  }

  /// Queries a single database-backed page of persisted findings for [scanId].
  Future<IntegrityIssuePage> queryPage({
    required String scanId,
    IntegritySeverity? severity,
    String query = '',
    required int page,
    required int pageSize,
  }) {
    return _issueStore.queryPage(
      scanId: scanId,
      severity: severity,
      query: query,
      page: page,
      pageSize: pageSize,
    );
  }

  static Future<List<Map<String, Object?>>> _defaultQueryRunner(
    String sql,
    List<Object?> params,
  ) async {
    final rows = await Database.instance.laconic.select(sql, params);
    return rows.map((row) => row.toMap()).toList();
  }

  static String _defaultScanId() => const Uuid().v4();
}

final class _IntegrityCancelled implements Exception {
  const _IntegrityCancelled();
}

final class _IntegrityScan {
  static const _foxySchema = Database.foxySchema;

  static final _safeIdentifier = RegExp(r'^[A-Za-z0-9_]+$');

  static const _questRelationSpecs = <_MissingRefSpec>[
    _MissingRefSpec(
      'creature_queststarter',
      'id',
      'creature_template',
      'entry',
      '生物',
    ),
    _MissingRefSpec(
      'creature_queststarter',
      'quest',
      'quest_template',
      'ID',
      '任务',
    ),
    _MissingRefSpec(
      'creature_questender',
      'id',
      'creature_template',
      'entry',
      '生物',
    ),
    _MissingRefSpec(
      'creature_questender',
      'quest',
      'quest_template',
      'ID',
      '任务',
    ),
    _MissingRefSpec(
      'gameobject_queststarter',
      'id',
      'gameobject_template',
      'entry',
      '游戏对象',
    ),
    _MissingRefSpec(
      'gameobject_queststarter',
      'quest',
      'quest_template',
      'ID',
      '任务',
    ),
    _MissingRefSpec(
      'gameobject_questender',
      'id',
      'gameobject_template',
      'entry',
      '游戏对象',
    ),
    _MissingRefSpec(
      'gameobject_questender',
      'quest',
      'quest_template',
      'ID',
      '任务',
    ),
    _MissingRefSpec(
      'game_event_creature_quest',
      'eventEntry',
      'game_event',
      'eventEntry',
      '世界事件',
    ),
    _MissingRefSpec(
      'game_event_creature_quest',
      'id',
      'creature_template',
      'entry',
      '生物',
    ),
    _MissingRefSpec(
      'game_event_creature_quest',
      'quest',
      'quest_template',
      'ID',
      '任务',
    ),
    _MissingRefSpec(
      'game_event_gameobject_quest',
      'eventEntry',
      'game_event',
      'eventEntry',
      '世界事件',
    ),
    _MissingRefSpec(
      'game_event_gameobject_quest',
      'id',
      'gameobject_template',
      'entry',
      '游戏对象',
    ),
    _MissingRefSpec(
      'game_event_gameobject_quest',
      'quest',
      'quest_template',
      'ID',
      '任务',
    ),
    _MissingRefSpec(
      'game_event_seasonal_questrelation',
      'eventEntry',
      'game_event',
      'eventEntry',
      '世界事件',
    ),
    _MissingRefSpec(
      'game_event_seasonal_questrelation',
      'questId',
      'quest_template',
      'ID',
      '任务',
    ),
  ];

  final IntegrityCheckUseCase useCase;
  final String scanId;
  final IntegrityCancelToken? cancelToken;
  final void Function(IntegrityProgress progress)? onProgress;

  final _pendingIssues = <IntegrityIssue>[];
  final _ruleResults = <IntegrityRuleResult>[];
  final _skippedDbc = <String, IntegritySkippedDbc>{};
  final _scannedTables = <String>{};

  /// Normalized table name -> quoted SQL reference.
  final _tables = <String, String>{};

  /// Normalized table name -> lower-case column name -> actual column name.
  final _columns = <String, Map<String, String>>{};

  /// Normalized table name -> lowercase column names of the keyset cursor.
  ///
  /// Only tables with a non-nullable unique index get an entry; other tables
  /// keep the OFFSET fallback.
  final _cursorKeys = <String, List<String>>{};

  /// Normalized table name -> lowercase column names that allow NULL.
  final _nullableColumns = <String, Set<String>>{};

  /// Normalized table name -> non-null indexed columns that can partition
  /// scans when no usable unique index exists.
  final _partitionColumns = <String, List<String>>{};

  var _completedRules = 0;
  var _totalRules = 0;
  var _currentRuleIndex = 0;
  var _currentRuleLabel = '';
  var _currentRuleSkipped = false;
  var _ruleTotal = 0;
  var _totalCount = 0;
  var _errorCount = 0;
  var _warningCount = 0;

  _IntegrityScan({
    required this.useCase,
    required this.scanId,
    required this.cancelToken,
    required this.onProgress,
  });

  bool get _cancelled => cancelToken?.isCancelled ?? false;

  Future<IntegrityReport> run() async {
    final rules = useCase.rules;
    _totalRules = rules.length;
    try {
      await _loadMetadata();
      for (var i = 0; i < rules.length; i++) {
        if (_cancelled) break;
        final rule = rules[i];
        _currentRuleIndex = i;
        _completedRules = i;
        _currentRuleLabel = rule.label;
        _currentRuleSkipped = false;
        _ruleTotal = 0;
        _emitProgress();
        final skipped = await _runRule(rule);
        await _flushIssues();
        _currentRuleSkipped = skipped;
        _completedRules = i + 1;
        _ruleResults.add(
          IntegrityRuleResult(rule: rule, totalCount: _ruleTotal),
        );
        _emitProgress();
      }
      await _flushIssues();
    } on _IntegrityCancelled {
      await _cleanupScan();
      return _buildReport(cancelled: true);
    } catch (_) {
      await _cleanupScan();
      rethrow;
    }
    if (_cancelled) {
      await _cleanupScan();
      return _buildReport(cancelled: true);
    }
    final report = _buildReport();
    try {
      await useCase._issueStore.storeReport(report);
      await useCase._issueStore.purgeOtherScans(keepScanId: scanId);
    } catch (_) {
      await _cleanupScan();
      rethrow;
    }
    return report;
  }

  /// Adds [count] exact findings to the current rule total.
  void _addCount(int count) {
    if (count <= 0) return;
    _ruleTotal += count;
    _totalCount += count;
    final rule = useCase.rules[_currentRuleIndex];
    if (rule.severity == IntegritySeverity.error) {
      _errorCount += count;
    } else {
      _warningCount += count;
    }
    _emitProgress();
  }

  Future<void> _addIssue({
    required IntegrityRuleId rule,
    required String table,
    required String reason,
    required Map<String, Object?> keyValues,
    required String recordKey,
  }) async {
    _pendingIssues.add(
      IntegrityIssue(
        rule: rule,
        table: table,
        tableLabel: _tableLabel(table),
        recordKey: recordKey,
        reason: reason,
        keyValues: Map<String, Object?>.unmodifiable(keyValues),
      ),
    );
    if (_pendingIssues.length >= IntegrityCheckUseCase.writeBatchSize) {
      await _flushIssues();
    }
  }

  /// ORDER BY selected aliases for DISTINCT/GROUP BY projections.
  String _aliasOrderBy(List<String> columns) =>
      'ORDER BY ${columns.map(_q).join(', ')}';

  IntegrityReport _buildReport({bool cancelled = false}) {
    final skipped = _skippedDbc.values.toList()
      ..sort((left, right) => left.fileName.compareTo(right.fileName));
    return IntegrityReport(
      scanId: cancelled ? '' : scanId,
      ruleResults: List<IntegrityRuleResult>.unmodifiable(_ruleResults),
      skippedDbcTables: List<IntegritySkippedDbc>.unmodifiable(skipped),
      scannedTableCount: _scannedTables.length,
      scannedRuleCount: _completedRules,
      cancelled: cancelled,
    );
  }

  Future<void> _checkEventPrerequisiteCycles() async {
    const table = 'game_event_prerequisite';
    final tableSql = _tables[table];
    if (tableSql == null) return;
    final eventCol = _col(table, 'eventEntry');
    final preCol = _col(table, 'prerequisite_event');
    if (eventCol == null || preCol == null) return;

    final cursorCols = _cursorKeyFor(table);
    final projectionCursor = cursorCols == null
        ? _nonNullableCursorColumns(table, [eventCol, preCol])
        : null;
    final selectParts = [
      't.${_q(eventCol)} AS ${_q(eventCol)}',
      't.${_q(preCol)} AS ${_q(preCol)}',
    ];
    if (cursorCols != null) {
      final selected = {eventCol.toLowerCase(), preCol.toLowerCase()};
      for (final column in cursorCols) {
        if (selected.add(column.toLowerCase())) {
          selectParts.add('t.${_q(column)}');
        }
      }
    }
    final selectSql = projectionCursor != null
        ? 'SELECT DISTINCT ${selectParts.join(', ')}'
        : 'SELECT ${selectParts.join(', ')}';
    final edges = <int, Set<int>>{};
    void handleRow(Map<String, Object?> row) {
      final event = _asInt(row[eventCol.toLowerCase()]);
      final prerequisite = _asInt(row[preCol.toLowerCase()]);
      if (event == null || prerequisite == null) return;
      if (event == 0 || prerequisite == 0) return;
      (edges[event] ??= <int>{}).add(prerequisite);
    }

    if (cursorCols != null) {
      await _forEachCursorPage(
        selectSql,
        'FROM $tableSql t',
        '',
        const [],
        null,
        cursorCols,
        _cursorOrderBy('t', cursorCols),
        (rows) async {
          for (final row in rows) {
            handleRow(_lowerRow(row));
          }
        },
      );
    } else if (projectionCursor != null) {
      await _forEachCursorPage(
        selectSql,
        'FROM $tableSql t',
        '',
        const [],
        null,
        projectionCursor,
        _aliasOrderBy(projectionCursor),
        (rows) async {
          for (final row in rows) {
            handleRow(_lowerRow(row));
          }
        },
      );
    } else {
      await _forEachCycleRow(
        '$selectSql FROM $tableSql t',
        'ORDER BY t.${_q(eventCol)}, t.${_q(preCol)}',
        handleRow,
      );
    }
    _recordScanned(table);
    final cycles = await _findCycleEdges(edges);
    _addCount(cycles.length);
    final keyCols = _routeKeyColumns(table);
    for (final (node, prerequisite) in cycles) {
      final sample = {
        eventCol.toLowerCase(): node,
        preCol.toLowerCase(): prerequisite,
      };
      final keyValues = <String, Object?>{
        eventCol: node,
        ..._keyValues(keyCols, sample),
      };
      await _addIssue(
        rule: IntegrityRuleId.poolEventBroken,
        table: table,
        reason: '事件前置关系形成循环（事件 $node）',
        keyValues: keyValues,
        recordKey: _formatRecordKey(
          keyCols.isEmpty ? [eventCol] : keyCols,
          sample,
        ),
      );
    }
  }

  Future<void> _checkPoolCycles() async {
    const table = 'pool_pool';
    final tableSql = _tables[table];
    if (tableSql == null) return;
    final motherCol = _col(table, 'mother_pool');
    final childCol = _col(table, 'pool_id');
    if (motherCol == null || childCol == null) return;

    final cursorCols = _cursorKeyFor(table);
    final projectionCursor = cursorCols == null
        ? _nonNullableCursorColumns(table, [motherCol, childCol])
        : null;
    final selectParts = [
      't.${_q(motherCol)} AS ${_q(motherCol)}',
      't.${_q(childCol)} AS ${_q(childCol)}',
    ];
    if (cursorCols != null) {
      final selected = {motherCol.toLowerCase(), childCol.toLowerCase()};
      for (final column in cursorCols) {
        if (selected.add(column.toLowerCase())) {
          selectParts.add('t.${_q(column)}');
        }
      }
    }
    final selectSql = projectionCursor != null
        ? 'SELECT DISTINCT ${selectParts.join(', ')}'
        : 'SELECT ${selectParts.join(', ')}';
    final edges = <int, Set<int>>{};
    void handleRow(Map<String, Object?> row) {
      final mother = _asInt(row[motherCol.toLowerCase()]);
      final child = _asInt(row[childCol.toLowerCase()]);
      if (mother == null || child == null) return;
      if (mother == 0 || child == 0) return;
      (edges[mother] ??= <int>{}).add(child);
    }

    if (cursorCols != null) {
      await _forEachCursorPage(
        selectSql,
        'FROM $tableSql t',
        '',
        const [],
        null,
        cursorCols,
        _cursorOrderBy('t', cursorCols),
        (rows) async {
          for (final row in rows) {
            handleRow(_lowerRow(row));
          }
        },
      );
    } else if (projectionCursor != null) {
      await _forEachCursorPage(
        selectSql,
        'FROM $tableSql t',
        '',
        const [],
        null,
        projectionCursor,
        _aliasOrderBy(projectionCursor),
        (rows) async {
          for (final row in rows) {
            handleRow(_lowerRow(row));
          }
        },
      );
    } else {
      await _forEachCycleRow(
        '$selectSql FROM $tableSql t',
        'ORDER BY t.${_q(motherCol)}, t.${_q(childCol)}',
        handleRow,
      );
    }
    _recordScanned(table);
    final cycles = await _findCycleEdges(edges);
    _addCount(cycles.length);
    final keyCols = _routeKeyColumns(table);
    for (final (node, child) in cycles) {
      final sample = {
        motherCol.toLowerCase(): node,
        childCol.toLowerCase(): child,
      };
      final keyValues = <String, Object?>{
        motherCol: node,
        ..._keyValues(keyCols, sample),
      };
      await _addIssue(
        rule: IntegrityRuleId.poolEventBroken,
        table: table,
        reason: '刷新池嵌套形成循环（刷新池 $node）',
        keyValues: keyValues,
        recordKey: _formatRecordKey(
          keyCols.isEmpty ? [motherCol] : keyCols,
          sample,
        ),
      );
    }
  }

  // ---------------------------------------------------------------------------
  // Shared reference checker
  // ---------------------------------------------------------------------------

  Future<void> _checkReference({
    required IntegrityRuleId rule,
    required String sourceTable,
    required String sourceColumn,
    required String targetTable,
    required String targetColumn,
    List<({String table, String column})> additionalTargets = const [],
    required String Function(Object? value, Map<String, Object?> row)
    reasonBuilder,
    ReferenceMatchMode matchMode = ReferenceMatchMode.exact,
    List<ColumnSemanticCondition> conditions = const [],
    String? extraWhereSql,
    List<Object?> extraParams = const [],
    List<String> displayColumns = const [],
    bool requiredKey = false,
    String? canLocateSql,
  }) async {
    final sourceSql = _tables[sourceTable];
    final targetSql = _tables[targetTable];
    if (sourceSql == null || targetSql == null) return;
    final srcCol = _col(sourceTable, sourceColumn);
    final tgtCol = _col(targetTable, targetColumn);
    if (srcCol == null || tgtCol == null) return;

    final conditionColumns = <String>[];
    for (final condition in conditions) {
      final actual = _col(sourceTable, condition.column);
      if (actual == null) return;
      conditionColumns.add(actual);
    }

    final keyCols = _routeKeyColumns(sourceTable);
    final displayCols = <String>[];
    for (final column in displayColumns) {
      final actual = _col(sourceTable, column);
      if (actual != null && !displayCols.contains(actual)) {
        displayCols.add(actual);
      }
    }

    final selectCols = <String>[];
    final seen = <String>{};
    void addSelect(String? column) {
      if (column == null) return;
      if (seen.add(column.toLowerCase())) selectCols.add(column);
    }

    for (final column in keyCols) {
      addSelect(column);
    }
    addSelect(srcCol);
    for (final column in conditionColumns) {
      addSelect(column);
    }
    for (final column in displayCols) {
      addSelect(column);
    }
    final cursorCols = _cursorKeyFor(sourceTable);
    for (final column in cursorCols ?? const <String>[]) {
      addSelect(column);
    }
    final partitionCol = cursorCols == null
        ? _partitionColumnFor(sourceTable, [...keyCols, srcCol, ...displayCols])
        : null;

    final whereParts = <String>[];
    final params = <Object?>[];
    String matchSqlFor(String alias, String column) => switch (matchMode) {
      ReferenceMatchMode.exact => '$alias.${_q(column)} = t.${_q(srcCol)}',
      ReferenceMatchMode.signed =>
        '$alias.${_q(column)} = ABS(t.${_q(srcCol)})',
      ReferenceMatchMode.negated => '$alias.${_q(column)} = -t.${_q(srcCol)}',
    };
    switch (matchMode) {
      case ReferenceMatchMode.exact:
        whereParts.add(
          't.${_q(srcCol)} ${requiredKey ? 'IS NOT NULL' : '> 0'}',
        );
      case ReferenceMatchMode.signed:
        whereParts.add('t.${_q(srcCol)} <> 0');
      case ReferenceMatchMode.negated:
        whereParts.add('t.${_q(srcCol)} < 0');
    }
    for (final condition in conditions) {
      final actual = _col(sourceTable, condition.column)!;
      final operatorSql = switch (condition.operator) {
        FilterOperator.equals => '=',
        FilterOperator.greaterThan => '>',
        FilterOperator.lessThan => '<',
      };
      whereParts.add('t.${_q(actual)} $operatorSql ?');
      params.add(condition.value);
    }
    if (extraWhereSql != null) {
      whereParts.add(extraWhereSql);
      params.addAll(extraParams);
    }

    final notExistsClauses = <String>[
      'NOT EXISTS (SELECT 1 FROM $targetSql d WHERE ${matchSqlFor('d', tgtCol)})',
    ];
    var extraIndex = 1;
    for (final extra in additionalTargets) {
      final extraSql = _tables[extra.table];
      final extraCol = _col(extra.table, extra.column);
      if (extraSql == null || extraCol == null) continue;
      final alias = 'd${extraIndex++}';
      notExistsClauses.add(
        'NOT EXISTS (SELECT 1 FROM $extraSql $alias '
        'WHERE ${matchSqlFor(alias, extraCol)})',
      );
    }

    final sourceFromSql = 'FROM $sourceSql t';
    final sourceWhereSql =
        '${whereParts.join(' AND ')} '
        'AND ${notExistsClauses.join(' AND ')}';
    // An orphaned sub-table row still needs a display key, but its parent
    // must not be offered as a repair destination.
    final selectList = [
      for (final column in selectCols) 't.${_q(column)}',
      if (canLocateSql != null) '$canLocateSql AS can_locate',
    ].join(', ');
    final recordKeyCols = displayCols.isNotEmpty ? displayCols : keyCols;
    Future<void> handleRows(List<Map<String, Object?>> rows) async {
      _addCount(rows.length);
      for (final row in rows) {
        final lowered = _lowerRow(row);
        final value = lowered[srcCol.toLowerCase()];
        await _addIssue(
          rule: rule,
          table: sourceTable,
          reason: reasonBuilder(value, lowered),
          keyValues: canLocateSql == null || _asInt(lowered['can_locate']) == 1
              ? _keyValues(keyCols, lowered)
              : const {},
          recordKey: _formatRecordKey(
            recordKeyCols.isEmpty ? [srcCol] : recordKeyCols,
            lowered,
          ),
        );
      }
    }

    final orderCols = {...keyCols, ...displayCols, if (keyCols.isEmpty) srcCol};
    final orderBy = orderCols.map((c) => 't.${_q(c)}').join(', ');
    if (cursorCols != null) {
      await _forEachCursorPage(
        'SELECT $selectList',
        sourceFromSql,
        sourceWhereSql,
        params,
        null,
        cursorCols,
        _cursorOrderBy('t', cursorCols),
        handleRows,
      );
    } else if (partitionCol != null) {
      await _forEachPartitionPage(
        selectSql: 'SELECT $selectList',
        fromSql: sourceFromSql,
        whereSql: sourceWhereSql,
        params: params,
        partitionColumn: partitionCol,
        orderBySql: 'ORDER BY $orderBy',
        onBatch: handleRows,
      );
    } else {
      await _forEachPage(
        'SELECT $selectList $sourceFromSql WHERE $sourceWhereSql',
        'ORDER BY $orderBy',
        params,
        handleRows,
      );
    }
    _recordScanned(sourceTable);
  }

  Future<void> _checkReferenceLootCycles() async {
    const table = 'reference_loot_template';
    final tableSql = _tables[table];
    if (tableSql == null) return;
    final entryCol = _col(table, 'Entry');
    final itemCol = _col(table, 'Item');
    final refCol = _col(table, 'Reference');
    final groupCol = _col(table, 'GroupId');
    if (entryCol == null || itemCol == null || refCol == null) return;

    final cursorCols = _cursorKeyFor(table);
    final projectionCursor = cursorCols == null
        ? _nonNullableCursorColumns(table, [entryCol, refCol])
        : null;
    final selectParts = [
      't.${_q(entryCol)} AS ${_q(entryCol)}',
      't.${_q(itemCol)} AS ${_q(itemCol)}',
      't.${_q(refCol)} AS ${_q(refCol)}',
    ];
    if (cursorCols != null) {
      final selected = {
        entryCol.toLowerCase(),
        itemCol.toLowerCase(),
        refCol.toLowerCase(),
      };
      for (final column in cursorCols) {
        if (selected.add(column.toLowerCase())) {
          selectParts.add('t.${_q(column)}');
        }
      }
    }
    final selectSql = 'SELECT ${selectParts.join(', ')}';
    final edges = <int, Set<int>>{};
    final samples = <(int, int), Map<String, Object?>>{};
    void handleRow(Map<String, Object?> row) {
      final entry = _asInt(row[entryCol.toLowerCase()]);
      final reference = _asInt(row[refCol.toLowerCase()]);
      if (entry == null || reference == null) return;
      if (entry <= 0 || reference <= 0) return;
      (edges[entry] ??= <int>{}).add(reference);
      samples.putIfAbsent((entry, reference), () => row);
    }

    if (cursorCols != null) {
      await _forEachCursorPage(
        selectSql,
        'FROM $tableSql t',
        't.${_q(refCol)} > 0',
        const [],
        null,
        cursorCols,
        _cursorOrderBy('t', cursorCols),
        (rows) async {
          for (final row in rows) {
            handleRow(_lowerRow(row));
          }
        },
      );
    } else if (projectionCursor != null) {
      final projectionSql =
          'SELECT t.${_q(entryCol)} AS ${_q(entryCol)}, '
          't.${_q(refCol)} AS ${_q(refCol)}, '
          'MIN(t.${_q(itemCol)}) AS ${_q(itemCol)}';
      await _forEachCursorPage(
        projectionSql,
        'FROM $tableSql t',
        't.${_q(refCol)} > 0',
        const [],
        'GROUP BY t.${_q(entryCol)}, t.${_q(refCol)}',
        projectionCursor,
        _aliasOrderBy(projectionCursor),
        (rows) async {
          for (final row in rows) {
            handleRow(_lowerRow(row));
          }
        },
      );
    } else {
      final orderColumns = [
        entryCol,
        itemCol,
        refCol,
        ?groupCol,
      ].map((c) => 't.${_q(c)}').join(', ');
      await _forEachCycleRow(
        '$selectSql FROM $tableSql t WHERE t.${_q(refCol)} > 0',
        'ORDER BY $orderColumns',
        handleRow,
      );
    }
    _recordScanned(table);
    final cycles = await _findCycleEdges(edges);
    _addCount(cycles.length);
    for (final (entry, reference) in cycles) {
      final sample = samples[(entry, reference)]!;
      final keyValues = <String, Object?>{
        entryCol: entry,
        itemCol: sample[itemCol.toLowerCase()],
      };
      await _addIssue(
        rule: IntegrityRuleId.referenceLootBroken,
        table: table,
        reason: '引用掉落 $entry 形成嵌套循环',
        keyValues: keyValues,
        recordKey: _formatRecordKey([entryCol, itemCol], sample),
      );
    }
  }

  Future<void> _cleanupScan() async {
    _pendingIssues.clear();
    try {
      await useCase._issueStore.deleteScan(scanId);
    } catch (_) {}
  }

  String? _col(String table, String column) =>
      _columns[table]?[column.toLowerCase()];

  /// Cursor columns for [table], or null when the OFFSET fallback is required.
  List<String>? _cursorKeyFor(String table) {
    final columns = _cursorKeys[table];
    return columns == null || columns.isEmpty ? null : columns;
  }

  /// ORDER BY clause matching [columns] so the cursor predicate can use the
  /// index range and pages stay strictly ascending.
  String _cursorOrderBy(String alias, List<String> columns) =>
      'ORDER BY ${columns.map((column) => '$alias.${_q(column)}').join(', ')}';

  String _dbcFileName(String normalizedTable) {
    final definition = DbcDefinitions.byTable[_bareName(normalizedTable)];
    return definition?.fileName ?? normalizedTable;
  }

  // ---------------------------------------------------------------------------
  // Accounting
  // ---------------------------------------------------------------------------

  void _emitProgress() {
    onProgress?.call(
      IntegrityProgress(
        completedRules: _completedRules,
        totalRules: _totalRules,
        currentRuleLabel: _currentRuleLabel,
        skipped: _currentRuleSkipped,
        tablesScanned: _scannedTables.length,
        issuesFound: _totalCount,
        errorCount: _errorCount,
        warningCount: _warningCount,
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Cycle detection
  // ---------------------------------------------------------------------------

  /// An edge lies on a cycle iff both ends are in the same strongly connected
  /// component. Keep the first such edge per node in the query's stable order.
  Future<List<(int, int)>> _findCycleEdges(Map<int, Set<int>> edges) async {
    if (edges.isEmpty) return const [];
    final cycles = await Isolate.run(() {
      final components = stronglyConnectedComponents<int>(
        edges.keys,
        (node) => edges[node] ?? const <int>{},
      );
      final componentOf = <int, int>{
        for (final (id, nodes) in components.indexed)
          for (final node in nodes) node: id,
      };
      final result = <(int, int)>[];
      for (final entry in edges.entries) {
        for (final target in entry.value) {
          if (componentOf[entry.key] != componentOf[target]) continue;
          result.add((entry.key, target));
          break;
        }
      }
      return result;
    });
    if (_cancelled) throw const _IntegrityCancelled();
    return cycles;
  }

  Future<void> _flushIssues() async {
    if (_pendingIssues.isEmpty) return;
    if (_cancelled) throw const _IntegrityCancelled();
    final batch = List<IntegrityIssue>.of(_pendingIssues);
    _pendingIssues.clear();
    await useCase._issueStore.insertBatch(scanId: scanId, issues: batch);
    if (_cancelled) throw const _IntegrityCancelled();
  }

  /// Streams pages using a keyset cursor on [cursorColumns].
  ///
  /// [selectSql] must include every cursor column. [whereSql] and [params]
  /// form the base filter; the cursor predicate is appended inside the same
  /// WHERE clause so grouped queries filter before GROUP BY. [orderBySql] must
  /// order by the cursor columns.
  Future<void> _forEachCursorPage(
    String selectSql,
    String fromSql,
    String whereSql,
    List<Object?> params,
    String? groupBySql,
    List<String> cursorColumns,
    String orderBySql,
    Future<void> Function(List<Map<String, Object?>> rows) onBatch,
  ) async {
    const batch = IntegrityCheckUseCase.scanBatchSize;
    List<Object?>? cursor;
    while (true) {
      final predicate = cursor == null
          ? null
          : _keysetPredicate('t', cursorColumns, cursor);
      final whereParts = <String>[
        if (whereSql.isNotEmpty) '($whereSql)',
        if (predicate != null) predicate.sql,
      ];
      final sql = StringBuffer('$selectSql $fromSql');
      if (whereParts.isNotEmpty) {
        sql.write(' WHERE ${whereParts.join(' AND ')}');
      }
      if (groupBySql != null) sql.write(' $groupBySql');
      sql.write(' $orderBySql LIMIT $batch');
      final rows = await _query(sql.toString(), [
        ...params,
        if (predicate != null) ...predicate.params,
      ]);
      if (rows.isEmpty) break;
      await onBatch(rows);
      if (rows.length < batch) break;
      final loweredLast = _lowerRow(rows.last);
      cursor = [
        for (final column in cursorColumns) loweredLast[column.toLowerCase()],
      ];
    }
  }

  /// Build the graph as pages arrive instead of retaining the full result set.
  Future<void> _forEachCycleRow(
    String selectSql,
    String orderBy,
    void Function(Map<String, Object?> row) onRow,
  ) async {
    const batch = IntegrityCheckUseCase.cycleScanBatchSize;
    var offset = 0;
    while (true) {
      final rows = await _query(
        '$selectSql $orderBy LIMIT $batch OFFSET $offset',
        const [],
      );
      for (final row in rows) {
        onRow(_lowerRow(row));
      }
      if (rows.length < batch) break;
      offset += batch;
    }
  }

  /// Streams every page produced by [selectSql] + [orderBy] to [onBatch] so
  /// large result sets never have to live in memory all at once.
  Future<void> _forEachPage(
    String selectSql,
    String orderBy,
    List<Object?> params,
    Future<void> Function(List<Map<String, Object?>> rows) onBatch,
  ) async {
    const batch = IntegrityCheckUseCase.scanBatchSize;
    var offset = 0;
    while (true) {
      final rows = await _query(
        '$selectSql $orderBy LIMIT $batch OFFSET $offset',
        params,
      );
      if (rows.isEmpty) break;
      await onBatch(rows);
      if (rows.length < batch) break;
      offset += batch;
    }
  }

  /// Streams a keyless source table in partition-key chunks.
  ///
  /// The distinct partition keys are paginated with a keyset cursor, then each
  /// chunk is scanned with the existing query. OFFSET is limited to one chunk
  /// instead of the whole table.
  Future<void> _forEachPartitionPage({
    required String selectSql,
    required String fromSql,
    required String whereSql,
    required List<Object?> params,
    required String partitionColumn,
    required String orderBySql,
    required Future<void> Function(List<Map<String, Object?>> rows) onBatch,
  }) async {
    await _forEachCursorPage(
      'SELECT DISTINCT t.${_q(partitionColumn)} AS ${_q(partitionColumn)}',
      fromSql,
      '',
      const [],
      null,
      [partitionColumn],
      _aliasOrderBy([partitionColumn]),
      (keyRows) async {
        final values = [
          for (final row in keyRows)
            _lowerRow(row)[partitionColumn.toLowerCase()],
        ];
        if (values.isEmpty) return;
        final placeholders = List.filled(values.length, '?').join(', ');
        final partitionWhere = [
          if (whereSql.isNotEmpty) '($whereSql)',
          't.${_q(partitionColumn)} IN ($placeholders)',
        ].join(' AND ');
        await _forEachPage(
          '$selectSql $fromSql WHERE $partitionWhere',
          orderBySql,
          [...params, ...values],
          onBatch,
        );
      },
    );
  }

  String _formatRecordKey(
    List<String> columns,
    Map<String, Object?> loweredRow,
  ) {
    if (columns.isEmpty) return '-';
    if (columns.length == 1) {
      final value = loweredRow[columns.single.toLowerCase()];
      return value == null ? '-' : '$value';
    }
    final parts = <String>[];
    final zeroParts = <String>[];
    for (final column in columns) {
      final value = loweredRow[column.toLowerCase()];
      if (value == null) continue;
      final parsed = _asInt(value);
      if (parsed == 0) {
        zeroParts.add('$column=$value');
      } else {
        parts.add('$column=$value');
      }
    }
    final shown = parts.isNotEmpty ? parts : zeroParts;
    if (shown.isEmpty) return '-';
    return shown.take(3).join(' · ');
  }

  bool _hasTable(String table) => _tables.containsKey(table);

  /// Builds the keyset predicate for [alias] and [columns].
  ///
  /// Single column: ``t.`a` > ?``. Composite: ``(t.`a`, t.`b`) > (?, ?)``.
  ({String sql, List<Object?> params}) _keysetPredicate(
    String alias,
    List<String> columns,
    List<Object?> values,
  ) {
    final qualified = [for (final column in columns) '$alias.${_q(column)}'];
    if (qualified.length == 1) {
      return (sql: '${qualified.single} > ?', params: [values.single]);
    }
    final placeholders = List.filled(qualified.length, '?').join(', ');
    return (sql: '(${qualified.join(', ')}) > ($placeholders)', params: values);
  }

  // ---------------------------------------------------------------------------
  // Issue helpers
  // ---------------------------------------------------------------------------

  Map<String, Object?> _keyValues(
    List<String> keyColumns,
    Map<String, Object?> loweredRow,
  ) {
    final result = <String, Object?>{};
    for (final column in keyColumns) {
      final value = loweredRow[column.toLowerCase()];
      if (value != null) result[column] = value;
    }
    return result;
  }

  Future<void> _loadMetadata() async {
    final required = _requiredTables();
    final bareNames = <String>{
      for (final table in required) _bareName(table),
    }.toList()..sort();
    if (bareNames.isEmpty) return;

    final placeholders = List.filled(bareNames.length, '?').join(', ');
    final tableRows = await _query(
      'SELECT TABLE_SCHEMA AS s, TABLE_NAME AS t '
      'FROM information_schema.tables '
      'WHERE (TABLE_SCHEMA = DATABASE() OR TABLE_SCHEMA = ?) '
      'AND TABLE_NAME IN ($placeholders)',
      [_foxySchema, ...bareNames],
    );
    for (final row in tableRows) {
      final lowered = _lowerRow(row);
      final schema = _stringValue(lowered['s'])?.toLowerCase();
      final name = _stringValue(lowered['t']);
      if (schema == null || name == null) continue;
      if (!_safeIdentifier.hasMatch(name)) continue;
      final normalized = ReferenceGraph.normalizeTableName(name);
      if (!required.contains(normalized)) continue;
      final isFoxyTable = normalized.startsWith('foxy.');
      if (isFoxyTable && schema != _foxySchema) continue;
      if (!isFoxyTable && schema == _foxySchema) continue;
      _tables[normalized] = isFoxyTable ? '`$_foxySchema`.`$name`' : '`$name`';
    }
    if (_tables.isEmpty) return;

    final existingBare = <String>{
      for (final table in _tables.keys) _bareName(table),
    }.toList()..sort();
    final existingPlaceholders = List.filled(
      existingBare.length,
      '?',
    ).join(', ');
    final columnRows = await _query(
      'SELECT TABLE_SCHEMA AS s, TABLE_NAME AS t, COLUMN_NAME AS c, '
      'IS_NULLABLE AS n '
      'FROM information_schema.columns '
      'WHERE (TABLE_SCHEMA = DATABASE() OR TABLE_SCHEMA = ?) '
      'AND TABLE_NAME IN ($existingPlaceholders)',
      [_foxySchema, ...existingBare],
    );
    for (final row in columnRows) {
      final lowered = _lowerRow(row);
      final schema = _stringValue(lowered['s'])?.toLowerCase();
      final table = _stringValue(lowered['t']);
      final column = _stringValue(lowered['c']);
      if (schema == null || table == null || column == null) continue;
      if (!_safeIdentifier.hasMatch(column)) continue;
      final normalized = ReferenceGraph.normalizeTableName(table);
      if (!_tables.containsKey(normalized)) continue;
      final isFoxyTable = normalized.startsWith('foxy.');
      if (isFoxyTable && schema != _foxySchema) continue;
      if (!isFoxyTable && schema == _foxySchema) continue;
      _columns.putIfAbsent(normalized, () => {})[column.toLowerCase()] = column;
      // Treat missing/unknown nullability metadata as nullable so the cursor
      // path only runs when the database explicitly guarantees NOT NULL.
      if (_stringValue(lowered['n'])?.toUpperCase() != 'NO') {
        _nullableColumns
            .putIfAbsent(normalized, () => {})
            .add(column.toLowerCase());
      }
    }

    final indexRows = await _query(
      'SELECT TABLE_SCHEMA AS s, TABLE_NAME AS t, INDEX_NAME AS i, '
      'COLUMN_NAME AS c, SEQ_IN_INDEX AS o, SUB_PART AS p, NON_UNIQUE AS u '
      'FROM information_schema.statistics '
      'WHERE (TABLE_SCHEMA = DATABASE() OR TABLE_SCHEMA = ?) '
      'AND TABLE_NAME IN ($existingPlaceholders) '
      'ORDER BY TABLE_SCHEMA, TABLE_NAME, INDEX_NAME, SEQ_IN_INDEX',
      [_foxySchema, ...existingBare],
    );
    final indexColumns = <String, Map<String, List<String>>>{};
    final uniqueIndexes = <String>{};
    final unusableIndexes = <String>{};
    for (final row in indexRows) {
      final lowered = _lowerRow(row);
      final schema = _stringValue(lowered['s'])?.toLowerCase();
      final table = _stringValue(lowered['t']);
      final index = _stringValue(lowered['i']);
      if (schema == null || table == null || index == null) continue;
      final normalized = ReferenceGraph.normalizeTableName(table);
      if (!_tables.containsKey(normalized)) continue;
      final isFoxyTable = normalized.startsWith('foxy.');
      if (isFoxyTable && schema != _foxySchema) continue;
      if (!isFoxyTable && schema == _foxySchema) continue;
      final indexKey = '$normalized\u0000$index';
      if (_asInt(lowered['u']) == 0) {
        uniqueIndexes.add(indexKey);
      }
      final column = _stringValue(lowered['c']);
      if (column == null ||
          lowered['p'] != null ||
          !_safeIdentifier.hasMatch(column)) {
        unusableIndexes.add(indexKey);
        continue;
      }
      indexColumns
          .putIfAbsent(normalized, () => {})
          .putIfAbsent(index, () => [])
          .add(column);
    }
    for (final entry in indexColumns.entries) {
      final table = entry.key;
      final indexes = entry.value;
      final candidates = [
        for (final index in indexes.keys)
          if (index.toUpperCase() == 'PRIMARY') index,
        for (final index in indexes.keys)
          if (index.toUpperCase() != 'PRIMARY') index,
      ];
      for (final index in candidates) {
        final indexKey = '$table\u0000$index';
        if (unusableIndexes.contains(indexKey)) continue;
        if (uniqueIndexes.contains(indexKey)) {
          final columns = <String>[];
          var usable = true;
          for (final column in indexes[index]!) {
            final actual = _columns[table]?[column.toLowerCase()];
            if (actual == null ||
                (_nullableColumns[table]?.contains(column.toLowerCase()) ??
                    false)) {
              usable = false;
              break;
            }
            columns.add(actual);
          }
          if (usable && columns.isNotEmpty && !_cursorKeys.containsKey(table)) {
            _cursorKeys[table] = columns;
          }
        }
        // Any full-column index can partition scans by its leading column,
        // even when the table has no usable unique index.
        final leading = indexes[index]!.first;
        final actualLeading = _columns[table]?[leading.toLowerCase()];
        if (actualLeading == null ||
            (_nullableColumns[table]?.contains(leading.toLowerCase()) ??
                false)) {
          continue;
        }
        final partitionColumns = _partitionColumns.putIfAbsent(table, () => []);
        if (!partitionColumns.contains(actualLeading)) {
          partitionColumns.add(actualLeading);
        }
      }
    }
  }

  /// Returns actual column names when every column in [columns] exists and is
  /// guaranteed NOT NULL; otherwise null so callers use the OFFSET fallback.
  List<String>? _nonNullableCursorColumns(String table, List<String> columns) {
    final actualColumns = <String>[];
    for (final column in columns) {
      final actual = _col(table, column);
      if (actual == null) return null;
      if (_nullableColumns[table]?.contains(actual.toLowerCase()) ?? false) {
        return null;
      }
      actualColumns.add(actual);
    }
    return actualColumns.isEmpty ? null : actualColumns;
  }

  /// Picks a non-null indexed partition column for [table], preferring the
  /// columns in [preferred] order.
  String? _partitionColumnFor(String table, List<String> preferred) {
    final candidates = _partitionColumns[table];
    if (candidates == null || candidates.isEmpty) return null;
    final candidateSet = candidates.toSet();
    for (final column in preferred) {
      final actual = _col(table, column);
      if (actual != null && candidateSet.contains(actual)) return actual;
    }
    return candidates.first;
  }

  String _q(String identifier) {
    if (!_safeIdentifier.hasMatch(identifier)) {
      throw ArgumentError('Unsafe SQL identifier: $identifier');
    }
    return '`$identifier`';
  }

  Future<List<Map<String, Object?>>> _query(
    String sql,
    List<Object?> params,
  ) async {
    if (_cancelled) throw const _IntegrityCancelled();
    final rows = await useCase._query(sql, params);
    if (_cancelled) throw const _IntegrityCancelled();
    return rows;
  }

  String _reachableParentSql(String table, String column, String valueSql) {
    final parent = _tables[table];
    final key = _col(table, column);
    if (parent == null || key == null) return 'FALSE';
    return 'EXISTS (SELECT 1 FROM $parent p WHERE p.${_q(key)} = $valueSql)';
  }

  void _recordScanned(String table) {
    if (_hasTable(table)) _scannedTables.add(table);
  }

  void _recordSkippedDbc(String normalizedTable) {
    if (_skippedDbc.containsKey(normalizedTable)) return;
    _skippedDbc[normalizedTable] = IntegritySkippedDbc(
      table: normalizedTable,
      label: _tableLabel(normalizedTable),
      fileName: _dbcFileName(normalizedTable),
    );
  }

  // ---------------------------------------------------------------------------
  // Metadata
  // ---------------------------------------------------------------------------

  Set<String> _requiredTables() {
    final result = <String>{
      ...IntegrityCheckUseCase.lootTables,
      'item_template',
      'npc_vendor',
      'game_event_npc_vendor',
      'creature_queststarter',
      'creature_questender',
      'gameobject_queststarter',
      'gameobject_questender',
      'game_event_creature_quest',
      'game_event_gameobject_quest',
      'game_event_seasonal_questrelation',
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
    for (final edge in useCase.graph.allEdges) {
      if (!edge.isSourceDbcTable && edge.isTargetDbcTable) {
        result.add(edge.sourceTable);
        result.add(edge.targetTable);
        final overrideTable = _worldDbcOverrideTable(edge.targetTable);
        if (overrideTable != null) result.add(overrideTable);
      }
    }
    return result;
  }

  List<String> _routeKeyColumns(String table) {
    final result = <String>[];
    for (final column in useCase.routeKeyColumnsFor(table)) {
      final actual = _col(table, column);
      if (actual == null) continue;
      if (result.any((c) => c.toLowerCase() == actual.toLowerCase())) continue;
      result.add(actual);
    }
    return result;
  }

  Future<bool> _ruleCreatureConfigBroken() async {
    await _checkReference(
      rule: IntegrityRuleId.creatureConfigBroken,
      sourceTable: 'creature_template',
      sourceColumn: 'lootid',
      targetTable: 'creature_loot_template',
      targetColumn: 'Entry',
      reasonBuilder: (value, _) =>
          '掉落编号 lootid = $value 在 creature_loot_template 中不存在',
    );
    await _checkReference(
      rule: IntegrityRuleId.creatureConfigBroken,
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
    if (!_hasTable(dbcTable)) {
      _recordSkippedDbc(dbcTable);
      return true;
    }
    final itemSql = _tables['item_template'];
    final dbcSql = _tables[dbcTable];
    final entryCol = _col('item_template', 'entry');
    final idCol = _col(dbcTable, 'ID');
    if (itemSql == null || dbcSql == null) return false;
    if (entryCol == null || idCol == null) return false;

    final whereSql =
        'NOT EXISTS (SELECT 1 FROM $dbcSql d '
        'WHERE d.${_q(idCol)} = t.${_q(entryCol)})';
    final cursorCols = _cursorKeyFor('item_template');
    final selectParts = ['t.${_q(entryCol)} AS ${_q(entryCol)}'];
    if (cursorCols != null) {
      final selected = {entryCol.toLowerCase()};
      for (final column in cursorCols) {
        if (selected.add(column.toLowerCase())) {
          selectParts.add('t.${_q(column)}');
        }
      }
    }
    final selectSql = 'SELECT ${selectParts.join(', ')}';
    final dbcFile = _dbcFileName(dbcTable);
    Future<void> handleRows(List<Map<String, Object?>> rows) async {
      _addCount(rows.length);
      for (final row in rows) {
        final lowered = _lowerRow(row);
        final entry = lowered[entryCol.toLowerCase()];
        await _addIssue(
          rule: IntegrityRuleId.itemNotSyncedDbc,
          table: 'item_template',
          reason: '世界库中存在，$dbcFile 中没有对应记录',
          keyValues: {entryCol: entry},
          recordKey: '$entry',
        );
      }
    }

    if (cursorCols != null) {
      await _forEachCursorPage(
        selectSql,
        'FROM $itemSql t',
        whereSql,
        const [],
        null,
        cursorCols,
        _cursorOrderBy('t', cursorCols),
        handleRows,
      );
    } else {
      await _forEachPage(
        '$selectSql FROM $itemSql t WHERE $whereSql',
        'ORDER BY t.${_q(entryCol)}',
        const [],
        handleRows,
      );
    }
    _recordScanned('item_template');
    return false;
  }

  Future<bool> _ruleLootGroupChanceExceeded() async {
    for (final table in IntegrityCheckUseCase.lootTables) {
      final tableSql = _tables[table];
      if (tableSql == null) continue;
      final entryCol = _col(table, 'Entry');
      final groupCol = _col(table, 'GroupId');
      final chanceCol = _col(table, 'Chance');
      final itemCol = _col(table, 'Item');
      if (entryCol == null || groupCol == null || chanceCol == null) continue;

      final keyCols = _routeKeyColumns(table);
      final effectiveKeyCols = keyCols.isEmpty ? [entryCol, ?itemCol] : keyCols;
      final entry = _q(entryCol);
      final groupId = _q(groupCol);
      final rowKeys = [
        for (final column in effectiveKeyCols)
          if (column != entryCol && column != groupCol) _q(column),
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
          'SUM(t.${_q(chanceCol)}) AS $totalAlias';
      final whereSql = 't.$groupId > 0';
      final groupBySql =
          'GROUP BY t.$entry, t.$groupId '
          'HAVING SUM(t.${_q(chanceCol)}) > '
          '${IntegrityCheckUseCase.lootGroupChanceLimit}';
      final orderBySql = 'ORDER BY t.$entry, t.$groupId';
      Future<void> handleRows(List<Map<String, Object?>> rows) async {
        _addCount(rows.length);
        for (final row in rows) {
          final lowered = _lowerRow(row);
          final total = _parseNum(lowered[totalAlias.toLowerCase()]);
          final formatted = total == null ? '?' : _formatNumber(total);
          final group = lowered[groupCol.toLowerCase()];
          await _addIssue(
            rule: IntegrityRuleId.lootGroupChanceExceeded,
            table: table,
            reason: '分组 $group 概率合计 $formatted%，超过 100%',
            keyValues: _keyValues(effectiveKeyCols, lowered),
            recordKey: _formatRecordKey([entryCol, groupCol], lowered),
          );
        }
      }

      final cursorCols = _nonNullableCursorColumns(table, [entryCol, groupCol]);
      if (cursorCols != null) {
        await _forEachCursorPage(
          selectSql,
          'FROM $tableSql t',
          whereSql,
          const [],
          groupBySql,
          cursorCols,
          orderBySql,
          handleRows,
        );
      } else {
        await _forEachPage(
          '$selectSql FROM $tableSql t WHERE $whereSql $groupBySql',
          orderBySql,
          const [],
          handleRows,
        );
      }
      _recordScanned(table);
    }
    return false;
  }

  Future<bool> _ruleLootItemMissing() async {
    for (final table in IntegrityCheckUseCase.lootTables) {
      final referenceCol = _col(table, 'Reference');
      if (referenceCol == null) continue;
      await _checkReference(
        rule: IntegrityRuleId.lootItemMissing,
        sourceTable: table,
        sourceColumn: 'Item',
        targetTable: 'item_template',
        targetColumn: 'entry',
        extraWhereSql: 't.${_q(referenceCol)} = 0',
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
      return _checkReference(
        rule: IntegrityRuleId.poolEventBroken,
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
        await _checkReference(
          rule: IntegrityRuleId.poolEventBroken,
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
      if (_col(table, parentKey) == null) continue;
      for (final edge in useCase.graph.outgoingEdges(table)) {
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
        await _checkReference(
          rule: IntegrityRuleId.poolEventBroken,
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
    await _checkPoolCycles();
    await _checkEventPrerequisiteCycles();
    return false;
  }

  Future<bool> _ruleQuestRelationMissing() async {
    for (final spec in _questRelationSpecs) {
      await _checkReference(
        rule: IntegrityRuleId.questRelationMissing,
        sourceTable: spec.table,
        sourceColumn: spec.column,
        targetTable: spec.targetTable,
        targetColumn: spec.targetColumn,
        reasonBuilder: (value, _) =>
            '${spec.noun} $value 在 ${spec.targetTable} 中不存在',
      );
    }
    return false;
  }

  Future<bool> _ruleReferenceLootBroken() async {
    for (final table in IntegrityCheckUseCase.lootTables) {
      if (_col(table, 'Reference') == null) continue;
      await _checkReference(
        rule: IntegrityRuleId.referenceLootBroken,
        sourceTable: table,
        sourceColumn: 'Reference',
        targetTable: 'reference_loot_template',
        targetColumn: 'Entry',
        displayColumns: const ['Entry', 'Item', 'Reference'],
        reasonBuilder: (value, _) =>
            '引用的掉落分组 $value 在 reference_loot_template 中不存在',
      );
    }
    await _checkReferenceLootCycles();
    return false;
  }

  Future<bool> _ruleSpawnReferenceBroken() async {
    const rule = IntegrityRuleId.spawnReferenceBroken;
    for (final table in const ['creature', 'gameobject']) {
      final label = _tableLabel(table);
      await _checkReference(
        rule: rule,
        sourceTable: table,
        sourceColumn: 'id',
        targetTable: '${table}_template',
        targetColumn: 'entry',
        requiredKey: true,
        reasonBuilder: (value, _) => '$label引用的模板 $value 不存在',
      );
      await _checkReference(
        rule: rule,
        sourceTable: '${table}_addon',
        sourceColumn: 'guid',
        targetTable: table,
        targetColumn: 'guid',
        requiredKey: true,
        canLocateSql: 'FALSE',
        reasonBuilder: (value, _) => '附加属性所属的$label GUID $value 不存在',
      );
    }

    if (_col('creature_addon', 'guid') != null) {
      await _checkReference(
        rule: rule,
        sourceTable: 'creature_addon',
        sourceColumn: 'path_id',
        targetTable: 'waypoint_data',
        targetColumn: 'id',
        extraWhereSql: _reachableParentSql('creature', 'guid', 't.`guid`'),
        reasonBuilder: (value, _) => '路径 $value 在 waypoint_data 中没有节点',
      );
    }

    await _checkReference(
      rule: rule,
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
    if (keys.every((column) => _col(formation, column) != null)) {
      for (final column in keys) {
        final leader = column == 'leaderGUID';
        await _checkReference(
          rule: rule,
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

    for (final edge in useCase.graph.outgoingEdges('smart_scripts')) {
      if (edge.sourceColumn != 'entryorguid' ||
          edge.matchMode != ReferenceMatchMode.negated ||
          !const {'creature', 'gameobject'}.contains(edge.targetTable)) {
        continue;
      }
      await _checkReference(
        rule: rule,
        sourceTable: edge.sourceTable,
        sourceColumn: edge.sourceColumn,
        targetTable: edge.targetTable,
        targetColumn: edge.targetColumn,
        matchMode: edge.matchMode,
        conditions: edge.conditions,
        // The reason identifies the source type; keep both id and link visible.
        displayColumns: const ['entryorguid', 'id', 'link'],
        reasonBuilder: (value, _) =>
            'SmartAI 脚本所属的${edge.targetTableLabel} GUID ${_asInt(value)!.abs()} 不存在',
      );
    }
    return false;
  }

  Future<bool> _ruleVendorItemMissing() async {
    const tables = ['npc_vendor', 'game_event_npc_vendor'];
    for (final table in tables) {
      await _checkReference(
        rule: IntegrityRuleId.vendorItemMissing,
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
      for (final edge in useCase.graph.allEdges)
        if (!edge.isSourceDbcTable && edge.isTargetDbcTable) edge,
    ];
    var executed = false;
    for (final edge in edges) {
      final target = edge.targetTable;
      if (!_hasTable(target)) {
        _recordSkippedDbc(target);
        continue;
      }
      final source = edge.sourceTable;
      if (!_hasTable(source)) continue;
      final targetFile = _dbcFileName(target);
      final overrideTable = _worldDbcOverrideTable(target);
      await _checkReference(
        rule: IntegrityRuleId.worldDbcReferenceMissing,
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

  // ---------------------------------------------------------------------------
  // Rules
  // ---------------------------------------------------------------------------

  Future<bool> _runRule(IntegrityRuleId rule) {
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

  String _tableLabel(String table) {
    final direct = TableDisplayNames.of(table);
    if (direct != null) return direct;
    final definition = DbcDefinitions.byTable[_bareName(table)];
    if (definition != null) return definition.fileName;
    return table;
  }

  /// Returns the AzerothCore world-database override table name (`<name>_dbc`)
  /// corresponding to a `foxy.dbc_*` table, or `null` when unknown.
  String? _worldDbcOverrideTable(String normalizedTable) {
    final definition = DbcDefinitions.byTable[_bareName(normalizedTable)];
    if (definition == null) return null;
    return '${definition.schema.name.toLowerCase()}_dbc';
  }

  static int? _asInt(Object? value) => switch (value) {
    final int number => number,
    final num number when number == number.toInt() => number.toInt(),
    final String text => int.tryParse(text.trim()),
    _ => null,
  };

  static String _bareName(String normalizedTable) {
    final dot = normalizedTable.lastIndexOf('.');
    return dot == -1 ? normalizedTable : normalizedTable.substring(dot + 1);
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

  // ---------------------------------------------------------------------------
  // Value helpers
  // ---------------------------------------------------------------------------

  static Map<String, Object?> _lowerRow(Map<String, Object?> row) {
    final lowered = <String, Object?>{};
    for (final entry in row.entries) {
      lowered[entry.key.toLowerCase()] = entry.value;
    }
    return lowered;
  }

  static num? _parseNum(Object? value) => switch (value) {
    final num number => number,
    final String text => num.tryParse(text.trim()),
    _ => null,
  };

  static String? _stringValue(Object? value) {
    if (value == null) return null;
    final text = value.toString().trim();
    return text.isEmpty ? null : text;
  }
}

final class _MissingRefSpec {
  final String table;
  final String column;
  final String targetTable;
  final String targetColumn;
  final String noun;

  const _MissingRefSpec(
    this.table,
    this.column,
    this.targetTable,
    this.targetColumn,
    this.noun,
  );
}
