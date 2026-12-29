// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_enchantment_template_detail_view_model.dart';

mixin _ItemEnchantmentTemplateDetailViewModelMixin on FieldControllerMixin {
  final _repository = GetIt.instance.get<ItemEnchantmentTemplateRepository>();

  final entity = signal<ItemEnchantmentTemplateEntity?>(null);

  final persistedKey = signal<ItemEnchantmentTemplateKey?>(null);

  final loading = signal(false);

  final submitting = signal(false);

  final errorMessage = signal<FoxyMessage?>(null);

  late final entryController = registerController(IntFieldController());
  late final enchController = registerController(IntFieldController());
  late final chanceController = registerController(DoubleFieldController());

  @override
  bool get canSave => !loading.value && entity.value != null;

  @override
  String get formTableName => 'item_enchantment_template';

  void dispose() {
    disposeControllers();
  }

  Future<void> initSignals({ItemEnchantmentTemplateKey? key}) async {
    loading.value = true;
    errorMessage.value = null;
    try {
      if (key == null) {
        final blank = await _repository.createItemEnchantmentTemplate();
        if (isDisposed) return;
        entity.value = blank;
        _applyCandidate(blank);
        persistedKey.value = null;
        return;
      }
      final result = await _repository.getItemEnchantmentTemplate(key);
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
        final _ = await _repository.storeItemEnchantmentTemplate(candidate);
        persistedKey.value = ItemEnchantmentTemplateKey.fromEntity(candidate);
      } else {
        await _repository.updateItemEnchantmentTemplate(originalKey, candidate);
        persistedKey.value = ItemEnchantmentTemplateKey.fromEntity(candidate);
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
    ItemEnchantmentTemplateEntity itemEnchantmentTemplate,
  ) {}

  void _applyCandidate(ItemEnchantmentTemplateEntity itemEnchantmentTemplate) {
    entryController.init(itemEnchantmentTemplate.entry);
    enchController.init(itemEnchantmentTemplate.ench);
    chanceController.init(itemEnchantmentTemplate.chance);
    _afterApplyCandidate(itemEnchantmentTemplate);
  }

  ItemEnchantmentTemplateEntity _collectCandidate() {
    return ItemEnchantmentTemplateEntity(
      entry: entryController.collect(),
      ench: enchController.collect(),
      chance: chanceController.collect(),
    );
  }

  /// Fires the activity-log event after a write; persistence is handled by
  /// the single ActivityLogListener aspect.
  void _logActivity(
    ActivityActionType action,
    ItemEnchantmentTemplateEntity itemEnchantmentTemplate,
  ) {
    EntityWrittenEvent.publish(
      GetIt.instance.get<EventBus>(),
      ActivityLogEntity(
        module: 'item_enchantment_template',
        actionType: action,
        entityName: 'ItemEnchantmentTemplate',
        createdAt: DateTime.now(),
      ),
    );
  }
}
