// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'player_create_info_detail_view_model.dart';

mixin _PlayerCreateInfoDetailViewModelMixin on FieldControllerMixin {
  final _repository = GetIt.instance.get<PlayerCreateInfoRepository>();

  final entity = signal<PlayerCreateInfoEntity?>(null);

  final persistedKey = signal<PlayerCreateInfoKey?>(null);

  final loading = signal(false);

  final submitting = signal(false);

  final errorMessage = signal<FoxyMessage?>(null);

  late final raceController = registerController(
    EnumFieldController<int>(fallback: 0),
  );
  late final classController = registerController(
    EnumFieldController<int>(fallback: 0),
  );
  late final mapController = registerController(IntFieldController());
  late final zoneController = registerController(IntFieldController());
  late final positionXController = registerController(DoubleFieldController());
  late final positionYController = registerController(DoubleFieldController());
  late final positionZController = registerController(DoubleFieldController());
  late final orientationController = registerController(
    DoubleFieldController(),
  );

  @override
  bool get canSave => !loading.value && entity.value != null;

  @override
  String get formTableName => 'playercreateinfo';

  void dispose() {
    disposeControllers();
  }

  Future<void> initSignals({PlayerCreateInfoKey? key}) async {
    loading.value = true;
    errorMessage.value = null;
    try {
      if (key == null) {
        final blank = await _repository.createPlayerCreateInfo();
        if (isDisposed) return;
        entity.value = blank;
        _applyCandidate(blank);
        persistedKey.value = null;
        return;
      }
      final result = await _repository.getPlayerCreateInfo(key);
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
        final _ = await _repository.storePlayerCreateInfo(candidate);
        persistedKey.value = PlayerCreateInfoKey.fromEntity(candidate);
      } else {
        await _repository.updatePlayerCreateInfo(originalKey, candidate);
        persistedKey.value = PlayerCreateInfoKey.fromEntity(candidate);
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

  void _afterApplyCandidate(PlayerCreateInfoEntity playerCreateInfo) {}

  void _applyCandidate(PlayerCreateInfoEntity playerCreateInfo) {
    raceController.init(playerCreateInfo.race);
    classController.init(playerCreateInfo.class_);
    mapController.init(playerCreateInfo.map);
    zoneController.init(playerCreateInfo.zone);
    positionXController.init(playerCreateInfo.positionX);
    positionYController.init(playerCreateInfo.positionY);
    positionZController.init(playerCreateInfo.positionZ);
    orientationController.init(playerCreateInfo.orientation);
    _afterApplyCandidate(playerCreateInfo);
  }

  PlayerCreateInfoEntity _collectCandidate() {
    return PlayerCreateInfoEntity(
      race: raceController.collect(),
      class_: classController.collect(),
      map: mapController.collect(),
      zone: zoneController.collect(),
      positionX: positionXController.collect(),
      positionY: positionYController.collect(),
      positionZ: positionZController.collect(),
      orientation: orientationController.collect(),
    );
  }

  /// Fires the activity-log event after a write; persistence is handled by
  /// the single ActivityLogListener aspect.
  void _logActivity(
    ActivityActionType action,
    PlayerCreateInfoEntity playerCreateInfo,
  ) {
    EntityWrittenEvent.publish(
      GetIt.instance.get<EventBus>(),
      ActivityLogEntity(
        module: 'playercreateinfo',
        actionType: action,
        entityName: 'PlayerCreateInfo',
        createdAt: DateTime.now(),
      ),
    );
  }
}
