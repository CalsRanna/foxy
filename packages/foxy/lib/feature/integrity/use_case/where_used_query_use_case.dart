import 'dart:async';

import 'package:foxy/app/catalog/reference_graph.dart';
import 'package:foxy/feature/integrity/model/where_used_models.dart';
import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

/// Executes a parameterized read-only SQL query and returns rows as maps.
typedef WhereUsedQueryRunner = Future<List<Map<String, Object?>>> Function(
  String sql,
  List<Object?> params,
);

/// Runs read-only reverse-reference ("Where Used") queries across all source
/// tables in [ReferenceGraph] that point to a target entity.
final class WhereUsedQueryUseCase {
  /// Maximum number of preview rows fetched per source table.
  static const previewLimit = 50;

  /// Maximum number of source tables queried concurrently.
  static const defaultConcurrency = 5;

  static const _foxySchema = Database.foxySchema;

  static final _safeIdentifier = RegExp(r'^[A-Za-z0-9_]+$');

  /// Candidate text columns inspected in priority order to build row previews.
  static const _previewColumnPriority = <String>[
    'name_lang_zhcn',
    'title_lang_zhcn',
    'displayname_lang_zhcn',
    'areaname_lang_zhcn',
    'infoname_lang_zhcn',
    'sortname_lang_zhcn',
    'name_lang_enus',
    'title_lang_enus',
    'displayname_lang_enus',
    'areaname_lang_enus',
    'infoname_lang_enus',
    'sortname_lang_enus',
    'logtitle',
    'name',
    'title',
    'optiontext',
    'maletext',
    'greeting',
    'text',
    'text0_0',
    'description',
    'comment',
    'comments',
    'internalname',
    'texturefilename',
  ];

  final ReferenceGraph graph;
  final List<String> Function(String table) routeKeyColumnsFor;
  final WhereUsedQueryRunner _query;
  final int _maxConcurrency;

  WhereUsedQueryUseCase({
    required this.graph,
    required this.routeKeyColumnsFor,
    WhereUsedQueryRunner? query,
    int maxConcurrency = defaultConcurrency,
  }) : _query = query ?? _defaultQueryRunner,
       _maxConcurrency = maxConcurrency < 1 ? 1 : maxConcurrency;

  /// Queries all incoming references for [target].
  ///
  /// Invalid or unreferenced keys return immediately without hitting the
  /// database. Missing `foxy.dbc_*` tables are skipped cleanly and recorded in
  /// [WhereUsedReport.skippedDbcTables].
  Future<WhereUsedReport> execute(
    WhereUsedTarget target, {
    WhereUsedCancelToken? cancelToken,
    void Function(WhereUsedProgress progress)? onProgress,
  }) async {
    if ((cancelToken?.isCancelled ?? false) ||
        !graph.canQueryTarget(
          target.table,
          id: target.id,
          targetColumn: target.column,
        )) {
      return WhereUsedReport(
        target: target,
        groups: const [],
        skippedDbcTables: const [],
        scannedTableCount: 0,
        cancelled: cancelToken?.isCancelled ?? false,
      );
    }

    final sourceGroups = graph.incomingBySourceTable(
      target.table,
      targetColumn: target.column,
    );

    final columnsByTable = await _loadTableColumns(sourceGroups);
    if (cancelToken?.isCancelled ?? false) {
      return WhereUsedReport(
        target: target,
        groups: const [],
        skippedDbcTables: const [],
        scannedTableCount: 0,
        cancelled: true,
      );
    }

    final runnableGroups = <ReferenceSourceGroup>[];
    final skippedDbcTables = <WhereUsedSkippedDbcTable>[];

    for (final group in sourceGroups) {
      if (columnsByTable.containsKey(group.sourceTable)) {
        runnableGroups.add(group);
      } else if (group.isDbcTable) {
        skippedDbcTables.add(
          WhereUsedSkippedDbcTable(
            table: group.sourceTable,
            label: group.sourceTableMessage,
          ),
        );
      }
    }

    if (runnableGroups.isEmpty) {
      return WhereUsedReport(
        target: target,
        groups: const [],
        skippedDbcTables: List<WhereUsedSkippedDbcTable>.unmodifiable(
          skippedDbcTables,
        ),
        scannedTableCount: 0,
      );
    }

    final totalTables = runnableGroups.length;
    var completed = 0;
    var nextIndex = 0;
    final resultsByIndex = List<WhereUsedGroupResult?>.filled(
      totalTables,
      null,
    );

    Future<void> worker() async {
      while (true) {
        if (cancelToken?.isCancelled ?? false) return;
        final current = nextIndex++;
        if (current >= totalTables) return;

        final group = runnableGroups[current];
        onProgress?.call(
          WhereUsedProgress(
            completedTables: completed,
            totalTables: totalTables,
            currentTableLabel: group.sourceTableMessage,
          ),
        );

        final result = await _queryGroup(
          target: target,
          group: group,
          actualColumns: columnsByTable[group.sourceTable]!,
          cancelToken: cancelToken,
        );

        if (cancelToken?.isCancelled ?? false) return;
        resultsByIndex[current] = result;
        completed++;
        onProgress?.call(
          WhereUsedProgress(
            completedTables: completed,
            totalTables: totalTables,
            currentTableLabel: group.sourceTableMessage,
          ),
        );
      }
    }

    final workerCount = totalTables < _maxConcurrency
        ? totalTables
        : _maxConcurrency;
    await Future.wait([for (var i = 0; i < workerCount; i++) worker()]);

    if (cancelToken?.isCancelled ?? false) {
      return WhereUsedReport(
        target: target,
        groups: const [],
        skippedDbcTables: List<WhereUsedSkippedDbcTable>.unmodifiable(
          skippedDbcTables,
        ),
        scannedTableCount: completed,
        cancelled: true,
      );
    }

    final hits = [
      for (final result in resultsByIndex)
        if (result != null && (result.totalCount > 0 || result.hasError))
          result,
    ];

    return WhereUsedReport(
      target: target,
      groups: List<WhereUsedGroupResult>.unmodifiable(hits),
      skippedDbcTables: List<WhereUsedSkippedDbcTable>.unmodifiable(
        skippedDbcTables,
      ),
      scannedTableCount: totalTables,
    );
  }

