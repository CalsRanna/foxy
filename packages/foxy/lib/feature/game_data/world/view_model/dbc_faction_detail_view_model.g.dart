// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dbc_faction_detail_view_model.dart';

mixin _DbcFactionDetailViewModelMixin on FieldControllerMixin {
  final _repository = GetIt.instance.get<DbcFactionRepository>();

  final entity = signal<DbcFactionEntity?>(null);

  final persistedKey = signal<int?>(null);

  final loading = signal(false);

  final submitting = signal(false);

  final errorMessage = signal<FoxyMessage?>(null);

  late final idController = registerController(IntFieldController());
  late final reputationIndexController = registerController(
    IntFieldController(),
  );
  late final reputationRaceMask0Controller = registerController(
    FlagFieldController(),
  );
  late final reputationRaceMask1Controller = registerController(
    FlagFieldController(),
  );
  late final reputationRaceMask2Controller = registerController(
    FlagFieldController(),
  );
  late final reputationRaceMask3Controller = registerController(
    FlagFieldController(),
  );
  late final reputationClassMask0Controller = registerController(
    FlagFieldController(),
  );
  late final reputationClassMask1Controller = registerController(
    FlagFieldController(),
  );
  late final reputationClassMask2Controller = registerController(
    FlagFieldController(),
  );
  late final reputationClassMask3Controller = registerController(
    FlagFieldController(),
  );
  late final reputationBase0Controller = registerController(
    IntFieldController(),
  );
  late final reputationBase1Controller = registerController(
    IntFieldController(),
  );
  late final reputationBase2Controller = registerController(
    IntFieldController(),
  );
  late final reputationBase3Controller = registerController(
    IntFieldController(),
  );
  late final reputationFlags0Controller = registerController(
    FlagFieldController(),
  );
  late final reputationFlags1Controller = registerController(
    FlagFieldController(),
  );
  late final reputationFlags2Controller = registerController(
    FlagFieldController(),
  );
  late final reputationFlags3Controller = registerController(
    FlagFieldController(),
  );
  late final parentFactionIdController = registerController(
    IntFieldController(),
  );
  late final parentFactionMod0Controller = registerController(
    DoubleFieldController(),
  );
  late final parentFactionMod1Controller = registerController(
    DoubleFieldController(),
  );
  late final parentFactionCap0Controller = registerController(
    IntFieldController(),
  );
  late final parentFactionCap1Controller = registerController(
    IntFieldController(),
  );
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
  late final descriptionLangEnUSController = registerController(
    StringFieldController(),
  );
  late final descriptionLangKoKRController = registerController(
    StringFieldController(),
  );
  late final descriptionLangFrFRController = registerController(
    StringFieldController(),
  );
  late final descriptionLangDeDEController = registerController(
    StringFieldController(),
  );
  late final descriptionLangZhCNController = registerController(
    StringFieldController(),
  );
  late final descriptionLangZhTWController = registerController(
    StringFieldController(),
  );
  late final descriptionLangEsESController = registerController(
    StringFieldController(),
  );
  late final descriptionLangEsMXController = registerController(
    StringFieldController(),
  );
  late final descriptionLangRuRUController = registerController(
    StringFieldController(),
  );
  late final descriptionLangJaJPController = registerController(
    StringFieldController(),
  );
  late final descriptionLangPtPTController = registerController(
    StringFieldController(),
  );
  late final descriptionLangPtBRController = registerController(
    StringFieldController(),
  );
  late final descriptionLangItITController = registerController(
    StringFieldController(),
  );
  late final descriptionLangUnk1Controller = registerController(
    StringFieldController(),
  );
  late final descriptionLangUnk2Controller = registerController(
    StringFieldController(),
  );
  late final descriptionLangUnk3Controller = registerController(
    StringFieldController(),
  );

  @override
  bool get canSave => !loading.value && entity.value != null;

  @override
  String get formTableName => 'foxy.dbc_faction';

  void dispose() {
    disposeControllers();
  }

  Future<void> initSignals({int? key}) async {
    loading.value = true;
    errorMessage.value = null;
    try {
      if (key == null) {
        final blank = await _repository.createDbcFaction();
        if (isDisposed) return;
        entity.value = blank;
        _applyCandidate(blank);
        persistedKey.value = null;
        return;
      }
      final result = await _repository.getDbcFaction(key);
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
        final storedKey = await _repository.storeDbcFaction(candidate);
        persistedKey.value = storedKey;
        if (storedKey != candidate.id) {
          candidate = candidate.copyWith(id: storedKey);
          applyStoredKey(idController, storedKey);
        }
      } else {
        await _repository.updateDbcFaction(originalKey, candidate);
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

  void _afterApplyCandidate(DbcFactionEntity dbcFaction) {}

  void _applyCandidate(DbcFactionEntity dbcFaction) {
    idController.init(dbcFaction.id);
    reputationIndexController.init(dbcFaction.reputationIndex);
    reputationRaceMask0Controller.init(dbcFaction.reputationRaceMask0);
    reputationRaceMask1Controller.init(dbcFaction.reputationRaceMask1);
    reputationRaceMask2Controller.init(dbcFaction.reputationRaceMask2);
    reputationRaceMask3Controller.init(dbcFaction.reputationRaceMask3);
    reputationClassMask0Controller.init(dbcFaction.reputationClassMask0);
    reputationClassMask1Controller.init(dbcFaction.reputationClassMask1);
    reputationClassMask2Controller.init(dbcFaction.reputationClassMask2);
    reputationClassMask3Controller.init(dbcFaction.reputationClassMask3);
    reputationBase0Controller.init(dbcFaction.reputationBase0);
    reputationBase1Controller.init(dbcFaction.reputationBase1);
    reputationBase2Controller.init(dbcFaction.reputationBase2);
    reputationBase3Controller.init(dbcFaction.reputationBase3);
    reputationFlags0Controller.init(dbcFaction.reputationFlags0);
    reputationFlags1Controller.init(dbcFaction.reputationFlags1);
    reputationFlags2Controller.init(dbcFaction.reputationFlags2);
    reputationFlags3Controller.init(dbcFaction.reputationFlags3);
    parentFactionIdController.init(dbcFaction.parentFactionId);
    parentFactionMod0Controller.init(dbcFaction.parentFactionMod0);
    parentFactionMod1Controller.init(dbcFaction.parentFactionMod1);
    parentFactionCap0Controller.init(dbcFaction.parentFactionCap0);
    parentFactionCap1Controller.init(dbcFaction.parentFactionCap1);
    nameLangEnUSController.init(dbcFaction.nameLangEnUS);
    nameLangKoKRController.init(dbcFaction.nameLangKoKR);
    nameLangFrFRController.init(dbcFaction.nameLangFrFR);
    nameLangDeDEController.init(dbcFaction.nameLangDeDE);
    nameLangZhCNController.init(dbcFaction.nameLangZhCN);
    nameLangZhTWController.init(dbcFaction.nameLangZhTW);
    nameLangEsESController.init(dbcFaction.nameLangEsES);
    nameLangEsMXController.init(dbcFaction.nameLangEsMX);
    nameLangRuRUController.init(dbcFaction.nameLangRuRU);
    nameLangJaJPController.init(dbcFaction.nameLangJaJP);
    nameLangPtPTController.init(dbcFaction.nameLangPtPT);
    nameLangPtBRController.init(dbcFaction.nameLangPtBR);
    nameLangItITController.init(dbcFaction.nameLangItIT);
    nameLangUnk1Controller.init(dbcFaction.nameLangUnk1);
    nameLangUnk2Controller.init(dbcFaction.nameLangUnk2);
    nameLangUnk3Controller.init(dbcFaction.nameLangUnk3);
    descriptionLangEnUSController.init(dbcFaction.descriptionLangEnUS);
    descriptionLangKoKRController.init(dbcFaction.descriptionLangKoKR);
    descriptionLangFrFRController.init(dbcFaction.descriptionLangFrFR);
    descriptionLangDeDEController.init(dbcFaction.descriptionLangDeDE);
    descriptionLangZhCNController.init(dbcFaction.descriptionLangZhCN);
    descriptionLangZhTWController.init(dbcFaction.descriptionLangZhTW);
    descriptionLangEsESController.init(dbcFaction.descriptionLangEsES);
    descriptionLangEsMXController.init(dbcFaction.descriptionLangEsMX);
    descriptionLangRuRUController.init(dbcFaction.descriptionLangRuRU);
    descriptionLangJaJPController.init(dbcFaction.descriptionLangJaJP);
    descriptionLangPtPTController.init(dbcFaction.descriptionLangPtPT);
    descriptionLangPtBRController.init(dbcFaction.descriptionLangPtBR);
    descriptionLangItITController.init(dbcFaction.descriptionLangItIT);
    descriptionLangUnk1Controller.init(dbcFaction.descriptionLangUnk1);
    descriptionLangUnk2Controller.init(dbcFaction.descriptionLangUnk2);
    descriptionLangUnk3Controller.init(dbcFaction.descriptionLangUnk3);
    _afterApplyCandidate(dbcFaction);
  }

  DbcFactionEntity _collectCandidate() {
    return DbcFactionEntity(
      id: idController.collect(),
      reputationIndex: reputationIndexController.collect(),
      reputationRaceMask0: reputationRaceMask0Controller.collect(),
      reputationRaceMask1: reputationRaceMask1Controller.collect(),
      reputationRaceMask2: reputationRaceMask2Controller.collect(),
      reputationRaceMask3: reputationRaceMask3Controller.collect(),
      reputationClassMask0: reputationClassMask0Controller.collect(),
      reputationClassMask1: reputationClassMask1Controller.collect(),
      reputationClassMask2: reputationClassMask2Controller.collect(),
      reputationClassMask3: reputationClassMask3Controller.collect(),
      reputationBase0: reputationBase0Controller.collect(),
      reputationBase1: reputationBase1Controller.collect(),
      reputationBase2: reputationBase2Controller.collect(),
      reputationBase3: reputationBase3Controller.collect(),
      reputationFlags0: reputationFlags0Controller.collect(),
      reputationFlags1: reputationFlags1Controller.collect(),
      reputationFlags2: reputationFlags2Controller.collect(),
      reputationFlags3: reputationFlags3Controller.collect(),
      parentFactionId: parentFactionIdController.collect(),
      parentFactionMod0: parentFactionMod0Controller.collect(),
      parentFactionMod1: parentFactionMod1Controller.collect(),
      parentFactionCap0: parentFactionCap0Controller.collect(),
      parentFactionCap1: parentFactionCap1Controller.collect(),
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
      descriptionLangEnUS: descriptionLangEnUSController.collect(),
      descriptionLangKoKR: descriptionLangKoKRController.collect(),
      descriptionLangFrFR: descriptionLangFrFRController.collect(),
      descriptionLangDeDE: descriptionLangDeDEController.collect(),
      descriptionLangZhCN: descriptionLangZhCNController.collect(),
      descriptionLangZhTW: descriptionLangZhTWController.collect(),
      descriptionLangEsES: descriptionLangEsESController.collect(),
      descriptionLangEsMX: descriptionLangEsMXController.collect(),
      descriptionLangRuRU: descriptionLangRuRUController.collect(),
      descriptionLangJaJP: descriptionLangJaJPController.collect(),
      descriptionLangPtPT: descriptionLangPtPTController.collect(),
      descriptionLangPtBR: descriptionLangPtBRController.collect(),
      descriptionLangItIT: descriptionLangItITController.collect(),
      descriptionLangUnk1: descriptionLangUnk1Controller.collect(),
      descriptionLangUnk2: descriptionLangUnk2Controller.collect(),
      descriptionLangUnk3: descriptionLangUnk3Controller.collect(),
    );
  }

  /// Fires the activity-log event after a write; persistence is handled by
  /// the single ActivityLogListener aspect.
  void _logActivity(ActivityActionType action, DbcFactionEntity dbcFaction) {
    EntityWrittenEvent.publish(
      GetIt.instance.get<EventBus>(),
      ActivityLogEntity(
        module: 'dbc_faction',
        actionType: action,
        entityName: 'DbcFaction ${dbcFaction.id}',
        createdAt: DateTime.now(),
      ),
    );
  }
}
