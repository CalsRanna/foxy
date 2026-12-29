// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_random_suffix_detail_view_model.dart';

mixin _ItemRandomSuffixDetailViewModelMixin on FieldControllerMixin {
  final _repository = GetIt.instance.get<ItemRandomSuffixRepository>();

  final entity = signal<ItemRandomSuffixEntity?>(null);

  final persistedKey = signal<int?>(null);

  final loading = signal(false);

  final submitting = signal(false);

  final errorMessage = signal<FoxyMessage?>(null);

  late final idController = registerController(IntFieldController());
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
  late final internalNameController = registerController(
    StringFieldController(),
  );
  late final enchantment0Controller = registerController(IntFieldController());
  late final enchantment1Controller = registerController(IntFieldController());
  late final enchantment2Controller = registerController(IntFieldController());
  late final enchantment3Controller = registerController(IntFieldController());
  late final enchantment4Controller = registerController(IntFieldController());
  late final allocationPct0Controller = registerController(
    IntFieldController(),
  );
  late final allocationPct1Controller = registerController(
    IntFieldController(),
  );
  late final allocationPct2Controller = registerController(
    IntFieldController(),
  );
  late final allocationPct3Controller = registerController(
    IntFieldController(),
  );
  late final allocationPct4Controller = registerController(
    IntFieldController(),
  );

  @override
  bool get canSave => !loading.value && entity.value != null;

  @override
  String get formTableName => 'foxy.dbc_item_random_suffix';

  void dispose() {
    disposeControllers();
  }

  Future<void> initSignals({int? key}) async {
    loading.value = true;
    errorMessage.value = null;
    try {
      if (key == null) {
        final blank = await _repository.createItemRandomSuffix();
        if (isDisposed) return;
        entity.value = blank;
        _applyCandidate(blank);
        persistedKey.value = null;
        return;
      }
      final result = await _repository.getItemRandomSuffix(key);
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
        final storedKey = await _repository.storeItemRandomSuffix(candidate);
        persistedKey.value = storedKey;
        if (storedKey != candidate.id) {
          candidate = candidate.copyWith(id: storedKey);
          applyStoredKey(idController, storedKey);
        }
      } else {
        await _repository.updateItemRandomSuffix(originalKey, candidate);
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

  void _afterApplyCandidate(ItemRandomSuffixEntity itemRandomSuffix) {}

  void _applyCandidate(ItemRandomSuffixEntity itemRandomSuffix) {
    idController.init(itemRandomSuffix.id);
    nameLangEnUSController.init(itemRandomSuffix.nameLangEnUS);
    nameLangKoKRController.init(itemRandomSuffix.nameLangKoKR);
    nameLangFrFRController.init(itemRandomSuffix.nameLangFrFR);
    nameLangDeDEController.init(itemRandomSuffix.nameLangDeDE);
    nameLangZhCNController.init(itemRandomSuffix.nameLangZhCN);
    nameLangZhTWController.init(itemRandomSuffix.nameLangZhTW);
    nameLangEsESController.init(itemRandomSuffix.nameLangEsES);
    nameLangEsMXController.init(itemRandomSuffix.nameLangEsMX);
    nameLangRuRUController.init(itemRandomSuffix.nameLangRuRU);
    nameLangJaJPController.init(itemRandomSuffix.nameLangJaJP);
    nameLangPtPTController.init(itemRandomSuffix.nameLangPtPT);
    nameLangPtBRController.init(itemRandomSuffix.nameLangPtBR);
    nameLangItITController.init(itemRandomSuffix.nameLangItIT);
    nameLangUnk1Controller.init(itemRandomSuffix.nameLangUnk1);
    nameLangUnk2Controller.init(itemRandomSuffix.nameLangUnk2);
    nameLangUnk3Controller.init(itemRandomSuffix.nameLangUnk3);
    nameLangFlagsController.init(itemRandomSuffix.nameLangFlags);
    internalNameController.init(itemRandomSuffix.internalName);
    enchantment0Controller.init(itemRandomSuffix.enchantment0);
    enchantment1Controller.init(itemRandomSuffix.enchantment1);
    enchantment2Controller.init(itemRandomSuffix.enchantment2);
    enchantment3Controller.init(itemRandomSuffix.enchantment3);
    enchantment4Controller.init(itemRandomSuffix.enchantment4);
    allocationPct0Controller.init(itemRandomSuffix.allocationPct0);
    allocationPct1Controller.init(itemRandomSuffix.allocationPct1);
    allocationPct2Controller.init(itemRandomSuffix.allocationPct2);
    allocationPct3Controller.init(itemRandomSuffix.allocationPct3);
    allocationPct4Controller.init(itemRandomSuffix.allocationPct4);
    _afterApplyCandidate(itemRandomSuffix);
  }

  ItemRandomSuffixEntity _collectCandidate() {
    return ItemRandomSuffixEntity(
      id: idController.collect(),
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
      internalName: internalNameController.collect(),
      enchantment0: enchantment0Controller.collect(),
      enchantment1: enchantment1Controller.collect(),
      enchantment2: enchantment2Controller.collect(),
      enchantment3: enchantment3Controller.collect(),
      enchantment4: enchantment4Controller.collect(),
      allocationPct0: allocationPct0Controller.collect(),
      allocationPct1: allocationPct1Controller.collect(),
      allocationPct2: allocationPct2Controller.collect(),
      allocationPct3: allocationPct3Controller.collect(),
      allocationPct4: allocationPct4Controller.collect(),
    );
  }

  /// Fires the activity-log event after a write; persistence is handled by
  /// the single ActivityLogListener aspect.
  void _logActivity(
    ActivityActionType action,
    ItemRandomSuffixEntity itemRandomSuffix,
  ) {
    EntityWrittenEvent.publish(
      GetIt.instance.get<EventBus>(),
      ActivityLogEntity(
        module: 'dbc_item_random_suffix',
        actionType: action,
        entityName: 'ItemRandomSuffix ${itemRandomSuffix.id}',
        createdAt: DateTime.now(),
      ),
    );
  }
}