  Future<Map<String, Map<String, String>>> _loadTableColumns(
    List<ReferenceSourceGroup> groups,
  ) async {
    final bareNames = <String>{
      for (final group in groups) _bareTableName(group.sourceTable),
    }.toList()..sort();
    if (bareNames.isEmpty) return const {};

    final placeholders = List.filled(bareNames.length, '?').join(', ');
    final rows = await _query(
      'SELECT TABLE_SCHEMA, TABLE_NAME, COLUMN_NAME '
      'FROM information_schema.columns '
      'WHERE (TABLE_SCHEMA = DATABASE() OR TABLE_SCHEMA = ?) '
      'AND TABLE_NAME IN ($placeholders)',
      [_foxySchema, ...bareNames],
    );

    final result = <String, Map<String, String>>{};
    for (final row in rows) {
      final schema = _stringValue(row, 'TABLE_SCHEMA')?.toLowerCase();
      final tableName = _stringValue(row, 'TABLE_NAME');
      final columnName = _stringValue(row, 'COLUMN_NAME');
      if (schema == null || tableName == null || columnName == null) continue;
      if (!_safeIdentifier.hasMatch(tableName) ||
          !_safeIdentifier.hasMatch(columnName)) {
        continue;
      }

      final normalizedTable = schema == _foxySchema
          ? 'foxy.${tableName.toLowerCase()}'
          : ReferenceGraph.normalizeTableName(tableName);
      result.putIfAbsent(normalizedTable, () => {})[columnName.toLowerCase()] =
          columnName;
    }
    return result;
  }

