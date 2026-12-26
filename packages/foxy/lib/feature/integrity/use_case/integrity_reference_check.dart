import 'package:foxy/app/catalog/reference_graph.dart';
import 'package:foxy/feature/integrity/use_case/integrity_scan_reader.dart';
import 'package:foxy/feature/integrity/use_case/integrity_scan_results.dart';
import 'package:foxy_agent/foxy_agent.dart';

/// Checks a source column against its targets and builds repair keys.
final class IntegrityReferenceCheck {
  final IntegrityScanReader _reader;
  final IntegrityScanResults _results;

  IntegrityReferenceCheck(this._reader, this._results);

  Future<void> check({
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
    List<String> displayColumns = const [],
    bool requiredKey = false,
    String? canLocateSql,
  }) async {
    final sourceSql = _reader.tableSql(sourceTable);
    final targetSql = _reader.tableSql(targetTable);
    if (sourceSql == null || targetSql == null) return;
    final srcCol = _reader.columnName(sourceTable, sourceColumn);
    final tgtCol = _reader.columnName(targetTable, targetColumn);
    if (srcCol == null || tgtCol == null) return;

    final source = 't.${_reader.quote(srcCol)}';
    final (filter, matchValue) = switch (matchMode) {
      ReferenceMatchMode.exact => (
        requiredKey ? '$source IS NOT NULL' : '$source > 0',
        source,
      ),
      ReferenceMatchMode.signed => ('$source <> 0', 'ABS($source)'),
      ReferenceMatchMode.negated => ('$source < 0', '-$source'),
    };
    final whereParts = [filter];
    final params = <Object?>[];
    final conditionColumns = <String>[];
    for (final condition in conditions) {
      final actual = _reader.columnName(sourceTable, condition.column);
      if (actual == null) return;
      conditionColumns.add(actual);
      final operatorSql = switch (condition.operator) {
        FilterOperator.equals => '=',
        FilterOperator.greaterThan => '>',
        FilterOperator.lessThan => '<',
      };
      whereParts.add('t.${_reader.quote(actual)} $operatorSql ?');
      params.add(condition.value);
    }
    if (extraWhereSql != null) whereParts.add(extraWhereSql);

    String missingTarget(String table, String alias, String column) =>
        'NOT EXISTS (SELECT 1 FROM $table $alias '
        'WHERE $alias.${_reader.quote(column)} = $matchValue)';
    whereParts.add(missingTarget(targetSql, 'd', tgtCol));
    var extraIndex = 1;
    for (final extra in additionalTargets) {
      final extraSql = _reader.tableSql(extra.table);
      final extraCol = _reader.columnName(extra.table, extra.column);
      if (extraSql == null || extraCol == null) continue;
      whereParts.add(missingTarget(extraSql, 'd${extraIndex++}', extraCol));
    }
    final sourceFromSql = 'FROM $sourceSql t';
    final sourceWhereSql = whereParts.join(' AND ');

    final keyCols = _reader.routeKeyColumns(sourceTable);
    final displayCols = <String>[];
    for (final column in displayColumns) {
      final actual = _reader.columnName(sourceTable, column);
      if (actual != null && !displayCols.contains(actual)) {
        displayCols.add(actual);
      }
    }

    // Metadata resolves all spellings to the same physical column name.
    final cursorCols = _reader.cursorKeyFor(sourceTable);
    final selectCols = <String>{
      ...keyCols,
      srcCol,
      ...conditionColumns,
      ...displayCols,
      ...?cursorCols,
    };
    final partitionCol = cursorCols == null
        ? _reader.partitionColumnFor(sourceTable, [
            ...keyCols,
            srcCol,
            ...displayCols,
          ])
        : null;

    // An orphaned sub-table row still needs a display key, but its parent
    // must not be offered as a repair destination.
    final selectList = [
      for (final column in selectCols) 't.${_reader.quote(column)}',
      if (canLocateSql != null) '$canLocateSql AS can_locate',
    ].join(', ');
    final recordKeyCols = displayCols.isNotEmpty ? displayCols : keyCols;
    Future<void> handleRows(List<Map<String, Object?>> rows) async {
      _results.addCount(rows.length);
      for (final row in rows) {
        final value = row[srcCol.toLowerCase()];
        final canLocate =
            canLocateSql == null ||
            IntegrityScanReader.asInt(row['can_locate']) == 1;
        await _results.addIssue(
          table: sourceTable,
          reason: reasonBuilder(value, row),
          keyValues: canLocate ? _results.keyValues(keyCols, row) : const {},
          recordKey: _results.formatRecordKey(
            recordKeyCols.isEmpty ? [srcCol] : recordKeyCols,
            row,
          ),
        );
      }
    }

    final orderCols = {...keyCols, ...displayCols, if (keyCols.isEmpty) srcCol};
    final orderBy = _reader.cursorOrderBy(
      't',
      cursorCols ?? orderCols.toList(),
    );

    Future<void> readMatches(String where, List<Object?> values) {
      return _reader.forEachPage(
        selectSql: 'SELECT $selectList',
        fromSql: sourceFromSql,
        whereSql: where,
        params: values,
        cursorColumns: cursorCols,
        orderBySql: orderBy,
        onBatch: handleRows,
      );
    }

    if (partitionCol == null) {
      await readMatches(sourceWhereSql, params);
    } else {
      // Keyset through the distinct indexed values to bound the OFFSET
      // required for a source table without a usable unique key.
      final column = _reader.quote(partitionCol);
      await _reader.forEachPage(
        selectSql: 'SELECT DISTINCT t.$column AS $column',
        fromSql: sourceFromSql,
        cursorColumns: [partitionCol],
        orderBySql: _reader.aliasOrderBy([partitionCol]),
        onBatch: (keyRows) async {
          final values = [
            for (final row in keyRows) row[partitionCol.toLowerCase()],
          ];
          final placeholders = List.filled(values.length, '?').join(', ');
          await readMatches(
            '($sourceWhereSql) AND t.$column IN ($placeholders)',
            [...params, ...values],
          );
        },
      );
    }
    _results.recordScanned(sourceTable);
  }
}
