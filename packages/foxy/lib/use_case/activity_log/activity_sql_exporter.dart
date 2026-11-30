import 'package:collection/collection.dart';
import 'package:foxy/entity/activity_log_entity.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/infrastructure/database/database.dart';
import 'package:foxy/model/activity_log_details.dart';
import 'package:laconic/laconic.dart';

typedef ActivityRowFetcher = Future<Map<String, Object?>?> Function(
  String table,
  Map<String, Object?> key,
);

/// Converts [ActivityLogEntity] entries into MySQL patch statements ordered
/// chronologically so repeated edits to the same row replay deterministically.
abstract final class ActivitySqlExporter {
  static final _identifierSegment = RegExp(r'^[A-Za-z_][A-Za-z0-9_]*$');
  static const _equality = DeepCollectionEquality();

  static Future<ActivitySqlExportResult> export(
    Iterable<ActivityLogEntity> logs, {
    required ActivityRowFetcher fetchRow,
    ActivitySqlExportOptions options = const ActivitySqlExportOptions(),
    DateTime? exportedAt,
  }) async {
    final ordered = logs.toList()..sort(_compareChronologically);
    final now = exportedAt ?? DateTime.now();
    final body = StringBuffer();
    final warnings = <String>[];
    var statementCount = 0;
    var skippedCount = 0;

    for (final log in ordered) {
      final rows = log.details?.rows ?? const <ActivityRowChange>[];
      if (rows.isEmpty) {
        skippedCount++;
        warnings.add('Skipped #${log.id} (${log.entityName}): no row details');
        continue;
      }

      final logStatements = <String>[];
      for (final row in rows) {
        if (options.excludeDbc && isDbcTable(row.table)) {
          continue;
        }
        final generated = await _formatRowStatements(
          row,
          fetchRow: fetchRow,
          idempotent: options.idempotent,
        );
        if (generated == null) {
          skippedCount++;
          final keyDesc = _formatKeySummary(row.afterKey ?? row.beforeKey);
          warnings.add(
            'Skipped ${row.table} ($keyDesc): row no longer exists in database',
          );
          logStatements.add(
            '-- Skipped: row no longer exists in ${row.table} ($keyDesc)',
          );
          continue;
        }
        if (generated.isEmpty) continue;
        logStatements.addAll(generated);
        statementCount += generated.length;
      }

      if (logStatements.isEmpty) continue;
      final entityLabel = log.entityName.trim().isEmpty
          ? 'unnamed'
          : log.entityName.replaceAll('\n', ' ');
      body.writeln(
        '-- #${log.id} [${_formatTimestamp(log.createdAt)}] '
        '${log.actionType.name.toUpperCase()} ${log.module} - $entityLabel',
      );
      for (final statement in logStatements) {
        body.writeln(statement);
      }
      body.writeln();
    }

    final header = StringBuffer()
      ..writeln('-- Foxy SQL Patch Export')
      ..writeln('-- Exported at: ${_formatTimestamp(now)}')
      ..writeln('-- Activities: ${ordered.length}')
      ..writeln('-- Statements: $statementCount')
      ..writeln(
        '-- Options: excludeDbc=${options.excludeDbc}, '
        'idempotent=${options.idempotent}',
      );
    if (skippedCount > 0) {
      header.writeln('-- Skipped: $skippedCount');
    }
    header.writeln();
    header.write(body);

    return ActivitySqlExportResult(
      sql: header.toString().trimRight(),
      statementCount: statementCount,
      skippedCount: skippedCount,
      warnings: List.unmodifiable(warnings),
    );
  }

