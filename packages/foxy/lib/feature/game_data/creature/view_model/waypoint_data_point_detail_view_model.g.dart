// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'waypoint_data_point_detail_view_model.dart';

mixin _WaypointDataPointDetailViewModelMixin on FieldControllerMixin {
  final _repository = GetIt.instance.get<WaypointDataPointRepository>();

  final entity = signal<WaypointDataPointEntity?>(null);

  final persistedKey = signal<WaypointDataPointKey?>(null);

  final loading = signal(false);

  final submitting = signal(false);

  final errorMessage = signal<FoxyMessage?>(null);

  late final idController = registerController(IntFieldController());
  late final pointController = registerController(IntFieldController());
  late final positionXController = registerController(DoubleFieldController());
  late final positionYController = registerController(DoubleFieldController());
  late final positionZController = registerController(DoubleFieldController());
  late final orientationController = registerController(
    StringFieldController(),
  );
  late final velocityController = registerController(DoubleFieldController());
  late final delayController = registerController(IntFieldController());
  late final smoothTransitionController = registerController(
    EnumFieldController<int>(fallback: 0),
  );
  late final moveTypeController = registerController(
    EnumFieldController<int>(fallback: 0),
  );
  late final actionController = registerController(IntFieldController());
  late final actionChanceController = registerController(IntFieldController());
  late final wpguidController = registerController(IntFieldController());

  @override
  bool get canSave => !loading.value && entity.value != null;

  @override
  String get formTableName => 'waypoint_data';

  void dispose() {
    disposeControllers();
  }

  Future<void> initSignals({WaypointDataPointKey? key}) async {
    loading.value = true;
    errorMessage.value = null;
    try {
      if (key == null) {
        final blank = await _repository.createWaypointDataPoint();
        if (isDisposed) return;
        entity.value = blank;
        _applyCandidate(blank);
        persistedKey.value = null;
        return;
      }
      final result = await _repository.getWaypointDataPoint(key);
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
        final storedKey = await _repository.storeWaypointDataPoint(candidate);
        persistedKey.value = storedKey;
        if (storedKey.point != candidate.point) {
          candidate = candidate.copyWith(point: storedKey.point);
          applyStoredKey(pointController, storedKey.point);
        }
      } else {
        await _repository.updateWaypointDataPoint(originalKey, candidate);
        persistedKey.value = WaypointDataPointKey.fromEntity(candidate);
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

  void _afterApplyCandidate(WaypointDataPointEntity waypointDataPoint) {}

  void _applyCandidate(WaypointDataPointEntity waypointDataPoint) {
    idController.init(waypointDataPoint.id);
    pointController.init(waypointDataPoint.point);
    positionXController.init(waypointDataPoint.positionX);
    positionYController.init(waypointDataPoint.positionY);
    positionZController.init(waypointDataPoint.positionZ);
    orientationController.init(waypointDataPoint.orientation);
    velocityController.init(waypointDataPoint.velocity);
    delayController.init(waypointDataPoint.delay);
    smoothTransitionController.init(waypointDataPoint.smoothTransition);
    moveTypeController.init(waypointDataPoint.moveType);
    actionController.init(waypointDataPoint.action);
    actionChanceController.init(waypointDataPoint.actionChance);
    wpguidController.init(waypointDataPoint.wpguid);
    _afterApplyCandidate(waypointDataPoint);
  }

  WaypointDataPointEntity _collectCandidate() {
    return WaypointDataPointEntity(
      id: idController.collect(),
      point: pointController.collect(),
      positionX: positionXController.collect(),
      positionY: positionYController.collect(),
      positionZ: positionZController.collect(),
      orientation: orientationController.collect(),
      velocity: velocityController.collect(),
      delay: delayController.collect(),
      smoothTransition: smoothTransitionController.collect(),
      moveType: moveTypeController.collect(),
      action: actionController.collect(),
      actionChance: actionChanceController.collect(),
      wpguid: wpguidController.collect(),
    );
  }

  /// Fires the activity-log event after a write; persistence is handled by
  /// the single ActivityLogListener aspect.
  void _logActivity(
    ActivityActionType action,
    WaypointDataPointEntity waypointDataPoint,
  ) {
    EntityWrittenEvent.publish(
      GetIt.instance.get<EventBus>(),
      ActivityLogEntity(
        module: 'waypoint_data',
        actionType: action,
        entityName: 'WaypointDataPoint',
        createdAt: DateTime.now(),
      ),
    );
  }
}
