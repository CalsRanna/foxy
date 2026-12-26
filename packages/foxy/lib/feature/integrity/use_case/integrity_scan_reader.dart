import 'package:foxy/app/catalog/reference_graph.dart';
import 'package:foxy_core/foxy_core.dart';

/// Executes a parameterized read-only SQL query and returns rows as maps.
typedef IntegrityQueryRunner = Future<List<Map<String, Object?>>> Function(
  String sql,
  List<Object?> params,
);

/// Schema discovery and bounded queries for a single integrity scan.
final class IntegrityScanReader {
  static const scanBatchSize = 1000;

  static const _foxySchema = Database.foxySchema;

  static final _safeIdentifier = RegExp(r'^[A-Za-z0-9_]+$');

  final IntegrityQueryRunner _runQuery;
  final List<String> Function(String table) _routeKeyColumnsFor;
  final void Function() _checkCancelled;

  /// Normalized table name -> quoted SQL reference.
  final _tables = <String, String>{};

  /// Normalized table name -> lower-case column name -> actual column name.
  final _columns = <String, Map<String, String>>{};

  /// Normalized table name -> actual column names of the keyset cursor.
  ///
  /// Only tables with a non-nullable unique index get an entry; other tables
  /// keep the OFFSET fallback.
  final _cursorKeys = <String, List<String>>{};

  /// Normalized table name -> lowercase column names that allow NULL.
  final _nullableColumns = <String, Set<String>>{};

  /// Normalized table name -> non-null indexed columns that can partition
  /// scans when no usable unique index exists.
  final _partitionColumns = <String, List<String>>{};

  IntegrityScanReader({
    required this._runQuery,
    required this._routeKeyColumnsFor,
    required this._checkCancelled,
  });

  /// ORDER BY selected aliases for DISTINCT/GROUP BY projections.
  String aliasOrderBy(List<String> columns) =>
      'ORDER BY ${columns.map(quote).join(', ')}';

  String? columnName(String table, String column) =>
      _columns[table]?[column.toLowerCase()];

  /// Cursor columns for [table], or null when the OFFSET fallback is required.
  List<String>? cursorKeyFor(String table) {
    return _cursorKeys[table];
  }

  /// ORDER BY clause matching [columns] so the cursor predicate can use the
  /// index range and pages stay strictly ascending.
  String cursorOrderBy(String alias, List<String> columns) =>
      'ORDER BY ${columns.map((column) => '$alias.${quote(column)}').join(', ')}';

  /// Reads one page at a time, returning rows with lower-case column names.
  /// A cursor must be unique and non-null in the projection. Its predicate
  /// belongs before GROUP BY, and ORDER BY must follow the cursor columns.
  Future<void> forEachPage({
    required String selectSql,
    required String fromSql,
    String whereSql = '',
    List<Object?> params = const [],
    String? groupBySql,
    List<String>? cursorColumns,
    required String orderBySql,
    required Future<void> Function(List<Map<String, Object?>> rows) onBatch,
  }) async {
    List<Object?>? cursor;
    var offset = 0;
    while (true) {
      final predicate = cursorColumns != null && cursor != null
          ? _keysetPredicate('t', cursorColumns, cursor)
          : null;
      final whereParts = [
        if (whereSql.isNotEmpty)
          cursorColumns == null ? whereSql : '($whereSql)',
        if (predicate != null) predicate.sql,
      ];
      final sql = StringBuffer('$selectSql $fromSql');
      if (whereParts.isNotEmpty) {
        sql.write(' WHERE ${whereParts.join(' AND ')}');
      }
      if (groupBySql != null) sql.write(' $groupBySql');
      sql.write(' $orderBySql LIMIT $scanBatchSize');
      if (cursorColumns == null) sql.write(' OFFSET $offset');
      final rows = await _query(sql.toString(), [
        ...params,
        if (predicate != null) ...predicate.params,
      ]);
      if (rows.isEmpty) break;
      await onBatch(rows);
      if (rows.length < scanBatchSize) break;
      if (cursorColumns == null) {
        offset += scanBatchSize;
      } else {
        cursor = [
          for (final column in cursorColumns) rows.last[column.toLowerCase()],
        ];
      }
    }
  }

