// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_object_addon_linked_detail_view_model.dart';

mixin _GameObjectAddonLinkedDetailViewModelMixin on FieldControllerMixin {
  final _repository = GetIt.instance.get<GameObjectAddonRepository>();

  final linkKey = signal<int?>(null);

  final editingKey = signal<int?>(null);

  final entity = signal<GameObjectAddonEntity?>(null);

  final loading = signal(false);

  final submitting = signal(false);

  final errorMessage = signal<String?>(null);
  final refreshError = signal<String?>(null);

  late final guidController = registerController(IntFieldController());
  late final parentRotation0Controller = registerController(
    DoubleFieldController(),
  );
  late final parentRotation1Controller = registerController(
    DoubleFieldController(),
  );
  late final parentRotation2Controller = registerController(
    DoubleFieldController(),
  );
  late final parentRotation3Controller = registerController(
    DoubleFieldController(),
  );
  late final invisibilityTypeController = registerController(
    EnumFieldController<int>(fallback: 0),
  );
  late final invisibilityValueController = registerController(
    IntFieldController(),
  );

  void _afterApplyCandidate(GameObjectAddonEntity gameObjectAddon) {}

  void _applyCandidate(GameObjectAddonEntity gameObjectAddon) {
    guidController.init(gameObjectAddon.guid);
    parentRotation0Controller.init(gameObjectAddon.parentRotation0);
    parentRotation1Controller.init(gameObjectAddon.parentRotation1);
    parentRotation2Controller.init(gameObjectAddon.parentRotation2);
    parentRotation3Controller.init(gameObjectAddon.parentRotation3);
    invisibilityTypeController.init(gameObjectAddon.invisibilityType);
    invisibilityValueController.init(gameObjectAddon.invisibilityValue);
    _afterApplyCandidate(gameObjectAddon);
  }

  GameObjectAddonEntity _collectCandidate() {
    return GameObjectAddonEntity(
      guid: guidController.collect(),
      parentRotation0: parentRotation0Controller.collect(),
      parentRotation1: parentRotation1Controller.collect(),
      parentRotation2: parentRotation2Controller.collect(),
      parentRotation3: parentRotation3Controller.collect(),
      invisibilityType: invisibilityTypeController.collect(),
      invisibilityValue: invisibilityValueController.collect(),
    );
  }

  int _refreshToken = 0;
  int _linkToken = 0;

  Future<void> destroy() => EntityWrittenEvent.capture(() async {
    if (submitting.value) {
      throw BusyException('operation already in progress');
    }
    final key = editingKey.value;
    if (key == null) return;
    final linkSnapshot = linkKey.value;
    final linkToken = _linkToken;
    submitting.value = true;
    errorMessage.value = null;
    try {
      await _repository.destroyGameObjectAddon(key);
      if (linkToken != _linkToken || linkKey.value != linkSnapshot) {
        return;
      }
      try {
        _logActivity(ActivityActionType.delete, key);
      } catch (_) {
        // Activity log is best-effort; failure (e.g. not registered in
        // tests) must not affect the main flow.
      }
      editingKey.value = null;
      await _refresh();
    } catch (error) {
      if (linkToken != _linkToken || linkKey.value != linkSnapshot) {
        return;
      }
      errorMessage.value = FoxyExceptions.message(error);
      rethrow;
    } finally {
      submitting.value = false;
    }
  });

  void dispose() {
    disposeControllers();
  }

  Future<void> initSignals({required int linkKey}) {
    return setLinkKey(linkKey);
  }

  Future<void> persist() => EntityWrittenEvent.capture(() async {
    if (submitting.value) {
      throw BusyException('operation already in progress');
    }
    final linkSnapshot = linkKey.value;
    if (linkSnapshot == null) {
      throw LinkNotLoadedException('link record not loaded');
    }
    final linkToken = _linkToken;
    final candidate = _collectCandidate();
    final originalKey = editingKey.value;
    submitting.value = true;
    errorMessage.value = null;
    try {
      if (originalKey == null) {
        await _repository.storeGameObjectAddon(candidate);
      } else {
        await _repository.updateGameObjectAddon(originalKey, candidate);
      }
      final action = originalKey == null
          ? ActivityActionType.create
          : ActivityActionType.update;
      try {
        _logActivity(action, candidate.guid);
      } catch (_) {
        // Activity log is best-effort; failure (e.g. not registered in
        // tests) must not affect the main flow.
      }
      if (linkToken != _linkToken || linkKey.value != linkSnapshot) {
        return;
      }
      entity.value = candidate;
      editingKey.value = candidate.guid;
      await _refresh();
    } catch (error) {
      if (linkToken != _linkToken || linkKey.value != linkSnapshot) {
        return;
      }
      if (originalKey == null && error is DuplicateKeyException) {
        await _refresh();
        if (linkToken != _linkToken || isDisposed) rethrow;
      }
      errorMessage.value = FoxyExceptions.message(error);
      rethrow;
    } finally {
      submitting.value = false;
    }
  });

  Future<void> setLinkKey(int linkKey) async {
    if (this.linkKey.value == linkKey && entity.value != null) return;
    _linkToken++;
    this.linkKey.value = linkKey;
    editingKey.value = null;
    await _refresh();
  }

  /// Fires the activity-log event after a write; persistence is handled by
  /// the single ActivityLogListener aspect.
  void _logActivity(ActivityActionType action, int key) {
    EntityWrittenEvent.publish(
      GetIt.instance.get<EventBus>(),
      ActivityLogEntity(
        module: 'gameobject_addon',
        actionType: action,
        entityName: key.toString(),
        createdAt: DateTime.now(),
      ),
    );
  }

  Future<void> _refresh() async {
    final token = ++_refreshToken;
    final linkSnapshot = linkKey.value;
    if (linkSnapshot == null) {
      entity.value = null;
      editingKey.value = null;
      return;
    }
    loading.value = true;
    errorMessage.value = null;
    refreshError.value = null;
    try {
      final existing = await _repository.getGameObjectAddon(linkSnapshot);
      if (token != _refreshToken || isDisposed) return;
      final candidate =
          existing ?? await _repository.createGameObjectAddon(linkSnapshot);
      if (token != _refreshToken || isDisposed) return;
      entity.value = candidate;
      editingKey.value = existing == null ? null : linkSnapshot;
      _applyCandidate(candidate);
    } catch (error, stackTrace) {
      if (token != _refreshToken || isDisposed) return;
      errorMessage.value = FoxyExceptions.message(error);
      refreshError.value = errorMessage.value;
      LoggerUtil.instance.e(
        'Failed to load single-row editor',
        error: error,
        stackTrace: stackTrace,
      );
    } finally {
      if (token == _refreshToken && !isDisposed) loading.value = false;
    }
  }
}
