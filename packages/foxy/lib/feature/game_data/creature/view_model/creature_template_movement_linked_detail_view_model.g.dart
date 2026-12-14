// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'creature_template_movement_linked_detail_view_model.dart';

mixin _CreatureTemplateMovementLinkedDetailViewModelMixin
    on FieldControllerMixin {
  final _repository = GetIt.instance.get<CreatureTemplateMovementRepository>();

  final linkKey = signal<int?>(null);

  final editingKey = signal<int?>(null);

  final entity = signal<CreatureTemplateMovementEntity?>(null);

  final loading = signal(false);

  final submitting = signal(false);

  final errorMessage = signal<String?>(null);
  final refreshError = signal<String?>(null);

  late final creatureIdController = registerController(IntFieldController());
  late final groundController = registerController(
    EnumFieldController<int>(fallback: 1),
  );
  late final swimController = registerController(
    EnumFieldController<int>(fallback: 1),
  );
  late final flightController = registerController(
    EnumFieldController<int>(fallback: 0),
  );
  late final rootedController = registerController(
    EnumFieldController<int>(fallback: 0),
  );
  late final chaseController = registerController(
    EnumFieldController<int>(fallback: 0),
  );
  late final randomController = registerController(
    EnumFieldController<int>(fallback: 0),
  );
  late final interactionPauseTimerController = registerController(
    IntFieldController(),
  );

  void _afterApplyCandidate(
    CreatureTemplateMovementEntity creatureTemplateMovement,
  ) {}

  void _applyCandidate(
    CreatureTemplateMovementEntity creatureTemplateMovement,
  ) {
    creatureIdController.init(creatureTemplateMovement.creatureId);
    groundController.init(creatureTemplateMovement.ground);
    swimController.init(creatureTemplateMovement.swim);
    flightController.init(creatureTemplateMovement.flight);
    rootedController.init(creatureTemplateMovement.rooted);
    chaseController.init(creatureTemplateMovement.chase);
    randomController.init(creatureTemplateMovement.random);
    interactionPauseTimerController.init(
      creatureTemplateMovement.interactionPauseTimer,
    );
    _afterApplyCandidate(creatureTemplateMovement);
  }

  CreatureTemplateMovementEntity _collectCandidate() {
    return CreatureTemplateMovementEntity(
      creatureId: creatureIdController.collect(),
      ground: groundController.collect(),
      swim: swimController.collect(),
      flight: flightController.collect(),
      rooted: rootedController.collect(),
      chase: chaseController.collect(),
      random: randomController.collect(),
      interactionPauseTimer: interactionPauseTimerController.collect(),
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
      await _repository.destroyCreatureTemplateMovement(key);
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
        await _repository.storeCreatureTemplateMovement(candidate);
      } else {
        await _repository.updateCreatureTemplateMovement(
          originalKey,
          candidate,
        );
      }
      final action = originalKey == null
          ? ActivityActionType.create
          : ActivityActionType.update;
      try {
        _logActivity(action, candidate.creatureId);
      } catch (_) {
        // Activity log is best-effort; failure (e.g. not registered in
        // tests) must not affect the main flow.
      }
      if (linkToken != _linkToken || linkKey.value != linkSnapshot) {
        return;
      }
      entity.value = candidate;
      editingKey.value = candidate.creatureId;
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
        module: 'creature_template_movement',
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
      final existing = await _repository.getCreatureTemplateMovement(
        linkSnapshot,
      );
      if (token != _refreshToken || isDisposed) return;
      final candidate =
          existing ??
          await _repository.createCreatureTemplateMovement(linkSnapshot);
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
