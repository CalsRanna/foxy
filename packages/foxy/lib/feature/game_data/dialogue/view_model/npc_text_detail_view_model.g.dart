// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'npc_text_detail_view_model.dart';

mixin _NpcTextDetailViewModelMixin on FieldControllerMixin {
  final _repository = GetIt.instance.get<NpcTextRepository>();

  final entity = signal<NpcTextEntity?>(null);

  final persistedKey = signal<int?>(null);

  final loading = signal(false);

  final submitting = signal(false);

  final errorMessage = signal<FoxyMessage?>(null);

  late final idController = registerController(IntFieldController());
  late final text00Controller = registerController(StringFieldController());
  late final text01Controller = registerController(StringFieldController());
  late final broadcastTextId0Controller = registerController(
    IntFieldController(),
  );
  late final lang0Controller = registerController(
    EnumFieldController<int>(fallback: 0),
  );
  late final probability0Controller = registerController(
    DoubleFieldController(),
  );
  late final em00Controller = registerController(IntFieldController());
  late final em01Controller = registerController(IntFieldController());
  late final em02Controller = registerController(IntFieldController());
  late final em03Controller = registerController(IntFieldController());
  late final em04Controller = registerController(IntFieldController());
  late final em05Controller = registerController(IntFieldController());
  late final text10Controller = registerController(StringFieldController());
  late final text11Controller = registerController(StringFieldController());
  late final broadcastTextId1Controller = registerController(
    IntFieldController(),
  );
  late final lang1Controller = registerController(
    EnumFieldController<int>(fallback: 0),
  );
  late final probability1Controller = registerController(
    DoubleFieldController(),
  );
  late final em10Controller = registerController(IntFieldController());
  late final em11Controller = registerController(IntFieldController());
  late final em12Controller = registerController(IntFieldController());
  late final em13Controller = registerController(IntFieldController());
  late final em14Controller = registerController(IntFieldController());
  late final em15Controller = registerController(IntFieldController());
  late final text20Controller = registerController(StringFieldController());
  late final text21Controller = registerController(StringFieldController());
  late final broadcastTextId2Controller = registerController(
    IntFieldController(),
  );
  late final lang2Controller = registerController(
    EnumFieldController<int>(fallback: 0),
  );
  late final probability2Controller = registerController(
    DoubleFieldController(),
  );
  late final em20Controller = registerController(IntFieldController());
  late final em21Controller = registerController(IntFieldController());
  late final em22Controller = registerController(IntFieldController());
  late final em23Controller = registerController(IntFieldController());
  late final em24Controller = registerController(IntFieldController());
  late final em25Controller = registerController(IntFieldController());
  late final text30Controller = registerController(StringFieldController());
  late final text31Controller = registerController(StringFieldController());
  late final broadcastTextId3Controller = registerController(
    IntFieldController(),
  );
  late final lang3Controller = registerController(
    EnumFieldController<int>(fallback: 0),
  );
  late final probability3Controller = registerController(
    DoubleFieldController(),
  );
  late final em30Controller = registerController(IntFieldController());
  late final em31Controller = registerController(IntFieldController());
  late final em32Controller = registerController(IntFieldController());
  late final em33Controller = registerController(IntFieldController());
  late final em34Controller = registerController(IntFieldController());
  late final em35Controller = registerController(IntFieldController());
  late final text40Controller = registerController(StringFieldController());
  late final text41Controller = registerController(StringFieldController());
  late final broadcastTextId4Controller = registerController(
    IntFieldController(),
  );
  late final lang4Controller = registerController(
    EnumFieldController<int>(fallback: 0),
  );
  late final probability4Controller = registerController(
    DoubleFieldController(),
  );
  late final em40Controller = registerController(IntFieldController());
  late final em41Controller = registerController(IntFieldController());
  late final em42Controller = registerController(IntFieldController());
  late final em43Controller = registerController(IntFieldController());
  late final em44Controller = registerController(IntFieldController());
  late final em45Controller = registerController(IntFieldController());
  late final text50Controller = registerController(StringFieldController());
  late final text51Controller = registerController(StringFieldController());
  late final broadcastTextId5Controller = registerController(
    IntFieldController(),
  );
  late final lang5Controller = registerController(
    EnumFieldController<int>(fallback: 0),
  );
  late final probability5Controller = registerController(
    DoubleFieldController(),
  );
  late final em50Controller = registerController(IntFieldController());
  late final em51Controller = registerController(IntFieldController());
  late final em52Controller = registerController(IntFieldController());
  late final em53Controller = registerController(IntFieldController());
  late final em54Controller = registerController(IntFieldController());
  late final em55Controller = registerController(IntFieldController());
  late final text60Controller = registerController(StringFieldController());
  late final text61Controller = registerController(StringFieldController());
  late final broadcastTextId6Controller = registerController(
    IntFieldController(),
  );
  late final lang6Controller = registerController(
    EnumFieldController<int>(fallback: 0),
  );
  late final probability6Controller = registerController(
    DoubleFieldController(),
  );
  late final em60Controller = registerController(IntFieldController());
  late final em61Controller = registerController(IntFieldController());
  late final em62Controller = registerController(IntFieldController());
  late final em63Controller = registerController(IntFieldController());
  late final em64Controller = registerController(IntFieldController());
  late final em65Controller = registerController(IntFieldController());
  late final text70Controller = registerController(StringFieldController());
  late final text71Controller = registerController(StringFieldController());
  late final broadcastTextId7Controller = registerController(
    IntFieldController(),
  );
  late final lang7Controller = registerController(
    EnumFieldController<int>(fallback: 0),
  );
  late final probability7Controller = registerController(
    DoubleFieldController(),
  );
  late final em70Controller = registerController(IntFieldController());
  late final em71Controller = registerController(IntFieldController());
  late final em72Controller = registerController(IntFieldController());
  late final em73Controller = registerController(IntFieldController());
  late final em74Controller = registerController(IntFieldController());
  late final em75Controller = registerController(IntFieldController());
  late final verifiedBuildController = registerController(IntFieldController());

  @override
  bool get canSave => !loading.value && entity.value != null;

  @override
  String get formTableName => 'npc_text';

  void dispose() {
    disposeControllers();
  }

  Future<void> initSignals({int? key}) async {
    loading.value = true;
    errorMessage.value = null;
    try {
      if (key == null) {
        final blank = await _repository.createNpcText();
        if (isDisposed) return;
        entity.value = blank;
        _applyCandidate(blank);
        persistedKey.value = null;
        return;
      }
      final result = await _repository.getNpcText(key);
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
        final storedKey = await _repository.storeNpcText(candidate);
        persistedKey.value = storedKey;
        if (storedKey != candidate.id) {
          candidate = candidate.copyWith(id: storedKey);
          applyStoredKey(idController, storedKey);
        }
      } else {
        await _repository.updateNpcText(originalKey, candidate);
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

  void _afterApplyCandidate(NpcTextEntity npcText) {}

  void _applyCandidate(NpcTextEntity npcText) {
    idController.init(npcText.id);
    text00Controller.init(npcText.text00);
    text01Controller.init(npcText.text01);
    broadcastTextId0Controller.init(npcText.broadcastTextId0);
    lang0Controller.init(npcText.lang0);
    probability0Controller.init(npcText.probability0);
    em00Controller.init(npcText.em00);
    em01Controller.init(npcText.em01);
    em02Controller.init(npcText.em02);
    em03Controller.init(npcText.em03);
    em04Controller.init(npcText.em04);
    em05Controller.init(npcText.em05);
    text10Controller.init(npcText.text10);
    text11Controller.init(npcText.text11);
    broadcastTextId1Controller.init(npcText.broadcastTextId1);
    lang1Controller.init(npcText.lang1);
    probability1Controller.init(npcText.probability1);
    em10Controller.init(npcText.em10);
    em11Controller.init(npcText.em11);
    em12Controller.init(npcText.em12);
    em13Controller.init(npcText.em13);
    em14Controller.init(npcText.em14);
    em15Controller.init(npcText.em15);
    text20Controller.init(npcText.text20);
    text21Controller.init(npcText.text21);
    broadcastTextId2Controller.init(npcText.broadcastTextId2);
    lang2Controller.init(npcText.lang2);
    probability2Controller.init(npcText.probability2);
    em20Controller.init(npcText.em20);
    em21Controller.init(npcText.em21);
    em22Controller.init(npcText.em22);
    em23Controller.init(npcText.em23);
    em24Controller.init(npcText.em24);
    em25Controller.init(npcText.em25);
    text30Controller.init(npcText.text30);
    text31Controller.init(npcText.text31);
    broadcastTextId3Controller.init(npcText.broadcastTextId3);
    lang3Controller.init(npcText.lang3);
    probability3Controller.init(npcText.probability3);
    em30Controller.init(npcText.em30);
    em31Controller.init(npcText.em31);
    em32Controller.init(npcText.em32);
    em33Controller.init(npcText.em33);
    em34Controller.init(npcText.em34);
    em35Controller.init(npcText.em35);
    text40Controller.init(npcText.text40);
    text41Controller.init(npcText.text41);
    broadcastTextId4Controller.init(npcText.broadcastTextId4);
    lang4Controller.init(npcText.lang4);
    probability4Controller.init(npcText.probability4);
    em40Controller.init(npcText.em40);
    em41Controller.init(npcText.em41);
    em42Controller.init(npcText.em42);
    em43Controller.init(npcText.em43);
    em44Controller.init(npcText.em44);
    em45Controller.init(npcText.em45);
    text50Controller.init(npcText.text50);
    text51Controller.init(npcText.text51);
    broadcastTextId5Controller.init(npcText.broadcastTextId5);
    lang5Controller.init(npcText.lang5);
    probability5Controller.init(npcText.probability5);
    em50Controller.init(npcText.em50);
    em51Controller.init(npcText.em51);
    em52Controller.init(npcText.em52);
    em53Controller.init(npcText.em53);
    em54Controller.init(npcText.em54);
    em55Controller.init(npcText.em55);
    text60Controller.init(npcText.text60);
    text61Controller.init(npcText.text61);
    broadcastTextId6Controller.init(npcText.broadcastTextId6);
    lang6Controller.init(npcText.lang6);
    probability6Controller.init(npcText.probability6);
    em60Controller.init(npcText.em60);
    em61Controller.init(npcText.em61);
    em62Controller.init(npcText.em62);
    em63Controller.init(npcText.em63);
    em64Controller.init(npcText.em64);
    em65Controller.init(npcText.em65);
    text70Controller.init(npcText.text70);
    text71Controller.init(npcText.text71);
    broadcastTextId7Controller.init(npcText.broadcastTextId7);
    lang7Controller.init(npcText.lang7);
    probability7Controller.init(npcText.probability7);
    em70Controller.init(npcText.em70);
    em71Controller.init(npcText.em71);
    em72Controller.init(npcText.em72);
    em73Controller.init(npcText.em73);
    em74Controller.init(npcText.em74);
    em75Controller.init(npcText.em75);
    verifiedBuildController.init(npcText.verifiedBuild);
    _afterApplyCandidate(npcText);
  }

  NpcTextEntity _collectCandidate() {
    return NpcTextEntity(
      id: idController.collect(),
      text00: text00Controller.collect(),
      text01: text01Controller.collect(),
      broadcastTextId0: broadcastTextId0Controller.collect(),
      lang0: lang0Controller.collect(),
      probability0: probability0Controller.collect(),
      em00: em00Controller.collect(),
      em01: em01Controller.collect(),
      em02: em02Controller.collect(),
      em03: em03Controller.collect(),
      em04: em04Controller.collect(),
      em05: em05Controller.collect(),
      text10: text10Controller.collect(),
      text11: text11Controller.collect(),
      broadcastTextId1: broadcastTextId1Controller.collect(),
      lang1: lang1Controller.collect(),
      probability1: probability1Controller.collect(),
      em10: em10Controller.collect(),
      em11: em11Controller.collect(),
      em12: em12Controller.collect(),
      em13: em13Controller.collect(),
      em14: em14Controller.collect(),
      em15: em15Controller.collect(),
      text20: text20Controller.collect(),
      text21: text21Controller.collect(),
      broadcastTextId2: broadcastTextId2Controller.collect(),
      lang2: lang2Controller.collect(),
      probability2: probability2Controller.collect(),
      em20: em20Controller.collect(),
      em21: em21Controller.collect(),
      em22: em22Controller.collect(),
      em23: em23Controller.collect(),
      em24: em24Controller.collect(),
      em25: em25Controller.collect(),
      text30: text30Controller.collect(),
      text31: text31Controller.collect(),
      broadcastTextId3: broadcastTextId3Controller.collect(),
      lang3: lang3Controller.collect(),
      probability3: probability3Controller.collect(),
      em30: em30Controller.collect(),
      em31: em31Controller.collect(),
      em32: em32Controller.collect(),
      em33: em33Controller.collect(),
      em34: em34Controller.collect(),
      em35: em35Controller.collect(),
      text40: text40Controller.collect(),
      text41: text41Controller.collect(),
      broadcastTextId4: broadcastTextId4Controller.collect(),
      lang4: lang4Controller.collect(),
      probability4: probability4Controller.collect(),
      em40: em40Controller.collect(),
      em41: em41Controller.collect(),
      em42: em42Controller.collect(),
      em43: em43Controller.collect(),
      em44: em44Controller.collect(),
      em45: em45Controller.collect(),
      text50: text50Controller.collect(),
      text51: text51Controller.collect(),
      broadcastTextId5: broadcastTextId5Controller.collect(),
      lang5: lang5Controller.collect(),
      probability5: probability5Controller.collect(),
      em50: em50Controller.collect(),
      em51: em51Controller.collect(),
      em52: em52Controller.collect(),
      em53: em53Controller.collect(),
      em54: em54Controller.collect(),
      em55: em55Controller.collect(),
      text60: text60Controller.collect(),
      text61: text61Controller.collect(),
      broadcastTextId6: broadcastTextId6Controller.collect(),
      lang6: lang6Controller.collect(),
      probability6: probability6Controller.collect(),
      em60: em60Controller.collect(),
      em61: em61Controller.collect(),
      em62: em62Controller.collect(),
      em63: em63Controller.collect(),
      em64: em64Controller.collect(),
      em65: em65Controller.collect(),
      text70: text70Controller.collect(),
      text71: text71Controller.collect(),
      broadcastTextId7: broadcastTextId7Controller.collect(),
      lang7: lang7Controller.collect(),
      probability7: probability7Controller.collect(),
      em70: em70Controller.collect(),
      em71: em71Controller.collect(),
      em72: em72Controller.collect(),
      em73: em73Controller.collect(),
      em74: em74Controller.collect(),
      em75: em75Controller.collect(),
      verifiedBuild: verifiedBuildController.collect(),
    );
  }

  /// Fires the activity-log event after a write; persistence is handled by
  /// the single ActivityLogListener aspect.
  void _logActivity(ActivityActionType action, NpcTextEntity npcText) {
    EntityWrittenEvent.publish(
      GetIt.instance.get<EventBus>(),
      ActivityLogEntity(
        module: 'npc_text',
        actionType: action,
        entityName: 'NpcText ${npcText.id}',
        createdAt: DateTime.now(),
      ),
    );
  }
}