  bool hasTable(String table) => _tables.containsKey(table);

  Future<void> loadMetadata(Set<String> required) async {
    await _loadTables(required);
    if (_tables.isEmpty) return;
    final names = _tables.keys.map(bareName).toSet().toList()..sort();
    final placeholders = List.filled(names.length, '?').join(', ');
    await _loadColumns(names, placeholders);
    await _loadIndexes(names, placeholders);
  }

  /// Returns actual column names when every column in [columns] exists and is
  /// guaranteed NOT NULL; otherwise null so callers use the OFFSET fallback.
  List<String>? nonNullableCursorColumns(String table, List<String> columns) {
    final actualColumns = <String>[];
    for (final column in columns) {
      final actual = columnName(table, column);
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
  String? partitionColumnFor(String table, List<String> preferred) {
    final candidates = _partitionColumns[table];
    if (candidates == null || candidates.isEmpty) return null;
    final candidateSet = candidates.toSet();
    for (final column in preferred) {
      final actual = columnName(table, column);
      if (actual != null && candidateSet.contains(actual)) return actual;
    }
    return candidates.first;
  }

  String quote(String identifier) {
    if (!_safeIdentifier.hasMatch(identifier)) {
      throw ArgumentError('Unsafe SQL identifier: $identifier');
    }
    return '`$identifier`';
  }

  List<String> routeKeyColumns(String table) {
    final result = <String>[];
    for (final column in _routeKeyColumnsFor(table)) {
      final actual = columnName(table, column);
      if (actual == null) continue;
      if (result.any((c) => c.toLowerCase() == actual.toLowerCase())) continue;
      result.add(actual);
    }
    return result;
  }

  /// Include cursor columns even when they are not needed by the rule.
  String selectColumns(List<String> columns, List<String>? cursorColumns) {
    final selected = columns.map((column) => column.toLowerCase()).toSet();
    final parts = [
      for (final column in columns) 't.${quote(column)} AS ${quote(column)}',
      for (final column in cursorColumns ?? const <String>[])
        if (selected.add(column.toLowerCase())) 't.${quote(column)}',
    ];
    return parts.join(', ');
  }

  String? tableSql(String table) => _tables[table];

  /// Builds the keyset predicate for [alias] and [columns].
  ///
  /// Single column: ``t.`a` > ?``. Composite: ``(t.`a`, t.`b`) > (?, ?)``.
  ({String sql, List<Object?> params}) _keysetPredicate(
    String alias,
    List<String> columns,
    List<Object?> values,
  ) {
    final qualified = [for (final column in columns) '$alias.${quote(column)}'];
    if (qualified.length == 1) {
      return (sql: '${qualified.single} > ?', params: [values.single]);
    }
    final placeholders = List.filled(qualified.length, '?').join(', ');
    return (sql: '(${qualified.join(', ')}) > ($placeholders)', params: values);
  }

  Future<void> _loadColumns(List<String> names, String placeholders) async {
    final columnRows = await _query(
      'SELECT TABLE_SCHEMA AS s, TABLE_NAME AS t, COLUMN_NAME AS c, '
      'IS_NULLABLE AS n '
      'FROM information_schema.columns '
      'WHERE (TABLE_SCHEMA = DATABASE() OR TABLE_SCHEMA = ?) '
      'AND TABLE_NAME IN ($placeholders)',
      [_foxySchema, ...names],
    );
    for (final row in columnRows) {
      final normalized = _metadataTable(row);
      final column = _stringValue(row['c']);
      if (normalized == null || !_tables.containsKey(normalized)) continue;
      if (column == null || !_safeIdentifier.hasMatch(column)) continue;
      _columns.putIfAbsent(normalized, () => {})[column.toLowerCase()] = column;
      // Treat missing/unknown nullability metadata as nullable so the cursor
      // path only runs when the database explicitly guarantees NOT NULL.
      if (_stringValue(row['n'])?.toUpperCase() != 'NO') {
        _nullableColumns
            .putIfAbsent(normalized, () => {})
            .add(column.toLowerCase());
      }
    }
  }

  Future<void> _loadIndexes(List<String> names, String placeholders) async {
    final indexRows = await _query(
      'SELECT TABLE_SCHEMA AS s, TABLE_NAME AS t, INDEX_NAME AS i, '
      'COLUMN_NAME AS c, SEQ_IN_INDEX AS o, SUB_PART AS p, NON_UNIQUE AS u '
      'FROM information_schema.statistics '
      'WHERE (TABLE_SCHEMA = DATABASE() OR TABLE_SCHEMA = ?) '
      'AND TABLE_NAME IN ($placeholders) '
      'ORDER BY TABLE_SCHEMA, TABLE_NAME, INDEX_NAME, SEQ_IN_INDEX',
      [_foxySchema, ...names],
    );
    final indexColumns = <String, Map<String, List<String>>>{};
    final uniqueIndexes = <(String, String)>{};
    final unusableIndexes = <(String, String)>{};
    for (final row in indexRows) {
      final normalized = _metadataTable(row);
      final index = _stringValue(row['i']);
      if (normalized == null || !_tables.containsKey(normalized)) continue;
      if (index == null) continue;
      final indexKey = (normalized, index);
      if (asInt(row['u']) == 0) {
        uniqueIndexes.add(indexKey);
      }
      final column = _stringValue(row['c']);
      if (column == null ||
          row['p'] != null ||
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
        final indexKey = (table, index);
        if (unusableIndexes.contains(indexKey)) continue;
        if (uniqueIndexes.contains(indexKey) &&
            !_cursorKeys.containsKey(table)) {
          final columns = nonNullableCursorColumns(table, indexes[index]!);
          if (columns != null) _cursorKeys[table] = columns;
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

  Future<void> _loadTables(Set<String> required) async {
    final bareNames = <String>{
      for (final table in required) bareName(table),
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
      final normalized = _metadataTable(row);
      if (normalized == null || !required.contains(normalized)) continue;
      final name = _stringValue(row['t'])!;
      if (!_safeIdentifier.hasMatch(name)) continue;
      final isFoxyTable = normalized.startsWith('foxy.');
      _tables[normalized] = isFoxyTable ? '`$_foxySchema`.`$name`' : '`$name`';
    }
  }

  // World and imported tables can have the same bare name. Only consume
  // columns and indexes from the schema selected for this table.
  String? _metadataTable(Map<String, Object?> row) {
    final schema = _stringValue(row['s'])?.toLowerCase();
    final name = _stringValue(row['t']);
    if (schema == null || name == null) return null;
    final normalized = ReferenceGraph.normalizeTableName(name);
    if (normalized.startsWith('foxy.') != (schema == _foxySchema)) return null;
    return normalized;
  }

  Future<List<Map<String, Object?>>> _query(
    String sql,
    List<Object?> params,
  ) async {
    _checkCancelled();
    final rows = await _runQuery(sql, params);
    _checkCancelled();
    return rows.map(_lowerRow).toList();
  }

  static int? asInt(Object? value) => switch (value) {
    final int number => number,
    final num number when number == number.toInt() => number.toInt(),
    final String text => int.tryParse(text.trim()),
    _ => null,
  };

  static String bareName(String normalizedTable) {
    final dot = normalizedTable.lastIndexOf('.');
    return dot == -1 ? normalizedTable : normalizedTable.substring(dot + 1);
  }

  static Map<String, Object?> _lowerRow(Map<String, Object?> row) {
    final lowered = <String, Object?>{};
    for (final entry in row.entries) {
      lowered[entry.key.toLowerCase()] = entry.value;
    }
    return lowered;
  }

  static String? _stringValue(Object? value) {
    if (value == null) return null;
    final text = value.toString().trim();
    return text.isEmpty ? null : text;
  }
}
