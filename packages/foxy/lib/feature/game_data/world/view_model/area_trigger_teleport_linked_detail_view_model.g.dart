// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'area_trigger_teleport_linked_detail_view_model.dart';

mixin _AreaTriggerTeleportLinkedDetailViewModelMixin on FieldControllerMixin {
  final _repository = GetIt.instance.get<AreaTriggerTeleportRepository>();

  final linkKey = signal<int?>(null);

  final editingKey = signal<int?>(null);

  final entity = signal<AreaTriggerTeleportEntity?>(null);

  final loading = signal(false);

  final submitting = signal(false);

  final errorMessage = signal<String?>(null);
  FoxyMessage? lastRefreshFailure;
  final refreshError = signal<String?>(null);

  late final idController = registerController(IntFieldController());
  String? _nameOriginal;
  late final nameController = registerController(StringFieldController());
  late final targetMapController = registerController(IntFieldController());
  late final targetPositionXController = registerController(
    DoubleFieldController(),
  );
  late final targetPositionYController = registerController(
    DoubleFieldController(),
  );
  late final targetPositionZController = registerController(
    DoubleFieldController(),
  );
  late final targetOrientationController = registerController(
    DoubleFieldController(),
  );

  void _afterApplyCandidate(AreaTriggerTeleportEntity areaTriggerTeleport) {}

  void _applyCandidate(AreaTriggerTeleportEntity areaTriggerTeleport) {
    idController.init(areaTriggerTeleport.id);
    _nameOriginal = areaTriggerTeleport.name;
    nameController.init(areaTriggerTeleport.name ?? '');
    targetMapController.init(areaTriggerTeleport.targetMap);
    targetPositionXController.init(areaTriggerTeleport.targetPositionX);
    targetPositionYController.init(areaTriggerTeleport.targetPositionY);
    targetPositionZController.init(areaTriggerTeleport.targetPositionZ);
    targetOrientationController.init(areaTriggerTeleport.targetOrientation);
    _afterApplyCandidate(areaTriggerTeleport);
  }

  AreaTriggerTeleportEntity _collectCandidate() {
    final nameText = nameController.collect();
    return AreaTriggerTeleportEntity(
      id: idController.collect(),
      name: nameText.isEmpty && _nameOriginal != '' ? null : nameText,
      targetMap: targetMapController.collect(),
      targetPositionX: targetPositionXController.collect(),
      targetPositionY: targetPositionYController.collect(),
      targetPositionZ: targetPositionZController.collect(),
      targetOrientation: targetOrientationController.collect(),
    );
  }

  int _refreshToken = 0;
  int _linkToken = 0;

  @override
  bool get canSave => !loading.value && entity.value != null;

  @override
  String get formTableName => 'areatrigger_teleport';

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
    if (linkSnapshot == null || !canSave) {
      throw LinkNotLoadedException('link record not loaded');
    }
    final linkToken = _linkToken;
    final candidate = _collectCandidate();
    final originalKey = editingKey.value;
    submitting.value = true;
    errorMessage.value = null;
    try {
      if (originalKey == null) {
        await _repository.storeAreaTriggerTeleport(candidate);
      } else {
        await _repository.updateAreaTriggerTeleport(originalKey, candidate);
      }
      final action = originalKey == null
          ? ActivityActionType.create
          : ActivityActionType.update;
      try {
        await _logActivity(action, candidate.id);
      } catch (_) {
        // Activity log is best-effort; failure (e.g. not registered in
        // tests) must not affect the main flow.
      }
      if (linkToken != _linkToken || linkKey.value != linkSnapshot) {
        return;
      }
      entity.value = candidate;
      editingKey.value = candidate.id;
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
  /// the single ActivityLogListener aspect. The default resolves the
  /// record's name from the database via the generated query layer
  /// (pass [record] to skip the lookup, e.g. after a delete); override
  /// in the hand-written class when the business log content differs.
  Future<void> _logActivity(
    ActivityActionType action,
    int key, [
    AreaTriggerTeleportEntity? record,
  ]) async {
    final resolved = record ?? await _repository.getAreaTriggerTeleport(key);
    final entityName = resolved == null
        ? key.toString()
        : resolved.name?.isNotEmpty == true
        ? resolved.name!
        : key.toString();
    EntityWrittenEvent.publish(
      GetIt.instance.get<EventBus>(),
      ActivityLogEntity(
        module: 'areatrigger_teleport',
        actionType: action,
        entityName: entityName,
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
    lastRefreshFailure = null;
    refreshError.value = null;
    try {
      final existing = await _repository.getAreaTriggerTeleport(linkSnapshot);
      if (token != _refreshToken || isDisposed) return;
      final candidate =
          existing ?? await _repository.createAreaTriggerTeleport(linkSnapshot);
      if (token != _refreshToken || isDisposed) return;
      entity.value = candidate;
      editingKey.value = existing == null ? null : linkSnapshot;
      _applyCandidate(candidate);
    } catch (error, stackTrace) {
      if (token != _refreshToken || isDisposed) return;
      entity.value = null;
      final failure = FoxyExceptions.describe(error);
      lastRefreshFailure = failure;
      errorMessage.value = FoxyTexts.chinese.resolve(failure);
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
