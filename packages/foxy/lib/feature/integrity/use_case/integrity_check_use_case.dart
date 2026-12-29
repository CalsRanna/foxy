import 'package:foxy/app/catalog/reference_graph.dart';
import 'package:foxy/feature/integrity/model/integrity_models.dart';
import 'package:foxy/feature/integrity/repository/integrity_issue_repository.dart';
import 'package:foxy/feature/integrity/use_case/integrity_scan_reader.dart';
import 'package:foxy/feature/integrity/use_case/integrity_scan_results.dart';
import 'package:foxy/feature/integrity/use_case/integrity_scan_rules.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:uuid/uuid.dart';

export 'package:foxy/feature/integrity/use_case/integrity_scan_reader.dart'
    show IntegrityQueryRunner;

/// Runs the full integrity scan over world and imported DBC tables, streaming
/// all findings into [IntegrityIssueStore] for database-backed pagination.
///
/// Missing `foxy.dbc_*` tables are skipped cleanly and recorded in
/// [IntegrityReport.skippedDbcTables].
final class IntegrityCheckUseCase {
  /// Rows fetched per page while scanning rule matches into the issue store.
  static const scanBatchSize = IntegrityScanReader.scanBatchSize;

  /// Number of issues buffered before flushing a batch insert to the store.
  static const writeBatchSize = IntegrityScanResults.writeBatchSize;

  /// Bound row decoding on the UI isolate before handing off the graph.
  static const cycleScanBatchSize = scanBatchSize;

  static const lootGroupChanceLimit = IntegrityScanRules.lootGroupChanceLimit;
  static const lootTables = IntegrityScanRules.lootTables;

  final ReferenceGraph graph;

  /// Returns the route key columns for a physical table.
  final List<String> Function(String table) routeKeyColumnsFor;

  /// Rules to run, in order.
  final List<IntegrityRuleId> rules;

  final IntegrityQueryRunner _query;
  final IntegrityIssueStore _issueStore;
  final String Function() _scanIdGenerator;

  IntegrityCheckUseCase({
    required this.graph,
    required this.routeKeyColumnsFor,
    IntegrityQueryRunner? query,
    IntegrityIssueStore? issueStore,
    String Function()? scanIdGenerator,
    List<IntegrityRuleId>? rules,
  }) : _query = query ?? _defaultQueryRunner,
       _issueStore = issueStore ?? IntegrityIssueRepository(),
       _scanIdGenerator = scanIdGenerator ?? _defaultScanId,
       rules = List.unmodifiable(rules ?? IntegrityRuleId.values);

  /// Runs all configured rules, persists every finding, and returns the report.
  Future<IntegrityReport> execute({
    FoxyTexts? texts,
    IntegrityCancelToken? cancelToken,
    void Function(IntegrityProgress progress)? onProgress,
  }) async {
    if (cancelToken?.isCancelled ?? false) {
      return const IntegrityReport(
        scanId: '',
        ruleResults: [],
        skippedDbcTables: [],
        scannedTableCount: 0,
        scannedRuleCount: 0,
        cancelled: true,
      );
    }

    void checkCancelled() {
      if (cancelToken?.isCancelled ?? false) throw const _IntegrityCancelled();
    }

    final scanId = _scanIdGenerator();
    final reader = IntegrityScanReader(
      runQuery: _query,
      routeKeyColumnsFor: routeKeyColumnsFor,
      checkCancelled: checkCancelled,
    );
    final results = IntegrityScanResults(
      texts: texts ?? FoxyTexts.chinese,
      scanId: scanId,
      issueStore: _issueStore,
      totalRules: rules.length,
      onProgress: onProgress,
      checkCancelled: checkCancelled,
    );
    final checks = IntegrityScanRules(graph, reader, results);
    try {
      await reader.loadMetadata(checks.requiredTables());
      for (final rule in rules) {
        checkCancelled();
        results.beginRule(rule);
        final skipped = await checks.runRule(rule);
        await results.completeRule(skipped: skipped);
      }
      checkCancelled();
      final report = results.buildReport();
      await _issueStore.storeReport(report);
      await _issueStore.purgeOtherScans(keepScanId: scanId);
      return report;
    } on _IntegrityCancelled {
      await results.discard();
      return results.buildReport(cancelled: true);
    } catch (_) {
      await results.discard();
      rethrow;
    }
  }

  /// Loads the latest persisted scan report for the active world database, or
  /// `null` if no scan has completed yet.
  Future<IntegrityReport?> loadLatestReport() {
    return _issueStore.loadLatestReport();
  }

  /// Queries a single database-backed page of persisted findings for [scanId].
  Future<IntegrityIssuePage> queryPage({
    required String scanId,
    IntegritySeverity? severity,
    String query = '',
    required int page,
    required int pageSize,
  }) {
    return _issueStore.queryPage(
      scanId: scanId,
      severity: severity,
      query: query,
      page: page,
      pageSize: pageSize,
    );
  }

  static Future<List<Map<String, Object?>>> _defaultQueryRunner(
    String sql,
    List<Object?> params,
  ) async {
    final rows = await Database.instance.laconic.select(sql, params);
    return rows.map((row) => row.toMap()).toList();
  }

  static String _defaultScanId() => const Uuid().v4();
}

final class _IntegrityCancelled implements Exception {
  const _IntegrityCancelled();
}
