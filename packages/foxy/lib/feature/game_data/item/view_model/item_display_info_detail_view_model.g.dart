// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_display_info_detail_view_model.dart';

mixin _ItemDisplayInfoDetailViewModelMixin on FieldControllerMixin {
  final _repository = GetIt.instance.get<ItemDisplayInfoRepository>();

  final entity = signal<ItemDisplayInfoEntity?>(null);

  final persistedKey = signal<int?>(null);

  final loading = signal(false);

  final submitting = signal(false);

  final errorMessage = signal<FoxyMessage?>(null);

  late final idController = registerController(IntFieldController());
  late final modelName0Controller = registerController(StringFieldController());
  late final modelName1Controller = registerController(StringFieldController());
  late final modelTexture0Controller = registerController(
    StringFieldController(),
  );
  late final modelTexture1Controller = registerController(
    StringFieldController(),
  );
  late final inventoryIcon0Controller = registerController(
    StringFieldController(),
  );
  late final inventoryIcon1Controller = registerController(
    StringFieldController(),
  );
  late final geosetGroup0Controller = registerController(IntFieldController());
  late final geosetGroup1Controller = registerController(IntFieldController());
  late final geosetGroup2Controller = registerController(IntFieldController());
  late final flagsController = registerController(IntFieldController());
  late final spellVisualIdController = registerController(IntFieldController());
  late final groupSoundIndexController = registerController(
    IntFieldController(),
  );
  late final helmetGeosetVisId0Controller = registerController(
    IntFieldController(),
  );
  late final helmetGeosetVisId1Controller = registerController(
    IntFieldController(),
  );
  late final texture0Controller = registerController(StringFieldController());
  late final texture1Controller = registerController(StringFieldController());
  late final texture2Controller = registerController(StringFieldController());
  late final texture3Controller = registerController(StringFieldController());
  late final texture4Controller = registerController(StringFieldController());
  late final texture5Controller = registerController(StringFieldController());
  late final texture6Controller = registerController(StringFieldController());
  late final texture7Controller = registerController(StringFieldController());
  late final itemVisualController = registerController(IntFieldController());
  late final particleColorIdController = registerController(
    IntFieldController(),
  );

  @override
  bool get canSave => !loading.value && entity.value != null;

  @override
  String get formTableName => 'foxy.dbc_item_display_info';

  void dispose() {
    disposeControllers();
  }

  Future<void> initSignals({int? key}) async {
    loading.value = true;
    errorMessage.value = null;
    try {
      if (key == null) {
        final blank = await _repository.createItemDisplayInfo();
        if (isDisposed) return;
        entity.value = blank;
        _applyCandidate(blank);
        persistedKey.value = null;
        return;
      }
      final result = await _repository.getItemDisplayInfo(key);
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
        final storedKey = await _repository.storeItemDisplayInfo(candidate);
        persistedKey.value = storedKey;
        if (storedKey != candidate.id) {
          candidate = candidate.copyWith(id: storedKey);
          applyStoredKey(idController, storedKey);
        }
      } else {
        await _repository.updateItemDisplayInfo(originalKey, candidate);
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

  void _afterApplyCandidate(ItemDisplayInfoEntity itemDisplayInfo) {}

  void _applyCandidate(ItemDisplayInfoEntity itemDisplayInfo) {
    idController.init(itemDisplayInfo.id);
    modelName0Controller.init(itemDisplayInfo.modelName0);
    modelName1Controller.init(itemDisplayInfo.modelName1);
    modelTexture0Controller.init(itemDisplayInfo.modelTexture0);
    modelTexture1Controller.init(itemDisplayInfo.modelTexture1);
    inventoryIcon0Controller.init(itemDisplayInfo.inventoryIcon0);
    inventoryIcon1Controller.init(itemDisplayInfo.inventoryIcon1);
    geosetGroup0Controller.init(itemDisplayInfo.geosetGroup0);
    geosetGroup1Controller.init(itemDisplayInfo.geosetGroup1);
    geosetGroup2Controller.init(itemDisplayInfo.geosetGroup2);
    flagsController.init(itemDisplayInfo.flags);
    spellVisualIdController.init(itemDisplayInfo.spellVisualId);
    groupSoundIndexController.init(itemDisplayInfo.groupSoundIndex);
    helmetGeosetVisId0Controller.init(itemDisplayInfo.helmetGeosetVisId0);
    helmetGeosetVisId1Controller.init(itemDisplayInfo.helmetGeosetVisId1);
    texture0Controller.init(itemDisplayInfo.texture0);
    texture1Controller.init(itemDisplayInfo.texture1);
    texture2Controller.init(itemDisplayInfo.texture2);
    texture3Controller.init(itemDisplayInfo.texture3);
    texture4Controller.init(itemDisplayInfo.texture4);
    texture5Controller.init(itemDisplayInfo.texture5);
    texture6Controller.init(itemDisplayInfo.texture6);
    texture7Controller.init(itemDisplayInfo.texture7);
    itemVisualController.init(itemDisplayInfo.itemVisual);
    particleColorIdController.init(itemDisplayInfo.particleColorId);
    _afterApplyCandidate(itemDisplayInfo);
  }

  ItemDisplayInfoEntity _collectCandidate() {
    return ItemDisplayInfoEntity(
      id: idController.collect(),
      modelName0: modelName0Controller.collect(),
      modelName1: modelName1Controller.collect(),
      modelTexture0: modelTexture0Controller.collect(),
      modelTexture1: modelTexture1Controller.collect(),
      inventoryIcon0: inventoryIcon0Controller.collect(),
      inventoryIcon1: inventoryIcon1Controller.collect(),
      geosetGroup0: geosetGroup0Controller.collect(),
      geosetGroup1: geosetGroup1Controller.collect(),
      geosetGroup2: geosetGroup2Controller.collect(),
      flags: flagsController.collect(),
      spellVisualId: spellVisualIdController.collect(),
      groupSoundIndex: groupSoundIndexController.collect(),
      helmetGeosetVisId0: helmetGeosetVisId0Controller.collect(),
      helmetGeosetVisId1: helmetGeosetVisId1Controller.collect(),
      texture0: texture0Controller.collect(),
      texture1: texture1Controller.collect(),
      texture2: texture2Controller.collect(),
      texture3: texture3Controller.collect(),
      texture4: texture4Controller.collect(),
      texture5: texture5Controller.collect(),
      texture6: texture6Controller.collect(),
      texture7: texture7Controller.collect(),
      itemVisual: itemVisualController.collect(),
      particleColorId: particleColorIdController.collect(),
    );
  }

  /// Fires the activity-log event after a write; persistence is handled by
  /// the single ActivityLogListener aspect.
  void _logActivity(
    ActivityActionType action,
    ItemDisplayInfoEntity itemDisplayInfo,
  ) {
    EntityWrittenEvent.publish(
      GetIt.instance.get<EventBus>(),
      ActivityLogEntity(
        module: 'dbc_item_display_info',
        actionType: action,
        entityName: 'ItemDisplayInfo ${itemDisplayInfo.id}',
        createdAt: DateTime.now(),
      ),
    );
  }
}
