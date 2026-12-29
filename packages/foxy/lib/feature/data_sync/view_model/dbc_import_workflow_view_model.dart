import 'package:foxy/feature/data_sync/model/dbc_sync_progress.dart';
import 'package:foxy/feature/data_sync/model/dbc_sync_summary.dart';
import 'package:foxy/feature/data_sync/use_case/import_dbc_use_case.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

class DbcImportWorkflowViewModel {
  final ImportDbcUseCase _useCase;

  final ConfigUtil _configUtil;
  final status = signal(WorkflowStatus.idle);

  final progress = signal<double?>(null);
  final progressLabel = signal('');
  final progressDetail = signal('');
  DbcSyncCount? _lastCount;
  FoxyMessage? _statusText;
  final errorMessage = signal<FoxyMessage?>(null);

  FoxyMessage? _failure;

  final path = signal<String?>(null);

  final result = signal<DbcSyncResult?>(null);
  final tableCheckResults = signal<List<DbcTableCheckResult>>([]);

  var _attemptToken = 0;

  DbcImportWorkflowViewModel({
    ImportDbcUseCase? useCase,
    ConfigUtil? configUtil,
  }) : _useCase = useCase ?? GetIt.instance.get<ImportDbcUseCase>(),
       _configUtil = configUtil ?? GetIt.instance.get<ConfigUtil>();

  List<DbcTableCheckResult> get blockingTableChecks => tableCheckResults.value
      .where(
        (result) =>
            result.state == DbcTableState.error ||
            result.state == DbcTableState.incompatible,
      )
      .toList();
  FoxyMessage? get failure => errorMessage.value == null ? null : _failure;
  bool get isRunning => _isActive || _useCase.isRunning;
  bool get tablesReady =>
      tableCheckResults.value.isNotEmpty &&
      tableCheckResults.value.every(
        (result) => result.state == DbcTableState.ready,
      );

  bool get _isActive =>
      status.value == WorkflowStatus.preparing ||
      status.value == WorkflowStatus.running ||
      status.value == WorkflowStatus.cancelling;

  Future<void> cancel() async {
    if (!_isActive && !_useCase.isRunning) return;
    status.value = WorkflowStatus.cancelling;
    await _useCase.cancel();
  }

  Future<void> checkTables() async {
    if (_isActive) return;
    final token = ++_attemptToken;
    status.value = WorkflowStatus.preparing;
    _failure = null;
    errorMessage.value = null;
    try {
      final checks = await _useCase.checkTables();
      if (token != _attemptToken) return;
      tableCheckResults.value = List.unmodifiable(checks);
      final blocking = blockingTableChecks;
      if (blocking.isNotEmpty) {
        _fail(blockingFailure(blocking));
        status.value = WorkflowStatus.failed;
      } else {
        status.value = WorkflowStatus.idle;
      }
    } catch (error) {
      if (token != _attemptToken) return;
      _fail(
        FoxyTexts.msg.sync.dbcImportWorkflow.checkTables(
          FoxyExceptions.describe(error),
        ),
      );
      status.value = WorkflowStatus.failed;
    }
  }

  void dispose() {
    _attemptToken++;
  }

  Future<void> prepare() async {
    if (_isActive) return;
    final token = ++_attemptToken;
    status.value = WorkflowStatus.preparing;
    _failure = null;
    errorMessage.value = null;
    try {
      final config = await _configUtil.load();
      if (token != _attemptToken) return;
      final configuredPath = config['dbc_dir']?.toString().trim();
      path.value = configuredPath == null || configuredPath.isEmpty
          ? null
          : configuredPath;
      status.value = WorkflowStatus.idle;
    } catch (error) {
      if (token != _attemptToken) return;
      _fail(
        FoxyTexts.msg.sync.dbcImportWorkflow.failedToLoadDbcConfiguration(
          FoxyExceptions.describe(error),
        ),
      );
      status.value = WorkflowStatus.failed;
      rethrow;
    }
  }

  String progressText(FoxyTexts texts) {
    final detail = progressDetail.value;
    final event = _lastCount;
    if (event == null || detail.isEmpty) return detail;
    return _formatCount(event, texts);
  }

  String progressTitle(FoxyTexts texts) {
    final current = progressLabel.value;
    final message = _statusText;
    if (message != null && current == FoxyTexts.chinese.resolve(message)) {
      return texts.resolve(message);
    }
    return current;
  }

  void reset() {
    if (_isActive || _useCase.isRunning) return;
    _attemptToken++;
    status.value = WorkflowStatus.idle;
    progress.value = null;
    progressLabel.value = '';
    progressDetail.value = '';
    _failure = null;
    errorMessage.value = null;
    result.value = null;
  }

