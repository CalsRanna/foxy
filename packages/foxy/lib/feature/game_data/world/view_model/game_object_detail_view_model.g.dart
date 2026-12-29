// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_object_detail_view_model.dart';

mixin _GameObjectDetailViewModelMixin on FieldControllerMixin {
  final _repository = GetIt.instance.get<GameObjectRepository>();

  final entity = signal<GameObjectEntity?>(null);

  final persistedKey = signal<int?>(null);

  final loading = signal(false);

  final submitting = signal(false);

  final errorMessage = signal<FoxyMessage?>(null);

  late final guidController = registerController(IntFieldController());
  late final idController = registerController(IntFieldController());
  late final mapIdController = registerController(IntFieldController());
  late final zoneIdController = registerController(IntFieldController());
  late final areaIdController = registerController(IntFieldController());
  late final spawnMaskController = registerController(FlagFieldController());
  late final phaseMaskController = registerController(IntFieldController());
  late final positionXController = registerController(DoubleFieldController());
  late final positionYController = registerController(DoubleFieldController());
  late final positionZController = registerController(DoubleFieldController());
  late final orientationController = registerController(
    DoubleFieldController(),
  );
  late final rotation0Controller = registerController(DoubleFieldController());
  late final rotation1Controller = registerController(DoubleFieldController());
  late final rotation2Controller = registerController(DoubleFieldController());
  late final rotation3Controller = registerController(DoubleFieldController());
  late final spawnTimeSecsController = registerController(IntFieldController());
  late final animProgressController = registerController(IntFieldController());
  late final stateController = registerController(
    EnumFieldController<int>(fallback: 0),
  );
  late final scriptNameController = registerController(StringFieldController());
  late final spawnCommentController = registerController(
    StringFieldController(),
  );

  @override
  bool get canSave => !loading.value && entity.value != null;

  @override
  String get formTableName => 'gameobject';

  void dispose() {
    disposeControllers();
  }

  Future<void> initSignals({int? key}) async {
    loading.value = true;
    errorMessage.value = null;
    try {
      if (key == null) {
        final blank = await _repository.createGameObject();
        if (isDisposed) return;
        entity.value = blank;
        _applyCandidate(blank);
        persistedKey.value = null;
        return;
      }
      final result = await _repository.getGameObject(key);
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
        final storedKey = await _repository.storeGameObject(candidate);
        persistedKey.value = storedKey;
        if (storedKey != candidate.guid) {
          candidate = candidate.copyWith(guid: storedKey);
          applyStoredKey(guidController, storedKey);
        }
      } else {
        await _repository.updateGameObject(originalKey, candidate);
        persistedKey.value = candidate.guid;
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

  void _afterApplyCandidate(GameObjectEntity gameObject) {}

  void _applyCandidate(GameObjectEntity gameObject) {
    guidController.init(gameObject.guid);
    idController.init(gameObject.id);
    mapIdController.init(gameObject.mapId);
    zoneIdController.init(gameObject.zoneId);
    areaIdController.init(gameObject.areaId);
    spawnMaskController.init(gameObject.spawnMask);
    phaseMaskController.init(gameObject.phaseMask);
    positionXController.init(gameObject.positionX);
    positionYController.init(gameObject.positionY);
    positionZController.init(gameObject.positionZ);
    orientationController.init(gameObject.orientation);
    rotation0Controller.init(gameObject.rotation0);
    rotation1Controller.init(gameObject.rotation1);
    rotation2Controller.init(gameObject.rotation2);
    rotation3Controller.init(gameObject.rotation3);
    spawnTimeSecsController.init(gameObject.spawnTimeSecs);
    animProgressController.init(gameObject.animProgress);
    stateController.init(gameObject.state);
    scriptNameController.init(gameObject.scriptName ?? '');
    spawnCommentController.init(gameObject.spawnComment ?? '');
    _afterApplyCandidate(gameObject);
  }

  GameObjectEntity _collectCandidate() {
    final scriptNameText = scriptNameController.collect();
    final spawnCommentText = spawnCommentController.collect();
    return GameObjectEntity(
      guid: guidController.collect(),
      id: idController.collect(),
      mapId: mapIdController.collect(),
      zoneId: zoneIdController.collect(),
      areaId: areaIdController.collect(),
      spawnMask: spawnMaskController.collect(),
      phaseMask: phaseMaskController.collect(),
      positionX: positionXController.collect(),
      positionY: positionYController.collect(),
      positionZ: positionZController.collect(),
      orientation: orientationController.collect(),
      rotation0: rotation0Controller.collect(),
      rotation1: rotation1Controller.collect(),
      rotation2: rotation2Controller.collect(),
      rotation3: rotation3Controller.collect(),
      spawnTimeSecs: spawnTimeSecsController.collect(),
      animProgress: animProgressController.collect(),
      state: stateController.collect(),
      scriptName: scriptNameText.isEmpty && entity.value?.scriptName != ''
          ? null
          : scriptNameText,
      spawnComment: spawnCommentText.isEmpty && entity.value?.spawnComment != ''
          ? null
          : spawnCommentText,
    );
  }

  /// Fires the activity-log event after a write; persistence is handled by
  /// the single ActivityLogListener aspect.
  void _logActivity(ActivityActionType action, GameObjectEntity gameObject) {
    EntityWrittenEvent.publish(
      GetIt.instance.get<EventBus>(),
      ActivityLogEntity(
        module: 'gameobject',
        actionType: action,
        entityName: 'GameObject ${gameObject.guid}',
        createdAt: DateTime.now(),
      ),
    );
  }
}