  static String formatSqlLiteral(Object? value) {
    if (value == null) return 'NULL';
    if (value is bool) return value ? '1' : '0';
    if (value is int) return value.toString();
    if (value is double) {
      return value.isFinite ? value.toString() : '0';
    }
    if (value is num) return value.toString();
    if (value is DateTime) {
      return "'${_formatTimestamp(value)}'";
    }
    final text = value
        .toString()
        .replaceAll(r'\', r'\\')
        .replaceAll("'", r"\'")
        .replaceAll('\r', r'\r')
        .replaceAll('\n', r'\n')
        .replaceAll('\x00', r'\0');
    return "'$text'";
  }

  static bool isDbcTable(String table) {
    final normalized = table.toLowerCase();
    return normalized.startsWith('foxy.dbc_') || normalized.startsWith('dbc_');
  }

  static String quoteColumn(String column) {
    final bare = column.replaceAll('`', '');
    if (!_identifierSegment.hasMatch(bare)) {
      throw ValidationException('invalid SQL column identifier: $column');
    }
    return '`$bare`';
  }

  static String quoteTable(String table) {
    final segments = table.split('.');
    if (segments.isEmpty || segments.length > 2) {
      throw ValidationException('invalid SQL table identifier: $table');
    }
    return segments.map(quoteColumn).join('.');
  }

  static int _compareChronologically(ActivityLogEntity a, ActivityLogEntity b) {
    if (a.id != 0 && b.id != 0 && a.id != b.id) {
      return a.id.compareTo(b.id);
    }
    return a.createdAt.compareTo(b.createdAt);
  }

  static String _formatKeySummary(Map<String, Object?>? key) {
    if (key == null || key.isEmpty) return '';
    return key.entries.map((e) => '${e.key}=${e.value}').join(', ');
  }

  static Future<List<String>?> _formatRowStatements(
    ActivityRowChange row, {
    required ActivityRowFetcher fetchRow,
    required bool idempotent,
  }) async {
    final tableSql = quoteTable(row.table);
    final beforeKey = row.beforeKey;
    final afterKey = row.afterKey;

    if (beforeKey == null && afterKey != null) {
      final current = await fetchRow(row.table, afterKey);
      if (current == null || current.isEmpty) return null;
      final columns = current.keys.map(quoteColumn).join(', ');
      final values = current.values.map(formatSqlLiteral).join(', ');
      return [
        if (idempotent)
          'DELETE FROM $tableSql WHERE ${_formatWhere(afterKey)};',
        'INSERT INTO $tableSql ($columns) VALUES ($values);',
      ];
    }

    if (beforeKey != null && afterKey == null) {
      return ['DELETE FROM $tableSql WHERE ${_formatWhere(beforeKey)};'];
    }

    if (beforeKey != null && afterKey != null) {
      final assignments = <String, Object?>{
        for (final entry in row.changes.entries) entry.key: entry.value.after,
      };
      if (!_equality.equals(beforeKey, afterKey)) {
        for (final entry in afterKey.entries) {
          final existing = assignments.keys.firstWhereOrNull(
            (key) => key.toLowerCase() == entry.key.toLowerCase(),
          );
          if (existing == null &&
              !_equality.equals(beforeKey[entry.key], entry.value)) {
            assignments[entry.key] = entry.value;
          }
        }
      }
      if (assignments.isEmpty) return const [];
      final setClause = assignments.entries
          .map((e) => '${quoteColumn(e.key)} = ${formatSqlLiteral(e.value)}')
          .join(', ');
      return [
        'UPDATE $tableSql SET $setClause WHERE ${_formatWhere(beforeKey)};',
      ];
    }

    return const [];
  }

  static String _formatTimestamp(DateTime value) {
    final local = value.toLocal();
    String pad(int number) => number.toString().padLeft(2, '0');
    return '${local.year}-${pad(local.month)}-${pad(local.day)} '
        '${pad(local.hour)}:${pad(local.minute)}:${pad(local.second)}';
  }

  static String _formatWhere(Map<String, Object?> key) {
    if (key.isEmpty) {
      throw ValidationException('empty primary key in activity log');
    }
    return key.entries
        .map(
          (entry) => entry.value == null
              ? '${quoteColumn(entry.key)} IS NULL'
              : '${quoteColumn(entry.key)} = ${formatSqlLiteral(entry.value)}',
        )
        .join(' AND ');
  }
}

final class ActivitySqlExportOptions {
  final bool excludeDbc;
  final bool idempotent;

  const ActivitySqlExportOptions({
    this.excludeDbc = false,
    this.idempotent = true,
  });
}

final class ActivitySqlExportResult {
  final String sql;
  final int statementCount;
  final int skippedCount;
  final List<String> warnings;

  const ActivitySqlExportResult({
    required this.sql,
    required this.statementCount,
    required this.skippedCount,
    required this.warnings,
  });

  bool get isEmpty => statementCount == 0;
}

/// Exports selected activity logs against the active MySQL database.
class ExportActivitySqlUseCase {
  final Laconic? _laconic;

  const ExportActivitySqlUseCase({this._laconic});

  Laconic get _database => _laconic ?? Database.instance.laconic;

  Future<ActivitySqlExportResult> execute(
    Iterable<ActivityLogEntity> logs, {
    ActivitySqlExportOptions options = const ActivitySqlExportOptions(),
    DateTime? exportedAt,
  }) {
    return ActivitySqlExporter.export(
      logs,
      fetchRow: _fetchRow,
      options: options,
      exportedAt: exportedAt,
    );
  }

  Future<Map<String, Object?>?> _fetchRow(
    String table,
    Map<String, Object?> key,
  ) async {
    final tableSql = ActivitySqlExporter.quoteTable(table);
    final where = key.keys
        .map((column) => '${ActivitySqlExporter.quoteColumn(column)} <=> ?')
        .join(' and ');
    final rows = await _database.select(
      'select * from $tableSql where $where limit 1',
      key.values.toList(),
    );
    return rows.firstOrNull?.toMap();
  }
}
