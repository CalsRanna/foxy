// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'disable_detail_view_model.dart';

mixin _DisableDetailViewModelMixin on FieldControllerMixin {
  final _repository = GetIt.instance.get<DisableRepository>();

  final entity = signal<DisableEntity?>(null);

  final persistedKey = signal<DisableKey?>(null);

  final loading = signal(false);

  final submitting = signal(false);

  final errorMessage = signal<FoxyMessage?>(null);

  late final sourceTypeController = registerController(
    EnumFieldController<int>(fallback: 0),
  );
  late final entryController = registerController(IntFieldController());
  late final flagsController = registerController(IntFieldControllerGroup());
  late final params0Controller = registerController(StringFieldController());
  late final params1Controller = registerController(StringFieldController());
  late final commentController = registerController(StringFieldController());

  @override
  bool get canSave => !loading.value && entity.value != null;

  @override
  String get formTableName => 'disables';

  void dispose() {
    disposeControllers();
  }

  Future<void> initSignals({DisableKey? key}) async {
    loading.value = true;
    errorMessage.value = null;
    try {
      if (key == null) {
        final blank = await _repository.createDisable();
        if (isDisposed) return;
        entity.value = blank;
        _applyCandidate(blank);
        persistedKey.value = null;
        return;
      }
      final result = await _repository.getDisable(key);
      if (result == null) {
        throw RecordNotFoundException('record not found');
      }
      if (isDisposed) return;
      entity.value = result;
      _applyCandidate(result);
      persistedKey.value = key;
    } catch (error, stackTrace) {
      entity.value = null;
      errorMessage.value = FoxyExceptions.describe(error);
      LoggerUtil.instance.e(
        'Failed to load details',
        error: error,
        stackTrace: stackTrace,
      );
      rethrow;
    } finally {
      loading.value = false;
    }
  }

  Future<void> persist() => EntityWrittenEvent.capture(() async {
    if (!canSave) {
      throw RecordNotFoundException('detail not loaded');
    }
    if (submitting.value) {
      throw BusyException('operation already in progress');
    }
    submitting.value = true;
    errorMessage.value = null;
    try {
      final candidate = _collectCandidate();
      final originalKey = persistedKey.value;
      final action = originalKey == null
          ? ActivityActionType.create
          : ActivityActionType.update;
      if (originalKey == null) {
        final _ = await _repository.storeDisable(candidate);
        persistedKey.value = DisableKey.fromEntity(candidate);
      } else {
        await _repository.updateDisable(originalKey, candidate);
        persistedKey.value = DisableKey.fromEntity(candidate);
      }
      entity.value = candidate;
      _logActivity(action, candidate);
    } catch (error) {
      errorMessage.value = FoxyExceptions.describe(error);
      rethrow;
    } finally {
      submitting.value = false;
    }
  });

  void _afterApplyCandidate(DisableEntity disable) {}

  void _applyCandidate(DisableEntity disable) {
    sourceTypeController.init(disable.sourceType);
    entryController.init(disable.entry);
    flagsController.init(disable.flags);
    params0Controller.init(disable.params0);
    params1Controller.init(disable.params1);
    commentController.init(disable.comment);
    _afterApplyCandidate(disable);
  }

  DisableEntity _collectCandidate() {
    return DisableEntity(
      sourceType: sourceTypeController.collect(),
      entry: entryController.collect(),
      flags: flagsController.collect(),
      params0: params0Controller.collect(),
      params1: params1Controller.collect(),
      comment: commentController.collect(),
    );
  }

  /// Fires the activity-log event after a write; persistence is handled by
  /// the single ActivityLogListener aspect.
  void _logActivity(ActivityActionType action, DisableEntity disable) {
    EntityWrittenEvent.publish(
      GetIt.instance.get<EventBus>(),
      ActivityLogEntity(
        module: 'disables',
        actionType: action,
        entityName: 'Disable',
        createdAt: DateTime.now(),
      ),
    );
  }
}