  Future<WhereUsedGroupResult?> _queryGroup({
    required WhereUsedTarget target,
    required ReferenceSourceGroup group,
    required Map<String, String> actualColumns,
    required WhereUsedCancelToken? cancelToken,
  }) async {
    final validEdges = [
      for (final edge in group.edges)
        if (_edgeColumnsExist(edge, actualColumns)) edge,
    ];
    if (validEdges.isEmpty) return null;

    final whereClause = buildWhereClause(
      edges: validEdges,
      targetId: target.id,
      actualColumns: actualColumns,
    );
    if (whereClause == null) return null;

    final quotedTable = quoteTable(group.sourceTable);
    try {
      final countRows = await _query(
        'SELECT COUNT(*) AS total FROM $quotedTable WHERE ${whereClause.sql}',
        whereClause.params,
      );
      if (cancelToken?.isCancelled ?? false) return null;

      final total = _extractCount(countRows);
      if (total <= 0) return null;

      final routeColumns = _resolveExistingColumns(
        routeKeyColumnsFor(group.sourceTable),
        actualColumns,
      );
      final previewColumns = _pickPreviewColumns(actualColumns);
      final selectColumns = _collectSelectColumns(
        routeColumns: routeColumns,
        edges: validEdges,
        previewColumns: previewColumns,
        actualColumns: actualColumns,
      );

      final selectList = selectColumns.map(_quoteColumn).join(', ');
      final orderBy = routeColumns.isEmpty
          ? ''
          : ' ORDER BY ${routeColumns.map(_quoteColumn).join(', ')}';
      final rows = await _query(
        'SELECT $selectList FROM $quotedTable '
        'WHERE ${whereClause.sql}$orderBy LIMIT $previewLimit',
        whereClause.params,
      );
      if (cancelToken?.isCancelled ?? false) return null;

      final records = <WhereUsedRecord>[];
      final groupColumns = <String>[];
      final seenGroupColumns = <String>{};
      final groupLabels = <String>[];
      final seenGroupLabels = <String>{};

      for (final row in rows) {
        final record = _buildRecord(
          sourceTable: group.sourceTable,
          row: row,
          targetId: target.id,
          edges: validEdges,
          routeColumns: routeColumns,
          previewColumns: previewColumns,
        );
        records.add(record);
        for (final column in record.matchedColumns) {
          if (seenGroupColumns.add(column.toLowerCase())) {
            groupColumns.add(column);
          }
        }
        for (final match in record.matchedFields) {
          final key = match.branch == null
              ? match.field.key
              : '${match.field.key}:${match.branch!.key}';
          if (seenGroupLabels.add(key)) {
            groupLabels.add(key);
          }
        }
      }

      return WhereUsedGroupResult(
        sourceTable: group.sourceTable,
        sourceTableLabel: group.sourceTableMessage,
        isDbcTable: group.isDbcTable,
        totalCount: total,
        records: List<WhereUsedRecord>.unmodifiable(records),
        matchedColumns: List<String>.unmodifiable(
          groupColumns.isNotEmpty ? groupColumns : group.sourceColumns,
        ),
        matchedLabels: List<String>.unmodifiable(groupLabels),
      );
    } catch (error) {
      if (cancelToken?.isCancelled ?? false) return null;
      return WhereUsedGroupResult(
        sourceTable: group.sourceTable,
        sourceTableLabel: group.sourceTableMessage,
        isDbcTable: group.isDbcTable,
        totalCount: 0,
        records: const [],
        matchedColumns: group.sourceColumns,
        matchedLabels: const [],
        failure: FoxyExceptions.describe(error),
      );
    }
  }

  /// Builds the parameterized `WHERE` clause combining all valid [edges] for a
  /// single source table using `OR`.
  static WhereUsedSqlClause? buildWhereClause({
    required List<ReferenceEdge> edges,
    required int targetId,
    required Map<String, String> actualColumns,
  }) {
    final clauses = <String>[];
    final params = <Object?>[];

    for (final edge in edges) {
      final edgeClause = _buildEdgeClause(
        edge: edge,
        targetId: targetId,
        actualColumns: actualColumns,
      );
      if (edgeClause == null) continue;
      clauses.add('(${edgeClause.sql})');
      params.addAll(edgeClause.params);
    }

    if (clauses.isEmpty) return null;
    return WhereUsedSqlClause(sql: clauses.join(' OR '), params: params);
  }

  /// Formats a safe SQL table reference with backtick-quoted segments.
  static String quoteTable(String normalizedTable) {
    final parts = normalizedTable.split('.');
    for (final part in parts) {
      if (!_safeIdentifier.hasMatch(part)) {
        throw ArgumentError('Unsafe SQL table identifier: $normalizedTable');
      }
    }
    return parts.map((part) => '`$part`').join('.');
  }

  static int? _asInt(Object? value) => switch (value) {
    final int number => number,
    final num number when number == number.toInt() => number.toInt(),
    final String text => int.tryParse(text.trim()),
    _ => null,
  };

  static String _bareTableName(String normalizedTable) {
    final dot = normalizedTable.lastIndexOf('.');
    return dot == -1 ? normalizedTable : normalizedTable.substring(dot + 1);
  }

