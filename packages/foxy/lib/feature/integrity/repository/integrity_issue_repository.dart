import 'dart:convert';

import 'package:foxy/feature/integrity/model/integrity_models.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

/// Persistence and database-backed pagination for integrity check reports and
/// findings.
abstract interface class IntegrityIssueStore {
  Future<void> deleteScan(String scanId);

  Future<void> insertBatch({
    required String scanId,
    required List<IntegrityIssue> issues,
  });

  Future<IntegrityReport?> loadLatestReport();

  Future<void> purgeOtherScans({required String keepScanId});

  Future<IntegrityIssuePage> queryPage({
    required String scanId,
    IntegritySeverity? severity,
    String query = '',
    required int page,
    required int pageSize,
  });

  Future<void> storeReport(IntegrityReport report);
}

/// MySQL-backed [IntegrityIssueStore] reading and writing
/// `foxy.integrity_scans` and `foxy.integrity_issues`.
class IntegrityIssueRepository implements IntegrityIssueStore {
  static const _scansTable = '`foxy`.`integrity_scans`';
  static const _issuesTable = '`foxy`.`integrity_issues`';
  static const _maxInsertChunk = 500;

  static final _rulesByName = <String, IntegrityRuleId>{
    for (final rule in IntegrityRuleId.values) rule.name: rule,
  };

  final Laconic Function() _laconicProvider;

  IntegrityIssueRepository({Laconic Function()? laconicProvider})
    : _laconicProvider = laconicProvider ?? _defaultLaconic;

  Laconic get _laconic => _laconicProvider();

  @override
  Future<void> deleteScan(String scanId) async {
    if (scanId.isEmpty) return;
    await _laconic.statement('DELETE FROM $_issuesTable WHERE scan_id = ?', [
      scanId,
    ]);
    await _laconic.statement('DELETE FROM $_scansTable WHERE scan_id = ?', [
      scanId,
    ]);
  }

  @override
  Future<void> insertBatch({
    required String scanId,
    required List<IntegrityIssue> issues,
  }) async {
    if (issues.isEmpty) return;
    for (var start = 0; start < issues.length; start += _maxInsertChunk) {
      final end = (start + _maxInsertChunk).clamp(start, issues.length);
      final chunk = issues.sublist(start, end);
      final placeholders = List.filled(
        chunk.length,
        '(?, DATABASE(), ?, ?, ?, ?, ?, ?, ?, ?)',
      ).join(', ');
      final params = <Object?>[];
      for (final issue in chunk) {
        params.addAll([
          scanId,
          issue.rule.name,
          issue.rule.label,
          issue.severity.name,
          issue.table,
          issue.tableLabel,
          issue.recordKey,
          issue.reason,
          jsonEncode(_jsonSafeMap(issue.keyValues)),
        ]);
      }
      await _laconic.statement(
        'INSERT INTO $_issuesTable '
        '(scan_id, world_database, rule_id, rule_label, severity, '
        'table_name, table_label, record_key, reason, key_values_json) '
        'VALUES $placeholders',
        params,
      );
    }
  }

  @override
  Future<IntegrityReport?> loadLatestReport() async {
    final rows = await _laconic.select(
      'SELECT scan_id, scanned_table_count, scanned_rule_count, '
      'rule_results_json, skipped_dbc_json '
      'FROM $_scansTable '
      'WHERE world_database = DATABASE() '
      'ORDER BY created_at DESC '
      'LIMIT 1',
    );
    if (rows.isEmpty) return null;
    final map = _lowerRow(rows.first.toMap());
    final scanId = map['scan_id']?.toString() ?? '';
    if (scanId.isEmpty) return null;
    return IntegrityReport(
      scanId: scanId,
      ruleResults: _decodeRuleResults(map['rule_results_json']?.toString()),
      skippedDbcTables: _decodeSkippedDbc(map['skipped_dbc_json']?.toString()),
      scannedTableCount: _asInt(map['scanned_table_count']) ?? 0,
      scannedRuleCount: _asInt(map['scanned_rule_count']) ?? 0,
    );
  }

  @override
  Future<void> purgeOtherScans({required String keepScanId}) async {
    await _laconic.statement(
      'DELETE FROM $_issuesTable '
      'WHERE world_database = DATABASE() AND scan_id <> ?',
      [keepScanId],
    );
    await _laconic.statement(
      'DELETE FROM $_scansTable '
      'WHERE world_database = DATABASE() AND scan_id <> ?',
      [keepScanId],
    );
  }

