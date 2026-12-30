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
  final progressMessage = signal<FoxyMessage?>(null);
  final progressCount = signal<GameIconExtractCount?>(null);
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
        FoxyTexts.msg.sync.iconExtractWorkflow.clientSettingsLoadFailed(
          FoxyExceptions.describe(error),
        ),
      );
      status.value = WorkflowStatus.failed;
      rethrow;
    }
  }

  String progressText(FoxyTexts texts) {
    final event = progressCount.value;
    if (event == null) return '';
    return _formatCount(event, texts);
  }

  String progressTitle(FoxyTexts texts) {
    final message = progressMessage.value;
    return message == null ? '' : texts.resolve(message);
  }

  void reset() {
    if (_isActive || _useCase.isRunning) return;
    _attemptToken++;
    status.value = WorkflowStatus.idle;
    progress.value = null;
    progressMessage.value = null;
    progressCount.value = null;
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
      FoxyConstMessages.metadataIconExtractWorkflowViewModelReadyForExtraction,
    );
    progressCount.value = null;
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
      progressMessage.value = null;
      progressCount.value = null;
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
      progressMessage.value = null;
      progressCount.value = null;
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
      case GameIconExtractStatus(:final status):
        progressMessage.value = status;
      case final GameIconExtractCount count:
        progressCount.value = count;
        final completed = count.completed;
        final total = count.total;
        progress.value = total > 0 ? completed / total : null;
        progressMessage.value = FoxyMessage.literal(count.fileName);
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
    progressMessage.value = message;
  }
}
