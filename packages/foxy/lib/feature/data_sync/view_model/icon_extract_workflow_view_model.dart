import 'package:flutter/painting.dart';
import 'package:foxy/feature/data_sync/model/dbc_sync_summary.dart';
import 'package:foxy/feature/data_sync/use_case/extract_game_icons_use_case.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/asset.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

class IconExtractWorkflowViewModel {
  final ExtractGameIconsUseCase _useCase;
  final ConfigUtil _configUtil;

  final status = signal(WorkflowStatus.idle);
  final progress = signal<double?>(null);
  final progressLabel = signal('');
  final progressDetail = signal('');
  GameIconExtractCount? _lastCount;
  FoxyMessage? _statusText;
  final errorMessage = signal<FoxyMessage?>(null);

  FoxyMessage? _failure;

  final path = signal<String?>(null);

  final result = signal<GameIconExtractResult?>(null);
  var _attemptToken = 0;

  IconExtractWorkflowViewModel({
    ExtractGameIconsUseCase? useCase,
    ConfigUtil? configUtil,
  }) : _useCase = useCase ?? GetIt.instance.get<ExtractGameIconsUseCase>(),
       _configUtil = configUtil ?? GetIt.instance.get<ConfigUtil>();

  FoxyMessage? get failure => errorMessage.value == null ? null : _failure;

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
    status.value = WorkflowStatus.preparing;
    _failure = null;
    errorMessage.value = null;
    try {
      final config = await _configUtil.load();
      if (token != _attemptToken) return;
      final configuredPath = config['client_dir']?.toString().trim();
      path.value = configuredPath == null || configuredPath.isEmpty
          ? null
          : configuredPath;
      status.value = WorkflowStatus.idle;
    } catch (error) {
      if (token != _attemptToken) return;
      _fail(
        FoxyTexts.msg.sync.iconExtractWorkflow.failedToLoadClientConfiguration(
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
      final error = ValidationException('select the client directory first');
      _fail(FoxyExceptions.describe(error));
      status.value = WorkflowStatus.failed;
      throw error;
    }

    final token = ++_attemptToken;
    status.value = WorkflowStatus.preparing;
    progress.value = 0;
    _setProgressMessage(
      FoxyMsg.metadataIconExtractWorkflowViewModelReadyForExtraction,
    );
    progressDetail.value = '';
    result.value = null;
    try {
      final nextResult = await _useCase.execute(
        ExtractGameIconsInput(
          clientDir: directory,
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
        // The extraction rewrote the icon set on disk, so the decoded
        // textures built from the previous state are stale: drop them so
        // the new files show up immediately without an app restart.
        // ImageCache.clear() only drops keep-alive entries; icons still on
        // screen (live) are untouched. (Kept here, not in the use case:
        // invalidating the render cache is an orchestration concern of the
        // workflow, while the use case only manages files.)
        PaintingBinding.instance.imageCache.clear();
        status.value = WorkflowStatus.succeeded;
      } else {
        _fail(DbcSyncSummary.iconExtractionFailureSummary(nextResult));
        status.value = WorkflowStatus.failed;
      }
    } catch (error) {
      if (token != _attemptToken) return;
      progress.value = null;
      progressLabel.value = '';
      progressDetail.value = '';
      _fail(
        FoxyTexts.msg.sync.iconExtractWorkflow.errorExtracting(
          FoxyExceptions.describe(error),
        ),
      );
      status.value = WorkflowStatus.failed;
      rethrow;
    }
  }

  void _applyProgress(int token, GameIconExtractProgress event) {
    if (token != _attemptToken) return;
    status.value = WorkflowStatus.running;
    switch (event) {
      case GameIconExtractStatus(:final message, :final status):
        _statusText = status;
        progressLabel.value = message;
      case final GameIconExtractCount count:
        _statusText = null;
        _lastCount = count;
        final completed = count.completed;
        final total = count.total;
        progress.value = total > 0 ? completed / total : null;
        progressLabel.value = count.fileName;
        progressDetail.value = _formatCount(count, FoxyTexts.chinese);
      case GameIconExtractResult():
        break;
    }
  }

  void _fail(FoxyMessage failure) {
    _failure = failure;
    errorMessage.value = failure;
  }

  String _formatCount(GameIconExtractCount event, FoxyTexts texts) {
    return texts.sync.iconExtractWorkflow.applyProgress(
      completed: '${event.completed}',
      total: '${event.total}',
    );
  }

  void _setProgressMessage(FoxyMessage message) {
    _statusText = message;
    progressLabel.value = FoxyTexts.chinese.resolve(message);
  }
}
