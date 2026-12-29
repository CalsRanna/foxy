import 'dart:async';

import 'package:foxy/feature/integrity/model/integrity_models.dart';
import 'package:foxy/feature/integrity/use_case/integrity_check_use_case.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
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
  final errorMessage = signal<FoxyMessage?>(null);
  FoxyMessage? refreshFailure;
  final refreshError = signal<String?>(null);
  final query = signal('');
  final page = signal(1);
  final queryVersion = signal(0);
  final pagedIssues = signal<List<IntegrityIssue>>(const []);
  final filteredCount = signal(0);
  final loadingPage = signal(false);

  late final searchController = registerController(StringFieldController());

  IntegrityCancelToken? _cancelToken;
  IntegrityReport? _pendingReport;
  var _initialLoadAttempted = false;
  var _pageRequestId = 0;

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
    _invalidatePage();
    _cancelToken?.cancel();
    _cancelToken = null;
    disposeControllers();
  }

  /// Queries the active page from the database for the current [report] and
  /// filters. Out-of-order responses are discarded.
  Future<void> loadCurrentPage() => _loadPage();

  /// Loads the latest persisted scan report and its first page once on initial
  /// page entry. Failures (e.g. disconnected database) are ignored quietly so
  /// the page remains in its idle state until the user starts a scan.
  Future<void> loadLatest() async {
    if (isDisposed ||
        _initialLoadAttempted ||
        isScanning ||
        report.value != null) {
      return;
    }
    _initialLoadAttempted = true;
    await _loadPage(initial: true);
  }

  void reset() {
    if (isDisposed || isScanning) return;
    searchController.init('');
    query.value = '';
    page.value = 1;
    unawaited(loadCurrentPage());
  }

  void search() {
    if (isDisposed || isScanning) return;
    query.value = searchController.collect();
    page.value = 1;
    unawaited(loadCurrentPage());
  }

  void setPage(int value) {
    if (isDisposed || isScanning) return;
    final clamped = value.clamp(1, totalPages.value);
    if (page.value == clamped) return;
    page.value = clamped;
    unawaited(loadCurrentPage());
  }

  /// Starts a full scan; returns the new report on completion, or `null` when
  /// the scan was cancelled, failed, or already running.
  Future<IntegrityReport?> startScan({FoxyTexts? texts}) async {
    if (isDisposed || isScanning) return null;
    _initialLoadAttempted = true;
    _invalidatePage();
    final token = IntegrityCancelToken();
    _cancelToken = token;
    cancelling.value = false;
    errorMessage.value = null;
    progress.value = null;
    state.value = IntegrityScanState.scanning;
    try {
      final result = await _useCase.execute(
        texts: texts,
        cancelToken: token,
        onProgress: (value) {
          if (isDisposed || !identical(_cancelToken, token)) return;
          progress.value = value;
        },
      );
      if (isDisposed || !identical(_cancelToken, token)) return null;
      if (result.cancelled) return null;
      final firstPage = await _useCase.queryPage(
        scanId: result.scanId,
        page: 1,
        pageSize: pageSize,
      );
      if (isDisposed || !identical(_cancelToken, token)) return null;
      query.value = '';
      searchController.init('');
      refreshFailure = null;
      refreshError.value = null;
      _applyPage(result, firstPage);
      return result;
    } catch (error) {
      if (isDisposed || !identical(_cancelToken, token)) return null;
      errorMessage.value = FoxyExceptions.describe(error);
      return null;
    } finally {
      if (!isDisposed && identical(_cancelToken, token)) {
        _cancelToken = null;
        cancelling.value = false;
        progress.value = null;
        state.value = report.value == null
            ? IntegrityScanState.idle
            : IntegrityScanState.done;
      }
    }
  }

  void _applyPage(IntegrityReport snapshot, IntegrityIssuePage result) {
    report.value = snapshot;
    pagedIssues.value = result.items;
    filteredCount.value = result.totalCount;
    page.value = result.page;
    queryVersion.value++;
  }

  void _invalidatePage() {
    _pageRequestId++;
    _pendingReport = null;
    loadingPage.value = false;
  }

  Future<void> _loadPage({bool initial = false}) async {
    if (isDisposed || isScanning) return;
    // Before metadata arrives the initial read will use the latest filter.
    // After that, a new filter can supersede the first page immediately.
    final current = report.value ?? _pendingReport;
    if (!initial && current == null) return;
    final requestId = ++_pageRequestId;
    loadingPage.value = true;
    refreshFailure = null;
    refreshError.value = null;
    try {
      final snapshot = current ?? await _useCase.loadLatestReport();
      if (requestId != _pageRequestId || snapshot == null) return;
      // Retain metadata for retries until a page succeeds or a scan takes over.
      if (initial) _pendingReport = snapshot;
      final result = await _useCase.queryPage(
        scanId: snapshot.scanId,
        query: query.value,
        page: page.value,
        pageSize: pageSize,
      );
      if (requestId != _pageRequestId) return;
      _pendingReport = null;
      _applyPage(snapshot, result);
      state.value = IntegrityScanState.done;
    } catch (error) {
      if (requestId != _pageRequestId) return;
      if (!initial) {
        final failure = FoxyTexts.msg.integrity.integrityCheck.queryFailed(
          FoxyExceptions.describe(error),
        );
        refreshFailure = failure;
        refreshError.value = FoxyTexts.chinese.resolve(failure);
      }
      LoggerUtil.instance.w('Failed to load integrity issue page: $error');
    } finally {
      if (requestId == _pageRequestId) loadingPage.value = false;
    }
  }
}
