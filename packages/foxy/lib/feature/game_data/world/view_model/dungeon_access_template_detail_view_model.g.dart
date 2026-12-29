// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dungeon_access_template_detail_view_model.dart';

mixin _DungeonAccessTemplateDetailViewModelMixin on FieldControllerMixin {
  final _repository = GetIt.instance.get<DungeonAccessTemplateRepository>();

  final entity = signal<DungeonAccessTemplateEntity?>(null);

  final persistedKey = signal<int?>(null);

  final loading = signal(false);

  final submitting = signal(false);

  final errorMessage = signal<FoxyMessage?>(null);

  late final idController = registerController(IntFieldController());
  late final difficultyController = registerController(
    EnumFieldController<int>(fallback: 0),
  );
  late final commentController = registerController(StringFieldController());

  @override
  bool get canSave => !loading.value && entity.value != null;

  @override
  String get formTableName => 'dungeon_access_template';

  void dispose() {
    disposeControllers();
  }

  Future<void> initSignals({int? key}) async {
    loading.value = true;
    errorMessage.value = null;
    try {
      if (key == null) {
        final blank = await _repository.createDungeonAccessTemplate();
        if (isDisposed) return;
        entity.value = blank;
        _applyCandidate(blank);
        persistedKey.value = null;
        return;
      }
      final result = await _repository.getDungeonAccessTemplate(key);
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
        final storedKey = await _repository.storeDungeonAccessTemplate(
          candidate,
        );
        persistedKey.value = storedKey;
        if (storedKey != candidate.id) {
          candidate = candidate.copyWith(id: storedKey);
          applyStoredKey(idController, storedKey);
        }
      } else {
        await _repository.updateDungeonAccessTemplate(originalKey, candidate);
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

  void _afterApplyCandidate(
    DungeonAccessTemplateEntity dungeonAccessTemplate,
  ) {}

  void _applyCandidate(DungeonAccessTemplateEntity dungeonAccessTemplate) {
    idController.init(dungeonAccessTemplate.id);
    difficultyController.init(dungeonAccessTemplate.difficulty);
    commentController.init(dungeonAccessTemplate.comment ?? '');
    _afterApplyCandidate(dungeonAccessTemplate);
  }

  DungeonAccessTemplateEntity _collectCandidate() {
    final commentText = commentController.collect();
    return DungeonAccessTemplateEntity(
      id: idController.collect(),
      difficulty: difficultyController.collect(),
      comment: commentText.isEmpty && entity.value?.comment != ''
          ? null
          : commentText,
    );
  }

  /// Fires the activity-log event after a write; persistence is handled by
  /// the single ActivityLogListener aspect.
  void _logActivity(
    ActivityActionType action,
    DungeonAccessTemplateEntity dungeonAccessTemplate,
  ) {
    EntityWrittenEvent.publish(
      GetIt.instance.get<EventBus>(),
      ActivityLogEntity(
        module: 'dungeon_access_template',
        actionType: action,
        entityName: 'DungeonAccessTemplate ${dungeonAccessTemplate.id}',
        createdAt: DateTime.now(),
      ),
    );
  }
}
