import 'package:foxy_core/foxy_core.dart';

/// Cooperative cancellation token for in-flight Where Used queries.
final class WhereUsedCancelToken {
  var _cancelled = false;

  bool get isCancelled => _cancelled;

  void cancel() {
    _cancelled = true;
  }
}

/// Aggregated Where Used hits for a single referencing source table.
final class WhereUsedGroupResult {
  /// Normalized physical name of the referencing table.
  final String sourceTable;

  /// Human-readable Chinese display name of [sourceTable].
  final String sourceTableLabel;

  /// Whether [sourceTable] belongs to the optional `foxy.dbc_*` schema.
  final bool isDbcTable;

  /// Total number of matching rows in [sourceTable].
  final int totalCount;

  /// Preview rows (capped at `WhereUsedQueryUseCase.previewLimit`).
  final List<WhereUsedRecord> records;

  /// Distinct physical columns that matched across [records] (or configured
  /// edges when [records] is empty).
  final List<String> matchedColumns;

  /// Distinct human-readable field labels corresponding to hits in this table.
  final List<String> matchedLabels;

  /// Non-null when querying this table failed unexpectedly.
  final String? _errorMessage;
  final FoxyMessage? failure;

  const WhereUsedGroupResult({
    required this.sourceTable,
    required this.sourceTableLabel,
    required this.isDbcTable,
    required this.totalCount,
    required this.records,
    required this.matchedColumns,
    required this.matchedLabels,
    this._errorMessage,
    this.failure,
  });

  String? get errorMessage => errorFor(FoxyTexts.chinese);

  bool get hasMore => totalCount > records.length;

  String? errorFor(FoxyTexts texts) =>
      failure == null ? _errorMessage : texts.resolve(failure!);
}

/// Incremental scan progress reported while querying source tables.
final class WhereUsedProgress {
  final int completedTables;
  final int totalTables;
  final String? currentTableLabel;

  const WhereUsedProgress({
    required this.completedTables,
    required this.totalTables,
    this.currentTableLabel,
  });
}

/// Single referencing row returned inside a [WhereUsedGroupResult].
final class WhereUsedRecord {
  /// Normalized physical table name containing this row.
  final String sourceTable;

  /// Key-value map passed to `RouteResolver.resolveDetail` on click.
  final Map<String, Object?> keyValues;

  /// Compact key representation shown in the preview list.
  final String displayKey;

  /// Optional human-readable title/description extracted from the row.
  final String? previewText;

  /// Physical columns in [sourceTable] that matched the target on this row.
  final List<String> matchedColumns;

  /// Keep the field and conditional branch separate until display.
  final List<({String field, String? branch})> matchedFields;

  const WhereUsedRecord({
    required this.sourceTable,
    required this.keyValues,
    required this.displayKey,
    required this.matchedColumns,
    required this.matchedFields,
    this.previewText,
  });

  List<String> get matchedLabels => matchedLabelsFor(FoxyTexts.chinese);

  List<String> matchedLabelsFor(FoxyTexts texts) => [
    for (final match in matchedFields)
      if (match.branch case final branch?)
        texts.integrity.whereUsedSheet.fieldWithBranch(
          field: FoxyTexts.metadataMessage(match.field),
          branch: FoxyTexts.metadataMessage(branch),
        )
      else
        texts.metadata(match.field),
  ];
}

/// Final aggregated Where Used result returned by `WhereUsedQueryUseCase`.
final class WhereUsedReport {
  final WhereUsedTarget target;

  /// Groups with at least one matching row or an error, ordered deterministically.
  final List<WhereUsedGroupResult> groups;

  /// Optional DBC source tables skipped because they are not imported yet.
  final List<WhereUsedSkippedDbcTable> skippedDbcTables;

  /// Number of source tables actually queried.
  final int scannedTableCount;

  /// Whether the query terminated early due to cancellation.
  final bool cancelled;

  const WhereUsedReport({
    required this.target,
    required this.groups,
    required this.skippedDbcTables,
    required this.scannedTableCount,
    this.cancelled = false,
  });

  /// Number of source tables with confirmed hits, excluding failed queries.
  int get hitTableCount => _hitGroups.length;

  /// Total matching rows across successful tables, including unpreviewed rows.
  int get totalHitCount =>
      _hitGroups.fold(0, (sum, group) => sum + group.totalCount);

  Iterable<WhereUsedGroupResult> get _hitGroups => groups.where(
    (group) => group.errorMessage == null && group.totalCount > 0,
  );
}

/// Optional `foxy.dbc_*` source table skipped because it has not been imported.
final class WhereUsedSkippedDbcTable {
  final String table;
  final String label;

  const WhereUsedSkippedDbcTable({required this.table, required this.label});
}

/// Target record whose incoming references are being queried.
final class WhereUsedTarget {
  /// Physical table name of the target entity (e.g. `item_template`).
  final String table;

  /// Optional physical column name of the target primary key (e.g. `entry`).
  final String? column;

  /// Integer identifier of the target record.
  final int id;

  /// Formatted display key (e.g. `#19019`).
  final String recordKey;

  /// Optional human-readable record title shown in the dialog header.
  final String? displayName;

  /// Optional human-readable Chinese label of [table].
  final String? tableLabel;

  const WhereUsedTarget({
    required this.table,
    required this.id,
    required this.recordKey,
    this.column,
    this.displayName,
    this.tableLabel,
  });
}
