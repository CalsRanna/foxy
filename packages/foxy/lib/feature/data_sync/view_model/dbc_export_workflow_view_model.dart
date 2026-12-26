import 'package:foxy/feature/data_sync/model/dbc_sync_progress.dart';
import 'package:foxy/feature/data_sync/model/dbc_sync_summary.dart';
import 'package:foxy/feature/data_sync/use_case/export_dbc_use_case.dart';
import 'package:foxy/feature/data_sync/view_model/dbc_export_selection_mixin.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

class DbcExportWorkflowViewModel with DbcExportSelectionMixin {
  final ExportDbcUseCase _useCase;
  final ConfigUtil _configUtil;

  final loadingTables = signal(false);
  final errorMessage = signal<String?>(null);
  final outputDirectory = signal<String?>(null);
  final result = signal<DbcSyncResult?>(null);

  var _attemptToken = 0;

  DbcExportWorkflowViewModel({
    ExportDbcUseCase? useCase,
    ConfigUtil? configUtil,
  }) : _useCase = useCase ?? GetIt.instance.get<ExportDbcUseCase>(),
       _configUtil = configUtil ?? GetIt.instance.get<ConfigUtil>();

  bool get isRunning => _isActive || _useCase.isRunning;

  bool get _isActive =>
      status.value == WorkflowStatus.preparing ||
      status.value == WorkflowStatus.running ||
      status.value == WorkflowStatus.cancelling;

  Future<void> cancel() async {
    if (!_isActive && !_useCase.isRunning) return;
    status.value = WorkflowStatus.cancelling;
    await _useCase.cancel();
  }

  void dispose() {
    _attemptToken++;
  }

  Future<void> prepare() async {
    if (_isActive) return;
    final token = ++_attemptToken;
    loadingTables.value = true;
    items.value = const [];
    outputDirectory.value = null;
    status.value = WorkflowStatus.preparing;
    errorMessage.value = null;
    result.value = null;
    try {
      final config = await _configUtil.load();
      if (token != _attemptToken) return;
      final tables = await _useCase.loadTables();
      if (token != _attemptToken) return;
      final configuredPath = config['dbc_dir']?.toString().trim();
      outputDirectory.value = configuredPath == null || configuredPath.isEmpty
          ? null
          : configuredPath;
      setTables(tables);
      status.value = WorkflowStatus.idle;
    } catch (error) {
      if (token != _attemptToken) return;
      errorMessage.value = '读取 DBC 表统计失败：${FoxyExceptions.message(error)}';
      status.value = WorkflowStatus.failed;
      rethrow;
    } finally {
      if (token == _attemptToken) {
        loadingTables.value = false;
      }
    }
  }

  void reset() {
    if (_isActive || _useCase.isRunning) return;
    _attemptToken++;
    status.value = WorkflowStatus.idle;
    progress.value = null;
    progressLabel.value = '';
    progressDetail.value = '';
    errorMessage.value = null;
    result.value = null;
  }

  Future<void> retry() async {
    errorMessage.value = null;
    await start();
  }

  void setOutputDirectory(String value) {
    final trimmed = value.trim();
    outputDirectory.value = trimmed.isEmpty ? null : trimmed;
  }

  Future<void> start() async {
    if (_isActive || _useCase.isRunning) return;
    errorMessage.value = null;
    final selected = selectedExportableItems;
    final directory = outputDirectory.value?.trim();
    if (selected.isEmpty) {
      final error = ValidationException(
        'select at least one DBC table to export',
      );
      errorMessage.value = FoxyExceptions.message(error);
      status.value = WorkflowStatus.failed;
      throw error;
    }
    if (directory == null || directory.isEmpty) {
      final error = ValidationException(
        'select the DBC output directory first',
      );
      errorMessage.value = FoxyExceptions.message(error);
      status.value = WorkflowStatus.failed;
      throw error;
    }

    final token = ++_attemptToken;
    status.value = WorkflowStatus.preparing;
    progress.value = 0;
    progressLabel.value = '准备导出';
    progressDetail.value = '';
    result.value = null;
    try {
      final nextResult = await _useCase.execute(
        ExportDbcInput(
          definitions: selected.map((item) => item.definition).toList(),
          outputDirectory: directory,
          onProgress: (event) {
            if (token == _attemptToken) applyProgress(event);
          },
        ),
      );
      if (token != _attemptToken) return;
      result.value = nextResult;
      progress.value = null;
      progressLabel.value = '';
      progressDetail.value = '';
      if (nextResult.cancelled) {
        status.value = WorkflowStatus.cancelled;
      } else if (nextResult.success) {
        status.value = WorkflowStatus.succeeded;
      } else {
        errorMessage.value = DbcSyncSummary.dbcSyncFailureSummary(
          nextResult,
          '导出',
        );
        status.value = WorkflowStatus.failed;
      }
    } catch (error) {
      if (token != _attemptToken) return;
      progress.value = null;
      progressLabel.value = '';
      progressDetail.value = '';
      errorMessage.value = '导出出错：${FoxyExceptions.message(error)}';
      status.value = WorkflowStatus.failed;
      rethrow;
    }
  }
}
