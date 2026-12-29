// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'creature_detail_view_model.dart';

mixin _CreatureDetailViewModelMixin on FieldControllerMixin {
  final _repository = GetIt.instance.get<CreatureRepository>();

  final entity = signal<CreatureEntity?>(null);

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
  late final equipmentIdController = registerController(IntFieldController());
  late final positionXController = registerController(DoubleFieldController());
  late final positionYController = registerController(DoubleFieldController());
  late final positionZController = registerController(DoubleFieldController());
  late final orientationController = registerController(
    DoubleFieldController(),
  );
  late final spawnTimeSecsController = registerController(IntFieldController());
  late final wanderDistanceController = registerController(
    DoubleFieldController(),
  );
  late final currentWaypointController = registerController(
    IntFieldController(),
  );
  late final curHealthController = registerController(IntFieldController());
  late final curManaController = registerController(IntFieldController());
  late final movementTypeController = registerController(
    EnumFieldController<int>(fallback: 0),
  );
  late final npcFlagController = registerController(FlagFieldController());
  late final unitFlagsController = registerController(FlagFieldController());
  late final dynamicFlagsController = registerController(FlagFieldController());
  late final scriptNameController = registerController(StringFieldController());
  late final createObjectController = registerController(
    EnumFieldController<int>(fallback: 0),
  );
  late final spawnCommentController = registerController(
    StringFieldController(),
  );

  @override
  bool get canSave => !loading.value && entity.value != null;

  @override
  String get formTableName => 'creature';

  void dispose() {
    disposeControllers();
  }

  Future<void> initSignals({int? key}) async {
    loading.value = true;
    errorMessage.value = null;
    try {
      if (key == null) {
        final blank = await _repository.createCreature();
        if (isDisposed) return;
        entity.value = blank;
        _applyCandidate(blank);
        persistedKey.value = null;
        return;
      }
      final result = await _repository.getCreature(key);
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
        final storedKey = await _repository.storeCreature(candidate);
        persistedKey.value = storedKey;
        if (storedKey != candidate.guid) {
          candidate = candidate.copyWith(guid: storedKey);
          applyStoredKey(guidController, storedKey);
        }
      } else {
        await _repository.updateCreature(originalKey, candidate);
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

  void _afterApplyCandidate(CreatureEntity creature) {}

  void _applyCandidate(CreatureEntity creature) {
    guidController.init(creature.guid);
    idController.init(creature.id);
    mapIdController.init(creature.mapId);
    zoneIdController.init(creature.zoneId);
    areaIdController.init(creature.areaId);
    spawnMaskController.init(creature.spawnMask);
    phaseMaskController.init(creature.phaseMask);
    equipmentIdController.init(creature.equipmentId);
    positionXController.init(creature.positionX);
    positionYController.init(creature.positionY);
    positionZController.init(creature.positionZ);
    orientationController.init(creature.orientation);
    spawnTimeSecsController.init(creature.spawnTimeSecs);
    wanderDistanceController.init(creature.wanderDistance);
    currentWaypointController.init(creature.currentWaypoint);
    curHealthController.init(creature.curHealth);
    curManaController.init(creature.curMana);
    movementTypeController.init(creature.movementType);
    npcFlagController.init(creature.npcFlag);
    unitFlagsController.init(creature.unitFlags);
    dynamicFlagsController.init(creature.dynamicFlags);
    scriptNameController.init(creature.scriptName ?? '');
    createObjectController.init(creature.createObject);
    spawnCommentController.init(creature.spawnComment ?? '');
    _afterApplyCandidate(creature);
  }

  CreatureEntity _collectCandidate() {
    final scriptNameText = scriptNameController.collect();
    final spawnCommentText = spawnCommentController.collect();
    return CreatureEntity(
      guid: guidController.collect(),
      id: idController.collect(),
      mapId: mapIdController.collect(),
      zoneId: zoneIdController.collect(),
      areaId: areaIdController.collect(),
      spawnMask: spawnMaskController.collect(),
      phaseMask: phaseMaskController.collect(),
      equipmentId: equipmentIdController.collect(),
      positionX: positionXController.collect(),
      positionY: positionYController.collect(),
      positionZ: positionZController.collect(),
      orientation: orientationController.collect(),
      spawnTimeSecs: spawnTimeSecsController.collect(),
      wanderDistance: wanderDistanceController.collect(),
      currentWaypoint: currentWaypointController.collect(),
      curHealth: curHealthController.collect(),
      curMana: curManaController.collect(),
      movementType: movementTypeController.collect(),
      npcFlag: npcFlagController.collect(),
      unitFlags: unitFlagsController.collect(),
      dynamicFlags: dynamicFlagsController.collect(),
      scriptName: scriptNameText.isEmpty && entity.value?.scriptName != ''
          ? null
          : scriptNameText,
      createObject: createObjectController.collect(),
      spawnComment: spawnCommentText.isEmpty && entity.value?.spawnComment != ''
          ? null
          : spawnCommentText,
    );
  }

  /// Fires the activity-log event after a write; persistence is handled by
  /// the single ActivityLogListener aspect.
  void _logActivity(ActivityActionType action, CreatureEntity creature) {
    EntityWrittenEvent.publish(
      GetIt.instance.get<EventBus>(),
      ActivityLogEntity(
        module: 'creature',
        actionType: action,
        entityName: 'Creature ${creature.guid}',
        createdAt: DateTime.now(),
      ),
    );
  }
}
