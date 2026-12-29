// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_object_loot_template_detail_view_model.dart';

mixin _GameObjectLootTemplateDetailViewModelMixin on FieldControllerMixin {
  final _repository = GetIt.instance.get<GameObjectLootTemplateRepository>();

  final entity = signal<GameObjectLootTemplateEntity?>(null);

  final persistedKey = signal<GameObjectLootTemplateKey?>(null);

  final loading = signal(false);

  final submitting = signal(false);

  final errorMessage = signal<FoxyMessage?>(null);

  late final entryController = registerController(IntFieldController());
  late final itemController = registerController(IntFieldController());
  late final referenceController = registerController(IntFieldController());
  late final chanceController = registerController(DoubleFieldController());
  late final questRequiredController = registerController(
    EnumFieldController<int>(fallback: 0),
  );
  late final lootModeController = registerController(FlagFieldController());
  late final groupIdController = registerController(IntFieldController());
  late final minCountController = registerController(IntFieldController());
  late final maxCountController = registerController(IntFieldController());
  late final commentController = registerController(StringFieldController());

  @override
  bool get canSave => !loading.value && entity.value != null;

  @override
  String get formTableName => 'gameobject_loot_template';

  void dispose() {
    disposeControllers();
  }

  Future<void> initSignals({GameObjectLootTemplateKey? key}) async {
    loading.value = true;
    errorMessage.value = null;
    try {
      if (key == null) {
        final blank = await _repository.createGameObjectLootTemplate();
        if (isDisposed) return;
        entity.value = blank;
        _applyCandidate(blank);
        persistedKey.value = null;
        return;
      }
      final result = await _repository.getGameObjectLootTemplate(key);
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
        final _ = await _repository.storeGameObjectLootTemplate(candidate);
        persistedKey.value = GameObjectLootTemplateKey.fromEntity(candidate);
      } else {
        await _repository.updateGameObjectLootTemplate(originalKey, candidate);
        persistedKey.value = GameObjectLootTemplateKey.fromEntity(candidate);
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
    GameObjectLootTemplateEntity gameObjectLootTemplate,
  ) {}

  void _applyCandidate(GameObjectLootTemplateEntity gameObjectLootTemplate) {
    entryController.init(gameObjectLootTemplate.entry);
    itemController.init(gameObjectLootTemplate.item);
    referenceController.init(gameObjectLootTemplate.reference);
    chanceController.init(gameObjectLootTemplate.chance);
    questRequiredController.init(gameObjectLootTemplate.questRequired ? 1 : 0);
    lootModeController.init(gameObjectLootTemplate.lootMode);
    groupIdController.init(gameObjectLootTemplate.groupId);
    minCountController.init(gameObjectLootTemplate.minCount);
    maxCountController.init(gameObjectLootTemplate.maxCount);
    commentController.init(gameObjectLootTemplate.comment);
    _afterApplyCandidate(gameObjectLootTemplate);
  }

  GameObjectLootTemplateEntity _collectCandidate() {
    return GameObjectLootTemplateEntity(
      entry: entryController.collect(),
      item: itemController.collect(),
      reference: referenceController.collect(),
      chance: chanceController.collect(),
      questRequired: questRequiredController.collect() == 1,
      lootMode: lootModeController.collect(),
      groupId: groupIdController.collect(),
      minCount: minCountController.collect(),
      maxCount: maxCountController.collect(),
      comment: commentController.collect(),
    );
  }

  /// Fires the activity-log event after a write; persistence is handled by
  /// the single ActivityLogListener aspect.
  void _logActivity(
    ActivityActionType action,
    GameObjectLootTemplateEntity gameObjectLootTemplate,
  ) {
    EntityWrittenEvent.publish(
      GetIt.instance.get<EventBus>(),
      ActivityLogEntity(
        module: 'gameobject_loot_template',
        actionType: action,
        entityName: 'GameObjectLootTemplate',
        createdAt: DateTime.now(),
      ),
    );
  }
}
