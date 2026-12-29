import 'package:foxy/feature/integrity/model/integrity_models.dart';
import 'package:foxy/feature/integrity/repository/integrity_issue_repository.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

/// In-memory [IntegrityIssueStore] for unit and widget tests.
final class InMemoryIntegrityIssueStore implements IntegrityIssueStore {
  final issuesByScan = <String, List<IntegrityIssue>>{};
  final reportsByScan = <String, IntegrityReport>{};
  final deletedScans = <String>[];
  final purgedKeepIds = <String>[];
  final queryCalls =
      <
        ({
          String scanId,
          IntegritySeverity? severity,
          String query,
          int page,
          int pageSize,
        })
      >[];

  String? latestScanId;
  Future<void>? reportGate;
  Future<void>? pageGate;
  Object? queryError;

  @override
  Future<void> deleteScan(String scanId) async {
    deletedScans.add(scanId);
    issuesByScan.remove(scanId);
    reportsByScan.remove(scanId);
    if (latestScanId == scanId) {
      latestScanId = reportsByScan.keys.isEmpty
          ? null
          : reportsByScan.keys.last;
    }
  }

  @override
  Future<void> insertBatch({
    required String scanId,
    required List<IntegrityIssue> issues,
  }) async {
    if (issues.isEmpty) return;
    (issuesByScan[scanId] ??= <IntegrityIssue>[]).addAll(issues);
  }

  List<IntegrityIssue> issuesFor(String scanId) =>
      List.unmodifiable(issuesByScan[scanId] ?? const <IntegrityIssue>[]);

  @override
  Future<IntegrityReport?> loadLatestReport() async {
    final id = latestScanId;
    final report = reportsByScan[id];
    if (reportGate != null) await reportGate;
    return report;
  }

  @override
  Future<void> purgeOtherScans({required String keepScanId}) async {
    purgedKeepIds.add(keepScanId);
    issuesByScan.removeWhere((key, _) => key != keepScanId);
    reportsByScan.removeWhere((key, _) => key != keepScanId);
    latestScanId = reportsByScan.containsKey(keepScanId) ? keepScanId : null;
  }

  @override
  Future<IntegrityIssuePage> queryPage({
    required String scanId,
    IntegritySeverity? severity,
    String query = '',
    required int page,
    required int pageSize,
  }) async {
    if (queryError != null) throw queryError!;
    final effectivePageSize = pageSize < 1 ? 1 : pageSize;
    queryCalls.add((
      scanId: scanId,
      severity: severity,
      query: query,
      page: page,
      pageSize: effectivePageSize,
    ));
    if (pageGate != null) await pageGate;
    final all = issuesByScan[scanId] ?? const <IntegrityIssue>[];
    final text = query.trim().toLowerCase();
    final matched = [
      for (final issue in all)
        if ((severity == null || issue.severity == severity) &&
            (text.isEmpty || _matches(issue, text)))
          issue,
    ];
    final filtered = [
      ...matched.where((issue) => issue.severity == IntegritySeverity.error),
      ...matched.where((issue) => issue.severity != IntegritySeverity.error),
    ];
    final total = filtered.length;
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
    final start = (clampedPage - 1) * effectivePageSize;
    final end = (start + effectivePageSize).clamp(start, total);
    return IntegrityIssuePage(
      items: List.unmodifiable(filtered.sublist(start, end)),
      totalCount: total,
      page: clampedPage,
      pageSize: effectivePageSize,
    );
  }

  @override
  Future<void> storeReport(IntegrityReport report) async {
    reportsByScan[report.scanId] = report;
    latestScanId = report.scanId;
  }

  static bool _matches(IntegrityIssue issue, String text) {
    return FoxyTexts.chinese
            .resolve(issue.rule.label)
            .toLowerCase()
            .contains(text) ||
        issue.tableLabel.toLowerCase().contains(text) ||
        issue.table.toLowerCase().contains(text) ||
        issue.recordKey.toLowerCase().contains(text) ||
        issue.reason.toLowerCase().contains(text);
  }
}
