import 'package:foxy/app/catalog/reference_graph.dart';
import 'package:foxy/feature/integrity/use_case/integrity_scan_reader.dart';
import 'package:foxy/feature/integrity/use_case/integrity_scan_results.dart';
import 'package:foxy_agent/foxy_agent.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

/// Checks a source column against its targets and builds repair keys.
final class IntegrityReferenceCheck {
  final IntegrityScanReader _reader;
  final IntegrityScanResults _results;

  IntegrityReferenceCheck(this._reader, this._results);

  Future<void> check(
    ReferenceEdge edge, {
    String? overrideTable,
    required FoxyMessage Function(Object? value, Map<String, Object?> row)
    reasonBuilder,
    String? extraWhereSql,
    List<String> displayColumns = const [],
    bool requiredKey = false,
    String? canLocateSql,
  }) async {
    final sourceTable = edge.sourceTable;
    final targetTable = edge.targetTable;
    final sourceSql = _reader.tableSql(sourceTable);
    final targetSql = _reader.tableSql(targetTable);
    if (sourceSql == null || targetSql == null) return;
    final srcCol = _reader.columnName(sourceTable, edge.sourceColumn);
    final tgtCol = _reader.columnName(targetTable, edge.targetColumn);
    if (srcCol == null || tgtCol == null) return;

    final source = 't.${_reader.quote(srcCol)}';
    final matchValue = _matchValue(edge.matchMode, source);
    final filter = switch (edge.matchMode) {
      ReferenceMatchMode.exact =>
        requiredKey ? '$source IS NOT NULL' : '$source > 0',
      ReferenceMatchMode.signed => '$source <> 0',
      ReferenceMatchMode.negated => '$source < 0',
    };
    final whereParts = [filter];
    final params = <Object?>[];
    for (final condition in edge.conditions) {
      final actual = _reader.columnName(sourceTable, condition.column);
      if (actual == null) return;
      final operatorSql = switch (condition.operator) {
        FilterOperator.equals => '=',
        FilterOperator.notEquals => '<>',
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
    if (overrideTable != null) {
      final extraSql = _reader.tableSql(overrideTable);
      final extraCol = _reader.columnName(overrideTable, edge.targetColumn);
      if (extraSql != null && extraCol != null) {
        whereParts.add(missingTarget(extraSql, 'd1', extraCol));
      }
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

  /// Parent keys use the same value mapping as the missing-reference check.
  String reachableParentSql(ReferenceEdge? edge) {
    if (edge == null) return 'FALSE';
    final parent = _reader.tableSql(edge.targetTable);
    final key = _reader.columnName(edge.targetTable, edge.targetColumn);
    final source = _reader.columnName(edge.sourceTable, edge.sourceColumn);
    if (parent == null || key == null || source == null) return 'FALSE';
    final value = _matchValue(edge.matchMode, 't.${_reader.quote(source)}');
    return 'EXISTS (SELECT 1 FROM $parent p WHERE p.${_reader.quote(key)} = $value)';
  }

  String _matchValue(ReferenceMatchMode mode, String source) => switch (mode) {
    ReferenceMatchMode.exact => source,
    ReferenceMatchMode.signed => 'ABS($source)',
    ReferenceMatchMode.negated => '-$source',
  };
}
