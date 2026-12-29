import 'dart:isolate';

import 'package:foxy/feature/integrity/use_case/integrity_scan_reader.dart';
import 'package:foxy/feature/integrity/use_case/integrity_scan_results.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:graphs/graphs.dart';

/// Streams edges in stable order and reports one cyclic edge per source.
final class IntegrityCycleCheck {
  final IntegrityScanReader _reader;
  final IntegrityScanResults _results;

  IntegrityCycleCheck(this._reader, this._results);

  Future<void> checkReferenceLoot() async {
    const table = 'reference_loot_template';
    final tableSql = _reader.tableSql(table);
    if (tableSql == null) return;
    final entryCol = _reader.columnName(table, 'Entry');
    final itemCol = _reader.columnName(table, 'Item');
    final refCol = _reader.columnName(table, 'Reference');
    final groupCol = _reader.columnName(table, 'GroupId');
    if (entryCol == null || itemCol == null || refCol == null) return;

    final cursorCols = _reader.cursorKeyFor(table);
    final projectionCursor = cursorCols == null
        ? _reader.nonNullableCursorColumns(table, [entryCol, refCol])
        : null;
    final entrySql = _reader.quote(entryCol);
    final refSql = _reader.quote(refCol);
    final itemSql = _reader.quote(itemCol);
    final columns = [entryCol, itemCol, refCol];
    // A grouped edge still needs a real Item to open the offending row.
    final selectSql = projectionCursor == null
        ? 'SELECT ${_reader.selectColumns(columns, cursorCols)}'
        : 'SELECT t.$entrySql AS $entrySql, t.$refSql AS $refSql, '
              'MIN(t.$itemSql) AS $itemSql';
    final edges = <int, Set<int>>{};
    final samples = <(int, int), Map<String, Object?>>{};
    await _reader.forEachPage(
      selectSql: selectSql,
      fromSql: 'FROM $tableSql t',
      whereSql: 't.$refSql > 0',
      groupBySql: projectionCursor == null
          ? null
          : 'GROUP BY t.$entrySql, t.$refSql',
      cursorColumns: cursorCols ?? projectionCursor,
      orderBySql: projectionCursor == null
          ? _reader.cursorOrderBy('t', cursorCols ?? [...columns, ?groupCol])
          : _reader.aliasOrderBy(projectionCursor),
      onBatch: (rows) async {
        for (final row in rows) {
          final entry = IntegrityScanReader.asInt(row[entryCol.toLowerCase()]);
          final reference = IntegrityScanReader.asInt(
            row[refCol.toLowerCase()],
          );
          if (entry == null ||
              reference == null ||
              entry <= 0 ||
              reference <= 0) {
            continue;
          }
          (edges[entry] ??= <int>{}).add(reference);
          samples.putIfAbsent((entry, reference), () => row);
        }
      },
    );
    _results.recordScanned(table);
    final cycles = await _findCycleEdges(edges);
    _results.addCount(cycles.length);
    for (final (entry, reference) in cycles) {
      final sample = samples[(entry, reference)]!;
      final keyValues = <String, Object?>{
        entryCol: entry,
        itemCol: sample[itemCol.toLowerCase()],
      };
      await _results.addIssue(
        table: table,
        reason: FoxyTexts.msg.integrity.integrityCycleCheck
            .generateNestingLoops('$entry'),
        keyValues: keyValues,
        recordKey: _results.formatRecordKey([entryCol, itemCol], sample),
      );
    }
  }

  Future<void> checkRelation({
    required String table,
    required String sourceColumn,
    required String targetColumn,
    required FoxyMessage Function(int node) reason,
  }) async {
    final tableSql = _reader.tableSql(table);
    if (tableSql == null) return;
    final source = _reader.columnName(table, sourceColumn);
    final target = _reader.columnName(table, targetColumn);
    if (source == null || target == null) return;

    final columns = [source, target];
    final cursor = _reader.cursorKeyFor(table);
    final projection = cursor == null
        ? _reader.nonNullableCursorColumns(table, columns)
        : null;
    final select = _reader.selectColumns(columns, cursor);
    final edges = <int, Set<int>>{};
    await _reader.forEachPage(
      selectSql: projection == null
          ? 'SELECT $select'
          : 'SELECT DISTINCT $select',
      fromSql: 'FROM $tableSql t',
      cursorColumns: cursor ?? projection,
      orderBySql: projection == null
          ? _reader.cursorOrderBy('t', cursor ?? columns)
          : _reader.aliasOrderBy(projection),
      onBatch: (rows) async {
        for (final row in rows) {
          final from = IntegrityScanReader.asInt(row[source.toLowerCase()]);
          final to = IntegrityScanReader.asInt(row[target.toLowerCase()]);
          if (from == null || to == null || from == 0 || to == 0) continue;
          (edges[from] ??= <int>{}).add(to);
        }
      },
    );
    _results.recordScanned(table);
    final cycles = await _findCycleEdges(edges);
    _results.addCount(cycles.length);
    final keyCols = _reader.routeKeyColumns(table);
    for (final (node, child) in cycles) {
      final sample = {source.toLowerCase(): node, target.toLowerCase(): child};
      await _results.addIssue(
        table: table,
        reason: reason(node),
        keyValues: {source: node, ..._results.keyValues(keyCols, sample)},
        recordKey: _results.formatRecordKey(
          keyCols.isEmpty ? [source] : keyCols,
          sample,
        ),
      );
    }
  }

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
    _results.checkCancelled();
    return cycles;
  }
}