  Future<void> retry() async {
    _failure = null;
    errorMessage.value = null;
    await start();
  }

  void setPath(String value) {
    final trimmed = value.trim();
    path.value = trimmed.isEmpty ? null : trimmed;
  }

  Future<void> start() async {
    if (_isActive || _useCase.isRunning) return;
    _failure = null;
    errorMessage.value = null;
    final directory = path.value?.trim();
    if (directory == null || directory.isEmpty) {
      final error = ValidationException('select the DBC file directory first');
      _fail(FoxyExceptions.describe(error));
      status.value = WorkflowStatus.failed;
      throw error;
    }

    final token = ++_attemptToken;
    status.value = WorkflowStatus.preparing;
    progress.value = 0;
    _setProgressMessage(
      FoxyMsg.metadataDbcImportWorkflowViewModelReadyForImport,
    );
    progressDetail.value = '';
    result.value = null;
    try {
      final nextResult = await _useCase.execute(
        ImportDbcInput(
          directory: directory,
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
        status.value = WorkflowStatus.succeeded;
      } else {
        _fail(
          DbcSyncSummary.dbcSyncFailureSummary(
            nextResult,
            FoxyMsg.metadataDbcImportWorkflowViewModelImport,
          ),
        );
        status.value = WorkflowStatus.failed;
      }
    } catch (error) {
      if (token != _attemptToken) return;
      progress.value = null;
      progressLabel.value = '';
      progressDetail.value = '';
      _fail(
        FoxyTexts.msg.sync.dbcImportWorkflow.importError(
          FoxyExceptions.describe(error),
        ),
      );
      status.value = WorkflowStatus.failed;
      rethrow;
    }
  }

  void _applyProgress(int token, DbcSyncProgress event) {
    if (token != _attemptToken) return;
    status.value = WorkflowStatus.running;
    switch (event) {
      case DbcSyncStatus(:final message, :final statusText):
        _statusText = statusText;
        progressLabel.value = message;
      case final DbcSyncCount count:
        _statusText = null;
        _lastCount = count;
        final completedFiles = count.completedFiles;
        final totalFiles = count.totalFiles;
        progress.value = totalFiles > 0 ? completedFiles / totalFiles : null;
        progressLabel.value = count.fileName;
        progressDetail.value = _formatCount(count, FoxyTexts.chinese);
      case DbcSyncResult():
        break;
    }
  }

  void _fail(FoxyMessage failure) {
    _failure = failure;
    errorMessage.value = failure;
  }

  String _formatCount(DbcSyncCount event, FoxyTexts texts) {
    final rowText = event.totalRows == null
        ? texts.sync.dbcImportWorkflow.okay('${event.processedRows}')
        : texts.sync.dbcImportWorkflow.line(
            processedRows: '${event.processedRows}',
            totalRows: '${event.totalRows}',
          );
    return texts.sync.dbcImportWorkflow.applyProgress(
      completedFiles: '${event.completedFiles}',
      totalFiles: '${event.totalFiles}',
      rowText: rowText,
    );
  }

  void _setProgressMessage(FoxyMessage message) {
    _statusText = message;
    progressLabel.value = FoxyTexts.chinese.resolve(message);
  }

  static FoxyMessage blockingFailure(List<DbcTableCheckResult> blocking) {
    const msg = FoxyTexts.msg;
    final summary = msg.sync.dbcSyncSummary;
    final hasIncompatible = blocking.any(
      (result) => result.state == DbcTableState.incompatible,
    );
    final title = hasIncompatible
        ? FoxyMsg
              .metadataDbcImportWorkflowViewModelDbcTableStructureIsIncompatible
        : FoxyMsg.metadataDbcImportWorkflowViewModelDbcTableCheckFailed;
    final details = blocking.take(5).map((result) {
      final message = result.message;
      if (message == null || message.isEmpty) {
        return msg.errors.detail('${result.tableName} (${result.state.name})');
      }
      return summary.sourceError(
        source: result.tableName,
        failure: result.failure ?? msg.errors.detail(message),
      );
    });
    final text = details.fold(
      title,
      (first, second) => summary.join(first: first, second: second),
    );
    if (blocking.length <= 5) return text;
    return summary.label(
      top: text,
      value: msg.sync.dbcImportWorkflow.waitTable('${blocking.length}'),
    );
  }

  static String formatBlockingMessage(List<DbcTableCheckResult> blocking) =>
      FoxyTexts.chinese.resolve(blockingFailure(blocking));
}
