// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'disenchant_loot_template_detail_view_model.dart';

mixin _DisenchantLootTemplateDetailViewModelMixin on FieldControllerMixin {
  final _repository = GetIt.instance.get<DisenchantLootTemplateRepository>();

  final entity = signal<DisenchantLootTemplateEntity?>(null);

  final persistedKey = signal<DisenchantLootTemplateKey?>(null);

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
  String get formTableName => 'disenchant_loot_template';

  void dispose() {
    disposeControllers();
  }

  Future<void> initSignals({DisenchantLootTemplateKey? key}) async {
    loading.value = true;
    errorMessage.value = null;
    try {
      if (key == null) {
        final blank = await _repository.createDisenchantLootTemplate();
        if (isDisposed) return;
        entity.value = blank;
        _applyCandidate(blank);
        persistedKey.value = null;
        return;
      }
      final result = await _repository.getDisenchantLootTemplate(key);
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
        final _ = await _repository.storeDisenchantLootTemplate(candidate);
        persistedKey.value = DisenchantLootTemplateKey.fromEntity(candidate);
      } else {
        await _repository.updateDisenchantLootTemplate(originalKey, candidate);
        persistedKey.value = DisenchantLootTemplateKey.fromEntity(candidate);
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
    DisenchantLootTemplateEntity disenchantLootTemplate,
  ) {}

  void _applyCandidate(DisenchantLootTemplateEntity disenchantLootTemplate) {
    entryController.init(disenchantLootTemplate.entry);
    itemController.init(disenchantLootTemplate.item);
    referenceController.init(disenchantLootTemplate.reference);
    chanceController.init(disenchantLootTemplate.chance);
    questRequiredController.init(disenchantLootTemplate.questRequired ? 1 : 0);
    lootModeController.init(disenchantLootTemplate.lootMode);
    groupIdController.init(disenchantLootTemplate.groupId);
    minCountController.init(disenchantLootTemplate.minCount);
    maxCountController.init(disenchantLootTemplate.maxCount);
    commentController.init(disenchantLootTemplate.comment);
    _afterApplyCandidate(disenchantLootTemplate);
  }

  DisenchantLootTemplateEntity _collectCandidate() {
    return DisenchantLootTemplateEntity(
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
    DisenchantLootTemplateEntity disenchantLootTemplate,
  ) {
    EntityWrittenEvent.publish(
      GetIt.instance.get<EventBus>(),
      ActivityLogEntity(
        module: 'disenchant_loot_template',
        actionType: action,
        entityName: 'DisenchantLootTemplate',
        createdAt: DateTime.now(),
      ),
    );
  }
}
