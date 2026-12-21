import 'dart:async';

import 'package:foxy/feature/integrity/model/integrity_models.dart';
import 'package:foxy/feature/integrity/use_case/integrity_check_use_case.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

/// State for the data integrity check page: scan lifecycle, latest persisted
/// report, and database-backed filters and pagination.
class IntegrityCheckViewModel with FieldControllerMixin {
  static const defaultPageSize = 50;

  final IntegrityCheckUseCase _useCase;
  final int pageSize;

  final state = signal(IntegrityScanState.idle);
  final cancelling = signal(false);
  final report = signal<IntegrityReport?>(null);
  final progress = signal<IntegrityProgress?>(null);
  final errorMessage = signal<String?>(null);
  final severityFilter = signal<IntegritySeverity?>(null);
  final query = signal('');
  final page = signal(1);
  final queryVersion = signal(0);
  final pagedIssues = signal<List<IntegrityIssue>>(const []);
  final filteredCount = signal(0);
  final loadingPage = signal(false);

  late final searchController = registerController(StringFieldController());

  IntegrityCancelToken? _cancelToken;
  var _disposed = false;
  var _initialLoadAttempted = false;
  var _pageRequestId = 0;

  late final skippedDbcTables = computed(
    () => report.value?.skippedDbcTables ?? const <IntegritySkippedDbc>[],
  );

  late final totalPages = computed(() {
    final total = filteredCount.value;
    if (total <= 0) return 1;
    return (total + pageSize - 1) ~/ pageSize;
  });

  late final currentPage = computed(
    () => page.value.clamp(1, totalPages.value),
  );

  IntegrityCheckViewModel({
    IntegrityCheckUseCase? useCase,
    int pageSize = defaultPageSize,
  }) : _useCase = useCase ?? GetIt.instance.get<IntegrityCheckUseCase>(),
       pageSize = pageSize < 1 ? 1 : pageSize;

  bool get isScanning => state.value == IntegrityScanState.scanning;

  int get totalRuleCount => _useCase.rules.length;

  void cancelScan() {
    if (!isScanning || cancelling.value) return;
    cancelling.value = true;
    _cancelToken?.cancel();
  }

  void dispose() {
    _disposed = true;
    _cancelToken?.cancel();
    _cancelToken = null;
    disposeControllers();
  }

  /// Queries the active page from the database for the current [report] and
  /// filters. Out-of-order responses are discarded.
  Future<void> loadCurrentPage() async {
    final scanId = report.value?.scanId ?? '';
    if (scanId.isEmpty) {
      pagedIssues.value = const [];
      filteredCount.value = 0;
      loadingPage.value = false;
      return;
    }
    final requestId = ++_pageRequestId;
    loadingPage.value = true;
    try {
      final result = await _useCase.queryPage(
        scanId: scanId,
        severity: severityFilter.value,
        query: query.value,
        page: page.value,
        pageSize: pageSize,
      );
      if (_disposed || requestId != _pageRequestId) return;
      pagedIssues.value = result.items;
      filteredCount.value = result.totalCount;
      page.value = result.page;
      loadingPage.value = false;
      queryVersion.value++;
    } catch (error) {
      if (_disposed || requestId != _pageRequestId) return;
      loadingPage.value = false;
      LoggerUtil.instance.w('Failed to load integrity issue page: $error');
    }
  }

  /// Loads the latest persisted scan report and its first page once on initial
  /// page entry. Failures (e.g. disconnected database) are ignored quietly so
  /// the page remains in its idle state until the user starts a scan.
  Future<void> loadLatest() async {
    if (_disposed || _initialLoadAttempted || isScanning || report.value != null) {
      return;
    }
    _initialLoadAttempted = true;
    final requestId = ++_pageRequestId;
    try {
      final latest = await _useCase.loadLatestReport();
      if (_disposed || requestId != _pageRequestId || isScanning) return;
      if (latest == null) return;
      final firstPage = await _useCase.queryPage(
        scanId: latest.scanId,
        page: 1,
        pageSize: pageSize,
      );
      if (_disposed || requestId != _pageRequestId || isScanning) return;
      severityFilter.value = null;
      query.value = '';
      page.value = firstPage.page;
      searchController.init('');
      report.value = latest;
      pagedIssues.value = firstPage.items;
      filteredCount.value = firstPage.totalCount;
      loadingPage.value = false;
      state.value = IntegrityScanState.done;
      queryVersion.value++;
    } catch (error) {
      LoggerUtil.instance.w('Failed to load latest integrity report: $error');
    }
  }

  void setPage(int value) {
    final clamped = value.clamp(1, totalPages.value);
    if (page.value == clamped) return;
    page.value = clamped;
    unawaited(loadCurrentPage());
  }

  void setQuery(String value) {
    if (query.value == value) return;
    query.value = value;
    page.value = 1;
    unawaited(loadCurrentPage());
  }

  void setSeverity(IntegritySeverity? value) {
    if (severityFilter.value == value) return;
    severityFilter.value = value;
    page.value = 1;
    unawaited(loadCurrentPage());
  }

  /// Starts a full scan; returns the new report on completion, or `null` when
  /// the scan was cancelled, failed, or already running.
  Future<IntegrityReport?> startScan() async {
    if (state.value == IntegrityScanState.scanning) return null;
    _initialLoadAttempted = true;
    final token = IntegrityCancelToken();
    _cancelToken = token;
    cancelling.value = false;
    errorMessage.value = null;
    progress.value = null;
    state.value = IntegrityScanState.scanning;
    try {
      final result = await _useCase.execute(
        cancelToken: token,
        onProgress: (value) {
          if (_disposed || !identical(_cancelToken, token)) return;
          progress.value = value;
        },
      );
      if (_disposed || !identical(_cancelToken, token)) return null;
      _cancelToken = null;
      cancelling.value = false;
      progress.value = null;
      if (result.cancelled) {
        state.value = report.value == null
            ? IntegrityScanState.idle
            : IntegrityScanState.done;
        return null;
      }
      final requestId = ++_pageRequestId;
      final firstPage = await _useCase.queryPage(
        scanId: result.scanId,
        page: 1,
        pageSize: pageSize,
      );
      if (_disposed || requestId != _pageRequestId) return null;
      severityFilter.value = null;
      query.value = '';
      page.value = firstPage.page;
      searchController.init('');
      report.value = result;
      pagedIssues.value = firstPage.items;
      filteredCount.value = firstPage.totalCount;
      loadingPage.value = false;
      state.value = IntegrityScanState.done;
      queryVersion.value++;
      return result;
    } catch (error) {
      if (_disposed || !identical(_cancelToken, token)) return null;
      _cancelToken = null;
      cancelling.value = false;
      progress.value = null;
      state.value = report.value == null
          ? IntegrityScanState.idle
          : IntegrityScanState.done;
      errorMessage.value = FoxyExceptions.message(error);
      return null;
    }
  }
}
