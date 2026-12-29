// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_event_detail_view_model.dart';

mixin _GameEventDetailViewModelMixin on FieldControllerMixin {
  final _repository = GetIt.instance.get<GameEventRepository>();

  final entity = signal<GameEventEntity?>(null);

  final persistedKey = signal<int?>(null);

  final loading = signal(false);

  final submitting = signal(false);

  final errorMessage = signal<FoxyMessage?>(null);

  late final eventEntryController = registerController(IntFieldController());
  late final startTimeController = registerController(StringFieldController());
  late final endTimeController = registerController(StringFieldController());
  late final occurenceController = registerController(IntFieldController());
  late final lengthController = registerController(IntFieldController());
  late final holidayController = registerController(IntFieldController());
  late final holidayStageController = registerController(IntFieldController());
  late final descriptionController = registerController(
    StringFieldController(),
  );
  late final worldEventController = registerController(
    EnumFieldController<int>(fallback: 0),
  );
  late final announceController = registerController(
    EnumFieldController<int>(fallback: 2),
  );

  @override
  bool get canSave => !loading.value && entity.value != null;

  @override
  String get formTableName => 'game_event';

  void dispose() {
    disposeControllers();
  }

  Future<void> initSignals({int? key}) async {
    loading.value = true;
    errorMessage.value = null;
    try {
      if (key == null) {
        final blank = await _repository.createGameEvent();
        if (isDisposed) return;
        entity.value = blank;
        _applyCandidate(blank);
        persistedKey.value = null;
        return;
      }
      final result = await _repository.getGameEvent(key);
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
        final storedKey = await _repository.storeGameEvent(candidate);
        persistedKey.value = storedKey;
        if (storedKey != candidate.eventEntry) {
          candidate = candidate.copyWith(eventEntry: storedKey);
          applyStoredKey(eventEntryController, storedKey);
        }
      } else {
        await _repository.updateGameEvent(originalKey, candidate);
        persistedKey.value = candidate.eventEntry;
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

  void _afterApplyCandidate(GameEventEntity gameEvent) {}

  void _applyCandidate(GameEventEntity gameEvent) {
    eventEntryController.init(gameEvent.eventEntry);
    startTimeController.init(gameEvent.startTime);
    endTimeController.init(gameEvent.endTime);
    occurenceController.init(gameEvent.occurence);
    lengthController.init(gameEvent.length);
    holidayController.init(gameEvent.holiday);
    holidayStageController.init(gameEvent.holidayStage);
    descriptionController.init(gameEvent.description);
    worldEventController.init(gameEvent.worldEvent);
    announceController.init(gameEvent.announce);
    _afterApplyCandidate(gameEvent);
  }

  GameEventEntity _collectCandidate() {
    return GameEventEntity(
      eventEntry: eventEntryController.collect(),
      startTime: startTimeController.collect(),
      endTime: endTimeController.collect(),
      occurence: occurenceController.collect(),
      length: lengthController.collect(),
      holiday: holidayController.collect(),
      holidayStage: holidayStageController.collect(),
      description: descriptionController.collect(),
      worldEvent: worldEventController.collect(),
      announce: announceController.collect(),
    );
  }

  /// Fires the activity-log event after a write; persistence is handled by
  /// the single ActivityLogListener aspect.
  void _logActivity(ActivityActionType action, GameEventEntity gameEvent) {
    EntityWrittenEvent.publish(
      GetIt.instance.get<EventBus>(),
      ActivityLogEntity(
        module: 'game_event',
        actionType: action,
        entityName: 'GameEvent ${gameEvent.eventEntry}',
        createdAt: DateTime.now(),
      ),
    );
  }
}
