// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_tele_detail_view_model.dart';

mixin _GameTeleDetailViewModelMixin on FieldControllerMixin {
  final _repository = GetIt.instance.get<GameTeleRepository>();

  final entity = signal<GameTeleEntity?>(null);

  final persistedKey = signal<int?>(null);

  final loading = signal(false);

  final submitting = signal(false);

  final errorMessage = signal<FoxyMessage?>(null);

  late final idController = registerController(IntFieldController());
  late final positionXController = registerController(DoubleFieldController());
  late final positionYController = registerController(DoubleFieldController());
  late final positionZController = registerController(DoubleFieldController());
  late final orientationController = registerController(
    DoubleFieldController(),
  );
  late final mapController = registerController(IntFieldController());
  late final nameController = registerController(StringFieldController());

  @override
  bool get canSave => !loading.value && entity.value != null;

  @override
  String get formTableName => 'game_tele';

  void dispose() {
    disposeControllers();
  }

  Future<void> initSignals({int? key}) async {
    loading.value = true;
    errorMessage.value = null;
    try {
      if (key == null) {
        final blank = await _repository.createGameTele();
        if (isDisposed) return;
        entity.value = blank;
        _applyCandidate(blank);
        persistedKey.value = null;
        return;
      }
      final result = await _repository.getGameTele(key);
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
        final storedKey = await _repository.storeGameTele(candidate);
        persistedKey.value = storedKey;
        if (storedKey != candidate.id) {
          candidate = candidate.copyWith(id: storedKey);
          applyStoredKey(idController, storedKey);
        }
      } else {
        await _repository.updateGameTele(originalKey, candidate);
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

  void _afterApplyCandidate(GameTeleEntity gameTele) {}

  void _applyCandidate(GameTeleEntity gameTele) {
    idController.init(gameTele.id);
    positionXController.init(gameTele.positionX);
    positionYController.init(gameTele.positionY);
    positionZController.init(gameTele.positionZ);
    orientationController.init(gameTele.orientation);
    mapController.init(gameTele.map);
    nameController.init(gameTele.name);
    _afterApplyCandidate(gameTele);
  }

  GameTeleEntity _collectCandidate() {
    return GameTeleEntity(
      id: idController.collect(),
      positionX: positionXController.collect(),
      positionY: positionYController.collect(),
      positionZ: positionZController.collect(),
      orientation: orientationController.collect(),
      map: mapController.collect(),
      name: nameController.collect(),
    );
  }

  /// Fires the activity-log event after a write; persistence is handled by
  /// the single ActivityLogListener aspect.
  void _logActivity(ActivityActionType action, GameTeleEntity gameTele) {
    EntityWrittenEvent.publish(
      GetIt.instance.get<EventBus>(),
      ActivityLogEntity(
        module: 'game_tele',
        actionType: action,
        entityName: gameTele.name,
        createdAt: DateTime.now(),
      ),
    );
  }
}
