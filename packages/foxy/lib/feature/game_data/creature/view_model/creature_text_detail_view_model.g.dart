// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'creature_text_detail_view_model.dart';

mixin _CreatureTextDetailViewModelMixin on FieldControllerMixin {
  final _repository = GetIt.instance.get<CreatureTextRepository>();

  final entity = signal<CreatureTextEntity?>(null);

  final persistedKey = signal<CreatureTextKey?>(null);

  final loading = signal(false);

  final submitting = signal(false);

  final errorMessage = signal<FoxyMessage?>(null);

  late final creatureIdController = registerController(IntFieldController());
  late final groupIdController = registerController(IntFieldController());
  late final idController = registerController(IntFieldController());
  late final textController = registerController(StringFieldController());
  late final typeController = registerController(
    EnumFieldController<int>(fallback: 12),
  );
  late final languageController = registerController(
    EnumFieldController<int>(fallback: 0),
  );
  late final probabilityController = registerController(
    DoubleFieldController(),
  );
  late final emoteController = registerController(IntFieldController());
  late final durationController = registerController(IntFieldController());
  late final soundController = registerController(IntFieldController());
  late final broadcastTextIdController = registerController(
    IntFieldController(),
  );
  late final textRangeController = registerController(
    EnumFieldController<int>(fallback: 0),
  );
  late final commentController = registerController(StringFieldController());

  @override
  bool get canSave => !loading.value && entity.value != null;

  @override
  String get formTableName => 'creature_text';

  void dispose() {
    disposeControllers();
  }

  Future<void> initSignals({CreatureTextKey? key}) async {
    loading.value = true;
    errorMessage.value = null;
    try {
      if (key == null) {
        final blank = await _repository.createCreatureText();
        if (isDisposed) return;
        entity.value = blank;
        _applyCandidate(blank);
        persistedKey.value = null;
        return;
      }
      final result = await _repository.getCreatureText(key);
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
        final storedKey = await _repository.storeCreatureText(candidate);
        persistedKey.value = storedKey;
        if (storedKey.id != candidate.id) {
          candidate = candidate.copyWith(id: storedKey.id);
          applyStoredKey(idController, storedKey.id);
        }
      } else {
        await _repository.updateCreatureText(originalKey, candidate);
        persistedKey.value = CreatureTextKey.fromEntity(candidate);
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

  void _afterApplyCandidate(CreatureTextEntity creatureText) {}

  void _applyCandidate(CreatureTextEntity creatureText) {
    creatureIdController.init(creatureText.creatureId);
    groupIdController.init(creatureText.groupId);
    idController.init(creatureText.id);
    textController.init(creatureText.text);
    typeController.init(creatureText.type);
    languageController.init(creatureText.language);
    probabilityController.init(creatureText.probability);
    emoteController.init(creatureText.emote);
    durationController.init(creatureText.duration);
    soundController.init(creatureText.sound);
    broadcastTextIdController.init(creatureText.broadcastTextId);
    textRangeController.init(creatureText.textRange);
    commentController.init(creatureText.comment);
    _afterApplyCandidate(creatureText);
  }

  CreatureTextEntity _collectCandidate() {
    return CreatureTextEntity(
      creatureId: creatureIdController.collect(),
      groupId: groupIdController.collect(),
      id: idController.collect(),
      text: textController.collect(),
      type: typeController.collect(),
      language: languageController.collect(),
      probability: probabilityController.collect(),
      emote: emoteController.collect(),
      duration: durationController.collect(),
      sound: soundController.collect(),
      broadcastTextId: broadcastTextIdController.collect(),
      textRange: textRangeController.collect(),
      comment: commentController.collect(),
    );
  }

  /// Fires the activity-log event after a write; persistence is handled by
  /// the single ActivityLogListener aspect.
  void _logActivity(
    ActivityActionType action,
    CreatureTextEntity creatureText,
  ) {
    EntityWrittenEvent.publish(
      GetIt.instance.get<EventBus>(),
      ActivityLogEntity(
        module: 'creature_text',
        actionType: action,
        entityName: 'CreatureText',
        createdAt: DateTime.now(),
      ),
    );
  }
}
