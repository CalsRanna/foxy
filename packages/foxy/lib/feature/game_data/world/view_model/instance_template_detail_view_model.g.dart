// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'instance_template_detail_view_model.dart';

mixin _InstanceTemplateDetailViewModelMixin on FieldControllerMixin {
  final _repository = GetIt.instance.get<InstanceTemplateRepository>();

  final entity = signal<InstanceTemplateEntity?>(null);

  final persistedKey = signal<int?>(null);

  final loading = signal(false);

  final submitting = signal(false);

  final errorMessage = signal<FoxyMessage?>(null);

  late final mapController = registerController(IntFieldController());
  late final parentController = registerController(IntFieldController());
  late final scriptController = registerController(StringFieldController());
  late final allowMountController = registerController(
    EnumFieldController<int>(fallback: 0),
  );

  @override
  bool get canSave => !loading.value && entity.value != null;

  @override
  String get formTableName => 'instance_template';

  void dispose() {
    disposeControllers();
  }

  Future<void> initSignals({int? key}) async {
    loading.value = true;
    errorMessage.value = null;
    try {
      if (key == null) {
        final blank = await _repository.createInstanceTemplate();
        if (isDisposed) return;
        entity.value = blank;
        _applyCandidate(blank);
        persistedKey.value = null;
        return;
      }
      final result = await _repository.getInstanceTemplate(key);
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
        final storedKey = await _repository.storeInstanceTemplate(candidate);
        persistedKey.value = storedKey;
        if (storedKey != candidate.map) {
          candidate = candidate.copyWith(map: storedKey);
          applyStoredKey(mapController, storedKey);
        }
      } else {
        await _repository.updateInstanceTemplate(originalKey, candidate);
        persistedKey.value = candidate.map;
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

  void _afterApplyCandidate(InstanceTemplateEntity instanceTemplate) {}

  void _applyCandidate(InstanceTemplateEntity instanceTemplate) {
    mapController.init(instanceTemplate.map);
    parentController.init(instanceTemplate.parent);
    scriptController.init(instanceTemplate.script);
    allowMountController.init(instanceTemplate.allowMount);
    _afterApplyCandidate(instanceTemplate);
  }

  InstanceTemplateEntity _collectCandidate() {
    return InstanceTemplateEntity(
      map: mapController.collect(),
      parent: parentController.collect(),
      script: scriptController.collect(),
      allowMount: allowMountController.collect(),
    );
  }

  /// Fires the activity-log event after a write; persistence is handled by
  /// the single ActivityLogListener aspect.
  void _logActivity(
    ActivityActionType action,
    InstanceTemplateEntity instanceTemplate,
  ) {
    EntityWrittenEvent.publish(
      GetIt.instance.get<EventBus>(),
      ActivityLogEntity(
        module: 'instance_template',
        actionType: action,
        entityName: 'InstanceTemplate ${instanceTemplate.map}',
        createdAt: DateTime.now(),
      ),
    );
  }
}
