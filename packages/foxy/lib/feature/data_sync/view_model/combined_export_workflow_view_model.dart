import 'package:foxy/feature/data_sync/model/dbc_export_item.dart';
import 'package:foxy/feature/data_sync/model/dbc_sync_progress.dart';
import 'package:foxy/feature/data_sync/model/dbc_sync_summary.dart';
import 'package:foxy/feature/data_sync/use_case/combined_export_use_case.dart';
import 'package:foxy/feature/data_sync/view_model/mpq_export_workflow_view_model.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';
import 'package:path/path.dart' as p;
import 'package:signals/signals.dart';

class CombinedExportWorkflowViewModel {
  final CombinedExportUseCase _useCase;
  final ConfigUtil _configUtil;

  final status = signal(WorkflowStatus.idle);
  final loadingTables = signal(false);
  final progress = signal<double?>(null);
  final progressLabel = signal('');
  final progressDetail = signal('');
  final errorMessage = signal<String?>(null);
  final items = signal<List<DbcExportItem>>([]);
  final dbcOutputDirectory = signal<String?>(null);
  final mpqOutputDirectory = signal<String?>(null);
  final fileName = signal(MpqExportWorkflowViewModel.defaultPatchFileName);
  final result = signal<DbcSyncResult?>(null);

  var _attemptToken = 0;

  CombinedExportWorkflowViewModel({
    CombinedExportUseCase? useCase,
    ConfigUtil? configUtil,
  }) : _useCase = useCase ?? GetIt.instance.get<CombinedExportUseCase>(),
       _configUtil = configUtil ?? GetIt.instance.get<ConfigUtil>();

  bool get allSelectableSelected {
    final selectable = selectableItems;
    return selectable.isNotEmpty && selectable.every((item) => item.selected);
  }

  int get countFailureCount =>
      items.value.where((item) => item.countFailed).length;

  bool get isRunning => _isActive || _useCase.isRunning;

  List<DbcExportItem> get selectableItems =>
      items.value.where((item) => item.canSelect).toList();

  List<DbcExportItem> get selectedExportableItems =>
      items.value.where((item) => item.selected && item.canSelect).toList();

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
    status.value = WorkflowStatus.preparing;
    errorMessage.value = null;
    result.value = null;
    try {
      final config = await _configUtil.load();
      if (token != _attemptToken) return;
      final configuredDbcPath = config['dbc_dir']?.toString().trim();
      dbcOutputDirectory.value =
          configuredDbcPath == null || configuredDbcPath.isEmpty
          ? null
          : configuredDbcPath;
      final configuredMpqPath = config['mpq_dir']?.toString().trim();
      mpqOutputDirectory.value =
          configuredMpqPath == null || configuredMpqPath.isEmpty
          ? null
          : configuredMpqPath;
      final configuredFileName =
          config[MpqExportWorkflowViewModel.fileNameConfigKey]
              ?.toString()
              .trim();
      fileName.value = configuredFileName == null || configuredFileName.isEmpty
          ? MpqExportWorkflowViewModel.defaultPatchFileName
          : configuredFileName;
      final tables = await _useCase.loadTables();
      if (token != _attemptToken) return;
      items.value = [
        for (final table in tables)
          DbcExportItem(
            definition: table.definition,
            recordCount: table.recordCount,
            countError: switch (table.countError) {
              final error? => FoxyExceptions.message(error),
              null => null,
            },
            selected: table.countError == null,
          ),
      ];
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

  void setAllSelectableSelected(bool selected) {
    items.value = [
      for (final item in items.value)
        item.copyWith(selected: item.canSelect && selected),
    ];
  }

  void setDbcOutputDirectory(String value) {
    final trimmed = value.trim();
    dbcOutputDirectory.value = trimmed.isEmpty ? null : trimmed;
  }

  void setFileName(String value) {
    final trimmed = value.trim();
    fileName.value = trimmed.isEmpty
        ? MpqExportWorkflowViewModel.defaultPatchFileName
        : trimmed;
  }

  void setItemSelected(String tableName, bool selected) {
    final nextItems = [...items.value];
    final index = nextItems.indexWhere((item) => item.tableName == tableName);
    if (index == -1 || !nextItems[index].canSelect) return;
    nextItems[index] = nextItems[index].copyWith(selected: selected);
    items.value = nextItems;
  }

  void setMpqOutputDirectory(String value) {
    final trimmed = value.trim();
    mpqOutputDirectory.value = trimmed.isEmpty ? null : trimmed;
  }

  Future<void> start() async {
    if (_isActive || _useCase.isRunning) return;
    errorMessage.value = null;
    final selected = selectedExportableItems;
    final dbcDirectory = dbcOutputDirectory.value?.trim();
    final mpqDirectory = mpqOutputDirectory.value?.trim();
    final name = fileName.value.trim();
    if (selected.isEmpty) {
      final error = ValidationException(
        'select at least one DBC table to export',
      );
      errorMessage.value = FoxyExceptions.message(error);
      status.value = WorkflowStatus.failed;
      throw error;
    }
    if (dbcDirectory == null || dbcDirectory.isEmpty) {
      final error = ValidationException(
        'select the DBC output directory first',
      );
      errorMessage.value = FoxyExceptions.message(error);
      status.value = WorkflowStatus.failed;
      throw error;
    }
    if (mpqDirectory == null || mpqDirectory.isEmpty) {
      final error = ValidationException(
        'select the MPQ output directory first',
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
        CombinedExportInput(
          definitions: selected.map((item) => item.definition).toList(),
          dbcOutputDirectory: dbcDirectory,
          mpqFilePath: p.join(mpqDirectory, name),
          onProgress: (event) => _applyProgress(token, event),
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
        await _persistFileName(name);
        if (token != _attemptToken) return;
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

  void _applyProgress(int token, DbcSyncProgress event) {
    if (token != _attemptToken) return;
    status.value = WorkflowStatus.running;
    switch (event) {
      case DbcSyncStatus(:final message):
        progressLabel.value = message;
      case DbcSyncCount(
        :final fileName,
        :final completedFiles,
        :final totalFiles,
        :final processedRows,
      ):
        progress.value = totalFiles > 0 ? completedFiles / totalFiles : null;
        progressLabel.value = fileName;
        final rowText = processedRows > 0 ? '，$processedRows 行' : '';
        progressDetail.value = '已处理 $completedFiles / $totalFiles 个文件$rowText';
      case DbcSyncResult():
        break;
    }
  }

  /// Remembers the file name for the next export; failures are ignored since
  /// this is a convenience only and must not affect the export result.
  Future<void> _persistFileName(String name) async {
    try {
      await _configUtil.update({
        MpqExportWorkflowViewModel.fileNameConfigKey: name,
      });
    } catch (_) {
      // Best-effort: the export already succeeded.
    }
  }
}