  @override
  Future<IntegrityIssuePage> queryPage({
    required String scanId,
    IntegritySeverity? severity,
    String query = '',
    required int page,
    required int pageSize,
  }) async {
    final effectivePageSize = pageSize < 1 ? 1 : pageSize;
    if (scanId.isEmpty) {
      return IntegrityIssuePage(
        items: const [],
        totalCount: 0,
        page: 1,
        pageSize: effectivePageSize,
      );
    }

    final whereParts = <String>['scan_id = ?'];
    final params = <Object?>[scanId];
    if (severity != null) {
      whereParts.add('severity = ?');
      params.add(severity.name);
    }
    final trimmed = query.trim();
    if (trimmed.isNotEmpty) {
      final pattern = '%${ParseUtil.escapeLike(trimmed)}%';
      whereParts.add(
        '(rule_label LIKE ? OR table_label LIKE ? OR table_name LIKE ? '
        'OR record_key LIKE ? OR reason LIKE ?)',
      );
      params.addAll([pattern, pattern, pattern, pattern, pattern]);
    }
    final whereSql = whereParts.join(' AND ');

    final countRows = await _laconic.select(
      'SELECT COUNT(*) AS total FROM $_issuesTable WHERE $whereSql',
      params,
    );
    final total = countRows.isEmpty
        ? 0
        : _asInt(_lowerRow(countRows.first.toMap())['total']) ?? 0;
    if (total <= 0) {
      return IntegrityIssuePage(
        items: const [],
        totalCount: 0,
        page: 1,
        pageSize: effectivePageSize,
      );
    }

    final totalPages = (total + effectivePageSize - 1) ~/ effectivePageSize;
    final clampedPage = page.clamp(1, totalPages);
    final offset = (clampedPage - 1) * effectivePageSize;

    final rows = await _laconic.select(
      'SELECT rule_id, table_name, table_label, record_key, reason, '
      'key_values_json '
      'FROM $_issuesTable '
      'WHERE $whereSql '
      'ORDER BY severity ASC, id ASC '
      'LIMIT $effectivePageSize OFFSET $offset',
      params,
    );

    final items = <IntegrityIssue>[];
    for (final row in rows) {
      final map = _lowerRow(row.toMap());
      final ruleId = map['rule_id']?.toString();
      final rule = ruleId == null ? null : _rulesByName[ruleId];
      if (rule == null) continue;
      items.add(
        IntegrityIssue(
          rule: rule,
          table: map['table_name']?.toString() ?? '',
          tableLabel: map['table_label']?.toString() ?? '',
          recordKey: map['record_key']?.toString() ?? '',
          reason: map['reason']?.toString() ?? '',
          keyValues: _decodeKeyValues(map['key_values_json']?.toString()),
        ),
      );
    }

    return IntegrityIssuePage(
      items: List<IntegrityIssue>.unmodifiable(items),
      totalCount: total,
      page: clampedPage,
      pageSize: effectivePageSize,
    );
  }

  @override
  Future<void> storeReport(IntegrityReport report) async {
    if (report.scanId.isEmpty) return;
    final ruleResultsJson = jsonEncode([
      for (final result in report.ruleResults)
        {'rule': result.rule.name, 'totalCount': result.totalCount},
    ]);
    final skippedDbcJson = jsonEncode([
      for (final skipped in report.skippedDbcTables)
        {
          'table': skipped.table,
          'label': skipped.label,
          'fileName': skipped.fileName,
        },
    ]);
    await _laconic.statement(
      'INSERT INTO $_scansTable '
      '(scan_id, world_database, scanned_table_count, scanned_rule_count, '
      'rule_results_json, skipped_dbc_json) '
      'VALUES (?, DATABASE(), ?, ?, ?, ?)',
      [
        report.scanId,
        report.scannedTableCount,
        report.scannedRuleCount,
        ruleResultsJson,
        skippedDbcJson,
      ],
    );
  }

  static int? _asInt(Object? value) => switch (value) {
    final int number => number,
    final num number when number == number.toInt() => number.toInt(),
    final String text => int.tryParse(text.trim()),
    _ => null,
  };

  static Map<String, Object?> _decodeKeyValues(String? raw) {
    if (raw == null || raw.isEmpty) return const {};
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map) {
        return Map<String, Object?>.unmodifiable({
          for (final entry in decoded.entries)
            entry.key.toString(): entry.value,
        });
      }
    } catch (_) {}
    return const {};
  }

  static List<IntegrityRuleResult> _decodeRuleResults(String? raw) {
    if (raw == null || raw.isEmpty) return const [];
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) return const [];
      final results = <IntegrityRuleResult>[];
      for (final entry in decoded) {
        if (entry is! Map) continue;
        final ruleName = entry['rule']?.toString();
        final rule = ruleName == null ? null : _rulesByName[ruleName];
        if (rule == null) continue;
        results.add(
          IntegrityRuleResult(
            rule: rule,
            totalCount: _asInt(entry['totalCount']) ?? 0,
          ),
        );
      }
      return List<IntegrityRuleResult>.unmodifiable(results);
    } catch (_) {
      return const [];
    }
  }

  static List<IntegritySkippedDbc> _decodeSkippedDbc(String? raw) {
    if (raw == null || raw.isEmpty) return const [];
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) return const [];
      final results = <IntegritySkippedDbc>[];
      for (final entry in decoded) {
        if (entry is! Map) continue;
        final table = entry['table']?.toString() ?? '';
        final label = entry['label']?.toString() ?? '';
        final fileName = entry['fileName']?.toString() ?? '';
        if (table.isEmpty && fileName.isEmpty) continue;
        results.add(
          IntegritySkippedDbc(table: table, label: label, fileName: fileName),
        );
      }
      return List<IntegritySkippedDbc>.unmodifiable(results);
    } catch (_) {
      return const [];
    }
  }

  static Laconic _defaultLaconic() => Database.instance.laconic;

  static Map<String, Object?> _jsonSafeMap(Map<String, Object?> values) {
    return {
      for (final entry in values.entries)
        entry.key: switch (entry.value) {
          null || bool _ || num _ || String _ => entry.value,
          final value => value.toString(),
        },
    };
  }

  static Map<String, Object?> _lowerRow(Map<String, Object?> row) {
    return {
      for (final entry in row.entries) entry.key.toLowerCase(): entry.value,
    };
  }
}
