// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pickpocketing_loot_template_detail_view_model.dart';

mixin _PickpocketingLootTemplateDetailViewModelMixin on FieldControllerMixin {
  final _repository = GetIt.instance.get<PickpocketingLootTemplateRepository>();

  final entity = signal<PickpocketingLootTemplateEntity?>(null);

  final persistedKey = signal<PickpocketingLootTemplateKey?>(null);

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
  String get formTableName => 'pickpocketing_loot_template';

  void dispose() {
    disposeControllers();
  }

  Future<void> initSignals({PickpocketingLootTemplateKey? key}) async {
    loading.value = true;
    errorMessage.value = null;
    try {
      if (key == null) {
        final blank = await _repository.createPickpocketingLootTemplate();
        if (isDisposed) return;
        entity.value = blank;
        _applyCandidate(blank);
        persistedKey.value = null;
        return;
      }
      final result = await _repository.getPickpocketingLootTemplate(key);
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
        final _ = await _repository.storePickpocketingLootTemplate(candidate);
        persistedKey.value = PickpocketingLootTemplateKey.fromEntity(candidate);
      } else {
        await _repository.updatePickpocketingLootTemplate(
          originalKey,
          candidate,
        );
        persistedKey.value = PickpocketingLootTemplateKey.fromEntity(candidate);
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
    PickpocketingLootTemplateEntity pickpocketingLootTemplate,
  ) {}

  void _applyCandidate(
    PickpocketingLootTemplateEntity pickpocketingLootTemplate,
  ) {
    entryController.init(pickpocketingLootTemplate.entry);
    itemController.init(pickpocketingLootTemplate.item);
    referenceController.init(pickpocketingLootTemplate.reference);
    chanceController.init(pickpocketingLootTemplate.chance);
    questRequiredController.init(
      pickpocketingLootTemplate.questRequired ? 1 : 0,
    );
    lootModeController.init(pickpocketingLootTemplate.lootMode);
    groupIdController.init(pickpocketingLootTemplate.groupId);
    minCountController.init(pickpocketingLootTemplate.minCount);
    maxCountController.init(pickpocketingLootTemplate.maxCount);
    commentController.init(pickpocketingLootTemplate.comment);
    _afterApplyCandidate(pickpocketingLootTemplate);
  }

  PickpocketingLootTemplateEntity _collectCandidate() {
    return PickpocketingLootTemplateEntity(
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
    PickpocketingLootTemplateEntity pickpocketingLootTemplate,
  ) {
    EntityWrittenEvent.publish(
      GetIt.instance.get<EventBus>(),
      ActivityLogEntity(
        module: 'pickpocketing_loot_template',
        actionType: action,
        entityName: 'PickpocketingLootTemplate',
        createdAt: DateTime.now(),
      ),
    );
  }
}
