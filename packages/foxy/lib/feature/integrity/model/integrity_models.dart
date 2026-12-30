import 'package:foxy_i18n/foxy_i18n.dart';

/// Cooperative cancellation token for an in-flight integrity scan.
final class IntegrityCancelToken {
  var _cancelled = false;

  bool get isCancelled => _cancelled;

  void cancel() {
    _cancelled = true;
  }
}

/// A single finding produced by an integrity rule.
final class IntegrityIssue {
  final IntegrityRuleId rule;

  /// Normalized physical name of the table containing the offending row.
  final String table;

  /// Human-readable Chinese display name of [table].
  final String tableLabel;

  /// Compact key display for the offending row (e.g. `409` or
  /// `Entry=409 · Item=4828`).
  final String recordKey;

  /// Human-readable explanation of the problem.
  final String reason;

  /// Key-value map passed to `RouteResolver.resolveDetail` on navigation.
  final Map<String, Object?> keyValues;

  const IntegrityIssue({
    required this.rule,
    required this.table,
    required this.tableLabel,
    required this.recordKey,
    required this.reason,
    required this.keyValues,
  });

  bool get canLocate => keyValues.isNotEmpty;

  IntegritySeverity get severity => rule.severity;
}

/// A single page of persisted integrity findings returned from the database.
final class IntegrityIssuePage {
  final List<IntegrityIssue> items;

  /// Total matching rows across all pages for the active filter.
  final int totalCount;

  /// 1-based page number after clamping to `[1, totalPages]`.
  final int page;

  final int pageSize;

  const IntegrityIssuePage({
    required this.items,
    required this.totalCount,
    required this.page,
    required this.pageSize,
  });

  int get totalPages =>
      totalCount <= 0 ? 1 : (totalCount + pageSize - 1) ~/ pageSize;
}

/// Incremental scan progress reported once per rule transition.
///
/// All counters are totals across the full scan.
final class IntegrityProgress {
  final int completedRules;
  final int totalRules;
  final FoxyMessage currentRuleLabel;

  /// Whether the current rule is skipped because required DBC tables are not
  /// imported.
  final bool skipped;

  /// Distinct physical tables inspected so far.
  final int tablesScanned;
  final int issuesFound;
  final int errorCount;
  final int warningCount;

  const IntegrityProgress({
    required this.completedRules,
    required this.totalRules,
    required this.currentRuleLabel,
    this.skipped = false,
    required this.tablesScanned,
    required this.issuesFound,
    required this.errorCount,
    required this.warningCount,
  });

  double get ratio => totalRules <= 0 ? 0 : completedRules / totalRules;
}

/// Final result of a full integrity scan.
final class IntegrityReport {
  /// Identifier of the persisted scan snapshot in `foxy.integrity_issues`.
  final String scanId;

  /// Exact per-rule totals for every rule that completed.
  final List<IntegrityRuleResult> ruleResults;

  final List<IntegritySkippedDbc> skippedDbcTables;

  /// Number of distinct physical tables inspected by the scan.
  final int scannedTableCount;

  /// Number of rules that ran (or were skipped due to missing DBC tables).
  final int scannedRuleCount;

  /// Whether the scan stopped early because the token was cancelled.
  final bool cancelled;

  const IntegrityReport({
    required this.scanId,
    this.ruleResults = const [],
    required this.skippedDbcTables,
    required this.scannedTableCount,
    required this.scannedRuleCount,
    this.cancelled = false,
  });

  int get errorCount => ruleResults
      .where((result) => result.rule.severity == IntegritySeverity.error)
      .fold(0, (sum, result) => sum + result.totalCount);

  bool get hasIssues => totalIssueCount > 0;

  /// Exact total number of issues found across all completed rules.
  int get totalIssueCount =>
      ruleResults.fold(0, (sum, result) => sum + result.totalCount);

  int get warningCount => ruleResults
      .where((result) => result.rule.severity == IntegritySeverity.warning)
      .fold(0, (sum, result) => sum + result.totalCount);
}

/// Built-in integrity rules, declared in scan order.
enum IntegrityRuleId {
  lootItemMissing(
    FoxyConstMessages.metadataIntegrityModelsLootItemMissing,
    IntegritySeverity.error,
  ),
  vendorItemMissing(
    FoxyConstMessages.metadataIntegrityModelsVendorItemMissing,
    IntegritySeverity.error,
  ),
  questRelationMissing(
    FoxyConstMessages.metadataIntegrityModelsQuestRelationMissing,
    IntegritySeverity.error,
  ),
  creatureConfigBroken(
    FoxyConstMessages.metadataIntegrityModelsCreatureConfigBroken,
    IntegritySeverity.warning,
  ),
  spawnReferenceBroken(
    FoxyConstMessages.metadataIntegrityModelsSpawnReferenceBroken,
    IntegritySeverity.error,
  ),
  entranceReferenceBroken(
    FoxyConstMessages.metadataIntegrityModelsEntranceReferenceBroken,
    IntegritySeverity.error,
  ),
  lootGroupChanceExceeded(
    FoxyConstMessages.metadataIntegrityModelsLootGroupChanceExceeded,
    IntegritySeverity.warning,
  ),
  poolEventBroken(
    FoxyConstMessages.metadataIntegrityModelsPoolEventBroken,
    IntegritySeverity.error,
  ),
  referenceLootBroken(
    FoxyConstMessages.metadataIntegrityModelsReferenceLootBroken,
    IntegritySeverity.error,
  ),
  itemNotSyncedDbc(
    FoxyConstMessages.metadataIntegrityModelsItemNotSyncedDbc,
    IntegritySeverity.warning,
  ),
  worldDbcReferenceMissing(
    FoxyConstMessages.metadataIntegrityModelsWorldDbcReferenceMissing,
    IntegritySeverity.warning,
  );

  final FoxyMessage label;
  final IntegritySeverity severity;

  const IntegrityRuleId(this.label, this.severity);
}

/// Per-rule totals from a completed rule run.
///
/// [totalCount] is the exact number of matching rows across every scanned
/// table.
final class IntegrityRuleResult {
  final IntegrityRuleId rule;
  final int totalCount;

  const IntegrityRuleResult({required this.rule, required this.totalCount});

  IntegritySeverity get severity => rule.severity;
}

/// Lifecycle state of the integrity check page.
enum IntegrityScanState { idle, scanning, done }

/// Severity level of an integrity issue.
enum IntegritySeverity {
  error(FoxyConstMessages.metadataIntegrityModelsError),
  warning(FoxyConstMessages.metadataIntegrityModelsWarning);

  final FoxyMessage label;

  const IntegritySeverity(this.label);
}

/// DBC table skipped because it has not been imported.
final class IntegritySkippedDbc {
  /// Normalized physical name (e.g. `foxy.dbc_spell`).
  final String table;

  /// Human-readable Chinese label.
  final String label;

  /// DBC file name (e.g. `Spell.dbc`).
  final String fileName;

  const IntegritySkippedDbc({
    required this.table,
    required this.label,
    required this.fileName,
  });
}
