import 'dart:async';

import 'package:foxy/feature/integrity/model/integrity_models.dart';
import 'package:foxy/feature/integrity/use_case/integrity_check_use_case.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

/// State for the data integrity check page: scan lifecycle, latest report and
/// client-side result filters.
class IntegrityCheckViewModel with FieldControllerMixin {
  final IntegrityCheckUseCase _useCase;

  final state = signal(IntegrityScanState.idle);
  final cancelling = signal(false);
  final report = signal<IntegrityReport?>(null);
  final progress = signal<IntegrityProgress?>(null);
  final errorMessage = signal<String?>(null);
  final severityFilter = signal<IntegritySeverity?>(null);
  final ruleFilter = signal<IntegrityRuleId?>(null);
  final query = signal('');
  final queryVersion = signal(0);

  late final searchController = registerController(StringFieldController());

  IntegrityCancelToken? _cancelToken;
  var _disposed = false;

  late final issues = computed(
    () => report.value?.issues ?? const <IntegrityIssue>[],
  );

  late final errorCount = computed(
    () => issues.value
        .where((issue) => issue.severity == IntegritySeverity.error)
        .length,
  );

  late final warningCount = computed(
    () => issues.value
        .where((issue) => issue.severity == IntegritySeverity.warning)
        .length,
  );

  late final skippedDbcTables = computed(
    () => report.value?.skippedDbcTables ?? const <IntegritySkippedDbc>[],
  );

  late final filteredIssues = computed(() {
    final severity = severityFilter.value;
    final rule = ruleFilter.value;
    final text = query.value.trim().toLowerCase();
    return issues.value
        .where(
          (issue) =>
              (severity == null || issue.severity == severity) &&
              (rule == null || issue.rule == rule) &&
              (text.isEmpty || _matches(issue, text)),
        )
        .toList();
  });

  late final filteredCount = computed(() => filteredIssues.value.length);

  IntegrityCheckViewModel({IntegrityCheckUseCase? useCase})
    : _useCase = useCase ?? GetIt.instance.get<IntegrityCheckUseCase>();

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

  void setQuery(String value) {
    if (query.value == value) return;
    query.value = value;
    queryVersion.value++;
  }

  void setRule(IntegrityRuleId? value) {
    if (ruleFilter.value == value) return;
    ruleFilter.value = value;
    queryVersion.value++;
  }

  void setSeverity(IntegritySeverity? value) {
    if (severityFilter.value == value) return;
    severityFilter.value = value;
    queryVersion.value++;
  }

  /// Starts a full scan; returns the new report on completion, or `null` when
  /// the scan was cancelled, failed, or already running.
  Future<IntegrityReport?> startScan() async {
    if (state.value == IntegrityScanState.scanning) return null;
    final token = IntegrityCancelToken();
    _cancelToken = token;
    cancelling.value = false;
    errorMessage.value = null;
    progress.value = null;
    severityFilter.value = null;
    ruleFilter.value = null;
    query.value = '';
    searchController.init('');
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
      report.value = result;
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

  static bool _matches(IntegrityIssue issue, String text) {
    return issue.rule.label.toLowerCase().contains(text) ||
        issue.tableLabel.toLowerCase().contains(text) ||
        issue.table.toLowerCase().contains(text) ||
        issue.recordKey.toLowerCase().contains(text) ||
        issue.reason.toLowerCase().contains(text);
  }
}
