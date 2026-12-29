// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_random_properties_detail_view_model.dart';

mixin _ItemRandomPropertiesDetailViewModelMixin on FieldControllerMixin {
  final _repository = GetIt.instance.get<ItemRandomPropertiesRepository>();

  final entity = signal<ItemRandomPropertiesEntity?>(null);

  final persistedKey = signal<int?>(null);

  final loading = signal(false);

  final submitting = signal(false);

  final errorMessage = signal<FoxyMessage?>(null);

  late final idController = registerController(IntFieldController());
  late final nameController = registerController(StringFieldController());
  late final enchantment0Controller = registerController(IntFieldController());
  late final enchantment1Controller = registerController(IntFieldController());
  late final enchantment2Controller = registerController(IntFieldController());
  late final enchantment3Controller = registerController(IntFieldController());
  late final enchantment4Controller = registerController(IntFieldController());
  late final nameLangEnUSController = registerController(
    StringFieldController(),
  );
  late final nameLangKoKRController = registerController(
    StringFieldController(),
  );
  late final nameLangFrFRController = registerController(
    StringFieldController(),
  );
  late final nameLangDeDEController = registerController(
    StringFieldController(),
  );
  late final nameLangZhCNController = registerController(
    StringFieldController(),
  );
  late final nameLangZhTWController = registerController(
    StringFieldController(),
  );
  late final nameLangEsESController = registerController(
    StringFieldController(),
  );
  late final nameLangEsMXController = registerController(
    StringFieldController(),
  );
  late final nameLangRuRUController = registerController(
    StringFieldController(),
  );
  late final nameLangJaJPController = registerController(
    StringFieldController(),
  );
  late final nameLangPtPTController = registerController(
    StringFieldController(),
  );
  late final nameLangPtBRController = registerController(
    StringFieldController(),
  );
  late final nameLangItITController = registerController(
    StringFieldController(),
  );
  late final nameLangUnk1Controller = registerController(
    StringFieldController(),
  );
  late final nameLangUnk2Controller = registerController(
    StringFieldController(),
  );
  late final nameLangUnk3Controller = registerController(
    StringFieldController(),
  );
  late final nameLangFlagsController = registerController(IntFieldController());

  @override
  bool get canSave => !loading.value && entity.value != null;

  @override
  String get formTableName => 'foxy.dbc_item_random_properties';

  void dispose() {
    disposeControllers();
  }

  Future<void> initSignals({int? key}) async {
    loading.value = true;
    errorMessage.value = null;
    try {
      if (key == null) {
        final blank = await _repository.createItemRandomProperties();
        if (isDisposed) return;
        entity.value = blank;
        _applyCandidate(blank);
        persistedKey.value = null;
        return;
      }
      final result = await _repository.getItemRandomProperties(key);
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
        final storedKey = await _repository.storeItemRandomProperties(
          candidate,
        );
        persistedKey.value = storedKey;
        if (storedKey != candidate.id) {
          candidate = candidate.copyWith(id: storedKey);
          applyStoredKey(idController, storedKey);
        }
      } else {
        await _repository.updateItemRandomProperties(originalKey, candidate);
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

  void _afterApplyCandidate(ItemRandomPropertiesEntity itemRandomProperties) {}

  void _applyCandidate(ItemRandomPropertiesEntity itemRandomProperties) {
    idController.init(itemRandomProperties.id);
    nameController.init(itemRandomProperties.name);
    enchantment0Controller.init(itemRandomProperties.enchantment0);
    enchantment1Controller.init(itemRandomProperties.enchantment1);
    enchantment2Controller.init(itemRandomProperties.enchantment2);
    enchantment3Controller.init(itemRandomProperties.enchantment3);
    enchantment4Controller.init(itemRandomProperties.enchantment4);
    nameLangEnUSController.init(itemRandomProperties.nameLangEnUS);
    nameLangKoKRController.init(itemRandomProperties.nameLangKoKR);
    nameLangFrFRController.init(itemRandomProperties.nameLangFrFR);
    nameLangDeDEController.init(itemRandomProperties.nameLangDeDE);
    nameLangZhCNController.init(itemRandomProperties.nameLangZhCN);
    nameLangZhTWController.init(itemRandomProperties.nameLangZhTW);
    nameLangEsESController.init(itemRandomProperties.nameLangEsES);
    nameLangEsMXController.init(itemRandomProperties.nameLangEsMX);
    nameLangRuRUController.init(itemRandomProperties.nameLangRuRU);
    nameLangJaJPController.init(itemRandomProperties.nameLangJaJP);
    nameLangPtPTController.init(itemRandomProperties.nameLangPtPT);
    nameLangPtBRController.init(itemRandomProperties.nameLangPtBR);
    nameLangItITController.init(itemRandomProperties.nameLangItIT);
    nameLangUnk1Controller.init(itemRandomProperties.nameLangUnk1);
    nameLangUnk2Controller.init(itemRandomProperties.nameLangUnk2);
    nameLangUnk3Controller.init(itemRandomProperties.nameLangUnk3);
    nameLangFlagsController.init(itemRandomProperties.nameLangFlags);
    _afterApplyCandidate(itemRandomProperties);
  }

  ItemRandomPropertiesEntity _collectCandidate() {
    return ItemRandomPropertiesEntity(
      id: idController.collect(),
      name: nameController.collect(),
      enchantment0: enchantment0Controller.collect(),
      enchantment1: enchantment1Controller.collect(),
      enchantment2: enchantment2Controller.collect(),
      enchantment3: enchantment3Controller.collect(),
      enchantment4: enchantment4Controller.collect(),
      nameLangEnUS: nameLangEnUSController.collect(),
      nameLangKoKR: nameLangKoKRController.collect(),
      nameLangFrFR: nameLangFrFRController.collect(),
      nameLangDeDE: nameLangDeDEController.collect(),
      nameLangZhCN: nameLangZhCNController.collect(),
      nameLangZhTW: nameLangZhTWController.collect(),
      nameLangEsES: nameLangEsESController.collect(),
      nameLangEsMX: nameLangEsMXController.collect(),
      nameLangRuRU: nameLangRuRUController.collect(),
      nameLangJaJP: nameLangJaJPController.collect(),
      nameLangPtPT: nameLangPtPTController.collect(),
      nameLangPtBR: nameLangPtBRController.collect(),
      nameLangItIT: nameLangItITController.collect(),
      nameLangUnk1: nameLangUnk1Controller.collect(),
      nameLangUnk2: nameLangUnk2Controller.collect(),
      nameLangUnk3: nameLangUnk3Controller.collect(),
      nameLangFlags: nameLangFlagsController.collect(),
    );
  }

  /// Fires the activity-log event after a write; persistence is handled by
  /// the single ActivityLogListener aspect.
  void _logActivity(
    ActivityActionType action,
    ItemRandomPropertiesEntity itemRandomProperties,
  ) {
    EntityWrittenEvent.publish(
      GetIt.instance.get<EventBus>(),
      ActivityLogEntity(
        module: 'dbc_item_random_properties',
        actionType: action,
        entityName: itemRandomProperties.name,
        createdAt: DateTime.now(),
      ),
    );
  }
}