  static FoxyMessage? _branchLabel(ReferenceEdge edge) {
    final branch = edge.branchLabel;
    if (branch == null ||
        branch == edge.fieldLabel ||
        branch == const FoxyMessage.literal('') ||
        _isSelfSignDispatch(edge)) {
      return null;
    }
    return branch;
  }

  static WhereUsedSqlClause? _buildEdgeClause({
    required ReferenceEdge edge,
    required int targetId,
    required Map<String, String> actualColumns,
  }) {
    final sourceCol = actualColumns[edge.sourceColumn.toLowerCase()];
    if (sourceCol == null) return null;

    final parts = <String>[];
    final params = <Object?>[];

    switch (edge.matchMode) {
      case ReferenceMatchMode.exact:
        parts.add('${_quoteColumn(sourceCol)} = ?');
        params.add(targetId);
      case ReferenceMatchMode.signed:
        parts.add('${_quoteColumn(sourceCol)} IN (?, ?)');
        params.addAll([targetId, -targetId]);
      case ReferenceMatchMode.negated:
        parts.add('${_quoteColumn(sourceCol)} = ?');
        params.add(-targetId);
    }

    for (final condition in edge.conditions) {
      final condCol = actualColumns[condition.column.toLowerCase()];
      if (condCol == null) return null;
      final operatorSql = switch (condition.operator) {
        FilterOperator.equals => '=',
        FilterOperator.notEquals => '<>',
        FilterOperator.greaterThan => '>',
        FilterOperator.lessThan => '<',
      };
      parts.add('${_quoteColumn(condCol)} $operatorSql ?');
      params.add(condition.value);
    }

    return WhereUsedSqlClause(sql: parts.join(' AND '), params: params);
  }

  static WhereUsedRecord _buildRecord({
    required String sourceTable,
    required Map<String, Object?> row,
    required int targetId,
    required List<ReferenceEdge> edges,
    required List<String> routeColumns,
    required List<String> previewColumns,
  }) {
    final lowered = <String, Object?>{
      for (final entry in row.entries) entry.key.toLowerCase(): entry.value,
    };

    final keyValues = <String, Object?>{
      for (final column in routeColumns) column: lowered[column.toLowerCase()],
    };

    final matchedColumns = <String>[];
    final seenColumns = <String>{};
    final matchedFields = <({FoxyMessage field, FoxyMessage? branch})>{};

    for (final edge in edges) {
      if (!_edgeMatchesRow(edge, targetId, lowered)) continue;
      if (seenColumns.add(edge.sourceColumn.toLowerCase())) {
        matchedColumns.add(edge.sourceColumn);
      }
      matchedFields.add((field: edge.fieldLabel, branch: _branchLabel(edge)));
    }

    final displayKey = _formatDisplayKey(routeColumns, keyValues, lowered);
    final previewText = _extractPreviewText(previewColumns, lowered);

    return WhereUsedRecord(
      sourceTable: sourceTable,
      keyValues: Map<String, Object?>.unmodifiable(keyValues),
      displayKey: displayKey,
      previewText: previewText,
      matchedColumns: List<String>.unmodifiable(matchedColumns),
      matchedFields: List.unmodifiable(matchedFields),
    );
  }

  static List<String> _collectSelectColumns({
    required List<String> routeColumns,
    required List<ReferenceEdge> edges,
    required List<String> previewColumns,
    required Map<String, String> actualColumns,
  }) {
    final columns = <String>[];
    final seen = <String>{};

    void addIfPresent(String columnName) {
      final actual = actualColumns[columnName.toLowerCase()];
      if (actual != null && seen.add(actual.toLowerCase())) {
        columns.add(actual);
      }
    }

    for (final column in routeColumns) {
      addIfPresent(column);
    }
    for (final edge in edges) {
      addIfPresent(edge.sourceColumn);
      for (final condition in edge.conditions) {
        addIfPresent(condition.column);
      }
    }
    for (final column in previewColumns) {
      addIfPresent(column);
    }

    return columns;
  }

  static Future<List<Map<String, Object?>>> _defaultQueryRunner(
    String sql,
    List<Object?> params,
  ) async {
    final rows = await Database.instance.laconic.select(sql, params);
    return rows.map((row) => row.toMap()).toList();
  }

  static bool _edgeColumnsExist(
    ReferenceEdge edge,
    Map<String, String> actualColumns,
  ) {
    if (!actualColumns.containsKey(edge.sourceColumn.toLowerCase())) {
      return false;
    }
    for (final condition in edge.conditions) {
      if (!actualColumns.containsKey(condition.column.toLowerCase())) {
        return false;
      }
    }
    return true;
  }

