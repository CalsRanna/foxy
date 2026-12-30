import 'package:foxy/app/catalog/table_display_names.dart';
import 'package:foxy/feature/integrity/model/integrity_models.dart';
import 'package:foxy/feature/integrity/repository/integrity_issue_repository.dart';
import 'package:foxy/feature/integrity/use_case/integrity_scan_reader.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

/// Tracks one scan's in-flight rule, buffered writes and report totals.
final class IntegrityScanResults {
  static const writeBatchSize = 500;

  final FoxyTexts _texts;
  final String _scanId;
  final IntegrityIssueStore _issueStore;
  final int _totalRules;
  final void Function(IntegrityProgress progress)? _onProgress;
  final void Function() checkCancelled;

  final _pendingIssues = <IntegrityIssue>[];
  final _ruleResults = <IntegrityRuleResult>[];
  final _skippedDbc = <String, IntegritySkippedDbc>{};
  final _scannedTables = <String>{};

  late IntegrityRuleId _currentRule;
  var _ruleTotal = 0;
  var _errorCount = 0;
  var _warningCount = 0;

  IntegrityScanResults({
    required this._scanId,
    required this._texts,
    required this._issueStore,
    required this._totalRules,
    required this._onProgress,
    required this.checkCancelled,
  });

  /// Adds [count] exact findings to the current rule total.
  void addCount(int count) {
    if (count <= 0) return;
    _ruleTotal += count;
    if (_currentRule.severity == IntegritySeverity.error) {
      _errorCount += count;
    } else {
      _warningCount += count;
    }
    _emitProgress();
  }

  Future<void> addIssue({
    required String table,
    required FoxyMessage reason,
    required Map<String, Object?> keyValues,
    required String recordKey,
  }) async {
    _pendingIssues.add(
      IntegrityIssue(
        rule: _currentRule,
        table: table,
        tableLabel: tableLabel(table),
        recordKey: recordKey,
        // Queryable snapshots retain the edition used for this scan.
        reason: _texts.resolve(reason),
        keyValues: Map<String, Object?>.unmodifiable(keyValues),
      ),
    );
    if (_pendingIssues.length >= writeBatchSize) {
      await _flushIssues();
    }
  }

  void beginRule(IntegrityRuleId rule) {
    _currentRule = rule;
    _ruleTotal = 0;
    _emitProgress();
  }

  IntegrityReport buildReport({bool cancelled = false}) {
    final skipped = _skippedDbc.values.toList()
      ..sort((left, right) => left.fileName.compareTo(right.fileName));
    return IntegrityReport(
      scanId: cancelled ? '' : _scanId,
      ruleResults: List<IntegrityRuleResult>.unmodifiable(_ruleResults),
      skippedDbcTables: List<IntegritySkippedDbc>.unmodifiable(skipped),
      scannedTableCount: _scannedTables.length,
      scannedRuleCount: _ruleResults.length,
      cancelled: cancelled,
    );
  }

  Future<void> completeRule({required bool skipped}) async {
    await _flushIssues();
    _ruleResults.add(
      IntegrityRuleResult(rule: _currentRule, totalCount: _ruleTotal),
    );
    _emitProgress(skipped: skipped);
  }

  String dbcFileName(String normalizedTable) {
    final definition =
        DbcDefinitions.byTable[IntegrityScanReader.bareName(normalizedTable)];
    return definition?.fileName ?? normalizedTable;
  }

  Future<void> discard() async {
    _pendingIssues.clear();
    try {
      await _issueStore.deleteScan(_scanId);
    } catch (_) {}
  }

  String formatRecordKey(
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
      final parsed = IntegrityScanReader.asInt(value);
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

  Map<String, Object?> keyValues(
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

  void recordScanned(String table) {
    _scannedTables.add(table);
  }

  void recordSkippedDbc(String normalizedTable) {
    if (_skippedDbc.containsKey(normalizedTable)) return;
    _skippedDbc[normalizedTable] = IntegritySkippedDbc(
      table: normalizedTable,
      label: tableLabel(normalizedTable),
      fileName: dbcFileName(normalizedTable),
    );
  }

  String tableLabel(String table) {
    return TableDisplayNames.of(table, texts: _texts) ?? dbcFileName(table);
  }

  void _emitProgress({bool skipped = false}) {
    _onProgress?.call(
      IntegrityProgress(
        completedRules: _ruleResults.length,
        totalRules: _totalRules,
        currentRuleLabel: _currentRule.label,
        skipped: skipped,
        tablesScanned: _scannedTables.length,
        issuesFound: _errorCount + _warningCount,
        errorCount: _errorCount,
        warningCount: _warningCount,
      ),
    );
  }

  Future<void> _flushIssues() async {
    if (_pendingIssues.isEmpty) return;
    checkCancelled();
    final batch = List<IntegrityIssue>.of(_pendingIssues);
    _pendingIssues.clear();
    await _issueStore.insertBatch(scanId: _scanId, issues: batch);
    checkCancelled();
  }
}
