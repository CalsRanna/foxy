// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'area_trigger_detail_view_model.dart';

mixin _AreaTriggerDetailViewModelMixin on FieldControllerMixin {
  final _repository = GetIt.instance.get<AreaTriggerRepository>();

  final entity = signal<AreaTriggerEntity?>(null);

  final persistedKey = signal<int?>(null);

  final loading = signal(false);

  final submitting = signal(false);

  final errorMessage = signal<FoxyMessage?>(null);

  late final entryController = registerController(IntFieldController());
  late final mapController = registerController(IntFieldController());
  late final xController = registerController(DoubleFieldController());
  late final yController = registerController(DoubleFieldController());
  late final zController = registerController(DoubleFieldController());
  late final radiusController = registerController(DoubleFieldController());
  late final lengthController = registerController(DoubleFieldController());
  late final widthController = registerController(DoubleFieldController());
  late final heightController = registerController(DoubleFieldController());
  late final orientationController = registerController(
    DoubleFieldController(),
  );

  @override
  bool get canSave => !loading.value && entity.value != null;

  @override
  String get formTableName => 'areatrigger';

  void dispose() {
    disposeControllers();
  }

  Future<void> initSignals({int? key}) async {
    loading.value = true;
    errorMessage.value = null;
    try {
      if (key == null) {
        final blank = await _repository.createAreaTrigger();
        if (isDisposed) return;
        entity.value = blank;
        _applyCandidate(blank);
        persistedKey.value = null;
        return;
      }
      final result = await _repository.getAreaTrigger(key);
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
        final storedKey = await _repository.storeAreaTrigger(candidate);
        persistedKey.value = storedKey;
        if (storedKey != candidate.entry) {
          candidate = candidate.copyWith(entry: storedKey);
          applyStoredKey(entryController, storedKey);
        }
      } else {
        await _repository.updateAreaTrigger(originalKey, candidate);
        persistedKey.value = candidate.entry;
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

  void _afterApplyCandidate(AreaTriggerEntity areaTrigger) {}

  void _applyCandidate(AreaTriggerEntity areaTrigger) {
    entryController.init(areaTrigger.entry);
    mapController.init(areaTrigger.map);
    xController.init(areaTrigger.x);
    yController.init(areaTrigger.y);
    zController.init(areaTrigger.z);
    radiusController.init(areaTrigger.radius);
    lengthController.init(areaTrigger.length);
    widthController.init(areaTrigger.width);
    heightController.init(areaTrigger.height);
    orientationController.init(areaTrigger.orientation);
    _afterApplyCandidate(areaTrigger);
  }

  AreaTriggerEntity _collectCandidate() {
    return AreaTriggerEntity(
      entry: entryController.collect(),
      map: mapController.collect(),
      x: xController.collect(),
      y: yController.collect(),
      z: zController.collect(),
      radius: radiusController.collect(),
      length: lengthController.collect(),
      width: widthController.collect(),
      height: heightController.collect(),
      orientation: orientationController.collect(),
    );
  }

  /// Fires the activity-log event after a write; persistence is handled by
  /// the single ActivityLogListener aspect.
  void _logActivity(ActivityActionType action, AreaTriggerEntity areaTrigger) {
    EntityWrittenEvent.publish(
      GetIt.instance.get<EventBus>(),
      ActivityLogEntity(
        module: 'areatrigger',
        actionType: action,
        entityName: 'AreaTrigger ${areaTrigger.entry}',
        createdAt: DateTime.now(),
      ),
    );
  }
}