  static bool _edgeMatchesRow(
    ReferenceEdge edge,
    int targetId,
    Map<String, Object?> loweredRow,
  ) {
    final value = _asInt(loweredRow[edge.sourceColumn.toLowerCase()]);
    if (value == null) return false;
    final valueMatches = switch (edge.matchMode) {
      ReferenceMatchMode.exact => value == targetId,
      ReferenceMatchMode.signed => value == targetId || value == -targetId,
      ReferenceMatchMode.negated => value == -targetId,
    };
    if (!valueMatches) return false;

    for (final condition in edge.conditions) {
      final actual = _asInt(loweredRow[condition.column.toLowerCase()]);
      if (actual == null) return false;
      final holds = switch (condition.operator) {
        FilterOperator.equals => actual == condition.value,
        FilterOperator.notEquals => actual != condition.value,
        FilterOperator.greaterThan => actual > condition.value,
        FilterOperator.lessThan => actual < condition.value,
      };
      if (!holds) return false;
    }
    return true;
  }

  static int _extractCount(List<Map<String, Object?>> rows) {
    if (rows.isEmpty) return 0;
    final first = rows.first;
    final raw = first['total'] ?? first['TOTAL'] ?? first.values.firstOrNull;
    return _asInt(raw) ?? 0;
  }

  static String? _extractPreviewText(
    List<String> previewColumns,
    Map<String, Object?> loweredRow,
  ) {
    for (final column in previewColumns) {
      final raw = loweredRow[column.toLowerCase()];
      if (raw == null) continue;
      final text = raw.toString().trim();
      if (text.isNotEmpty) {
        return text.replaceAll(RegExp(r'\s+'), ' ');
      }
    }
    return null;
  }

  static String _formatDisplayKey(
    List<String> routeColumns,
    Map<String, Object?> keyValues,
    Map<String, Object?> loweredRow,
  ) {
    if (routeColumns.length == 1) {
      final value = keyValues[routeColumns.single];
      return value == null ? '-' : '#$value';
    }
    if (routeColumns.isNotEmpty) {
      final parts = [
        for (final column in routeColumns.take(4))
          if (keyValues[column] != null) '$column=${keyValues[column]}',
      ];
      if (parts.isNotEmpty) return parts.join(' · ');
    }
    final fallbackEntry = loweredRow.entries.firstOrNull;
    if (fallbackEntry != null && fallbackEntry.value != null) {
      return '${fallbackEntry.key}=${fallbackEntry.value}';
    }
    return '-';
  }

  static bool _isSelfSignDispatch(ReferenceEdge edge) {
    if (edge.conditions.isEmpty) return false;
    final source = edge.sourceColumn.toLowerCase();
    return edge.conditions.every(
      (condition) =>
          condition.column.toLowerCase() == source &&
          condition.value == 0 &&
          (condition.operator == FilterOperator.greaterThan ||
              condition.operator == FilterOperator.lessThan),
    );
  }

  static List<String> _pickPreviewColumns(Map<String, String> actualColumns) {
    final picked = <String>[];
    for (final candidate in _previewColumnPriority) {
      final actual = actualColumns[candidate];
      if (actual != null) {
        picked.add(actual);
        if (picked.length >= 2) break;
      }
    }
    return picked;
  }

  static String _quoteColumn(String column) {
    if (!_safeIdentifier.hasMatch(column)) {
      throw ArgumentError('Unsafe SQL column identifier: $column');
    }
    return '`$column`';
  }

  static List<String> _resolveExistingColumns(
    List<String> desired,
    Map<String, String> actualColumns,
  ) => [for (final column in desired) ?actualColumns[column.toLowerCase()]];

  static String? _stringValue(Map<String, Object?> row, String key) {
    final direct = row[key] ?? row[key.toLowerCase()];
    if (direct != null) return direct.toString();
    final lower = key.toLowerCase();
    for (final entry in row.entries) {
      if (entry.key.toLowerCase() == lower && entry.value != null) {
        return entry.value.toString();
      }
    }
    return null;
  }
}

/// Parameterized read-only SQL fragment and bound parameters.
final class WhereUsedSqlClause {
  final String sql;
  final List<Object?> params;

  const WhereUsedSqlClause({required this.sql, required this.params});
}
