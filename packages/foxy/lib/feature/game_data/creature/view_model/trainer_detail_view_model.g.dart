// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trainer_detail_view_model.dart';

mixin _TrainerDetailViewModelMixin on FieldControllerMixin {
  final _repository = GetIt.instance.get<TrainerRepository>();

  final entity = signal<TrainerEntity?>(null);

  final persistedKey = signal<int?>(null);

  final loading = signal(false);

  final submitting = signal(false);

  final errorMessage = signal<FoxyMessage?>(null);

  late final idController = registerController(IntFieldController());
  late final typeController = registerController(
    EnumFieldController<int>(fallback: 2),
  );
  late final requirementController = registerController(
    IntFieldControllerGroup(),
  );
  late final greetingController = registerController(StringFieldController());
  late final verifiedBuildController = registerController(IntFieldController());

  @override
  bool get canSave => !loading.value && entity.value != null;

  @override
  String get formTableName => 'trainer';

  void dispose() {
    disposeControllers();
  }

  Future<void> initSignals({int? key}) async {
    loading.value = true;
    errorMessage.value = null;
    try {
      if (key == null) {
        final blank = await _repository.createTrainer();
        if (isDisposed) return;
        entity.value = blank;
        _applyCandidate(blank);
        persistedKey.value = null;
        return;
      }
      final result = await _repository.getTrainer(key);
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
      var candidate = _collectCandidate();
      final originalKey = persistedKey.value;
      final action = originalKey == null
          ? ActivityActionType.create
          : ActivityActionType.update;
      if (originalKey == null) {
        final storedKey = await _repository.storeTrainer(candidate);
        persistedKey.value = storedKey;
        if (storedKey != candidate.id) {
          candidate = candidate.copyWith(id: storedKey);
          applyStoredKey(idController, storedKey);
        }
      } else {
        await _repository.updateTrainer(originalKey, candidate);
        persistedKey.value = candidate.id;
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

  void _afterApplyCandidate(TrainerEntity trainer) {}

  void _applyCandidate(TrainerEntity trainer) {
    idController.init(trainer.id);
    typeController.init(trainer.type);
    requirementController.init(trainer.requirement);
    greetingController.init(trainer.greeting);
    verifiedBuildController.init(trainer.verifiedBuild);
    _afterApplyCandidate(trainer);
  }

  TrainerEntity _collectCandidate() {
    return TrainerEntity(
      id: idController.collect(),
      type: typeController.collect(),
      requirement: requirementController.collect(),
      greeting: greetingController.collect(),
      verifiedBuild: verifiedBuildController.collect(),
    );
  }

  /// Fires the activity-log event after a write; persistence is handled by
  /// the single ActivityLogListener aspect.
  void _logActivity(ActivityActionType action, TrainerEntity trainer) {
    EntityWrittenEvent.publish(
      GetIt.instance.get<EventBus>(),
      ActivityLogEntity(
        module: 'trainer',
        actionType: action,
        entityName: 'Trainer ${trainer.id}',
        createdAt: DateTime.now(),
      ),
    );
  }
}
