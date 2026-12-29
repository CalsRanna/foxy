// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'emote_text_data_detail_view_model.dart';

mixin _EmoteTextDataDetailViewModelMixin on FieldControllerMixin {
  final _repository = GetIt.instance.get<EmoteTextDataRepository>();

  final entity = signal<EmoteTextDataEntity?>(null);

  final persistedKey = signal<int?>(null);

  final loading = signal(false);

  final submitting = signal(false);

  final errorMessage = signal<FoxyMessage?>(null);

  late final idController = registerController(IntFieldController());
  late final textLangEnUSController = registerController(
    StringFieldController(),
  );
  late final textLangKoKRController = registerController(
    StringFieldController(),
  );
  late final textLangFrFRController = registerController(
    StringFieldController(),
  );
  late final textLangDeDEController = registerController(
    StringFieldController(),
  );
  late final textLangZhCNController = registerController(
    StringFieldController(),
  );
  late final textLangZhTWController = registerController(
    StringFieldController(),
  );
  late final textLangEsESController = registerController(
    StringFieldController(),
  );
  late final textLangEsMXController = registerController(
    StringFieldController(),
  );
  late final textLangRuRUController = registerController(
    StringFieldController(),
  );
  late final textLangJaJPController = registerController(
    StringFieldController(),
  );
  late final textLangPtPTController = registerController(
    StringFieldController(),
  );
  late final textLangPtBRController = registerController(
    StringFieldController(),
  );
  late final textLangItITController = registerController(
    StringFieldController(),
  );
  late final textLangUnk1Controller = registerController(
    StringFieldController(),
  );
  late final textLangUnk2Controller = registerController(
    StringFieldController(),
  );
  late final textLangUnk3Controller = registerController(
    StringFieldController(),
  );
  late final textLangFlagsController = registerController(IntFieldController());

  @override
  bool get canSave => !loading.value && entity.value != null;

  @override
  String get formTableName => 'foxy.dbc_emotes_text_data';

  void dispose() {
    disposeControllers();
  }

  Future<void> initSignals({int? key}) async {
    loading.value = true;
    errorMessage.value = null;
    try {
      if (key == null) {
        final blank = await _repository.createEmoteTextData();
        if (isDisposed) return;
        entity.value = blank;
        _applyCandidate(blank);
        persistedKey.value = null;
        return;
      }
      final result = await _repository.getEmoteTextData(key);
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
        final storedKey = await _repository.storeEmoteTextData(candidate);
        persistedKey.value = storedKey;
        if (storedKey != candidate.id) {
          candidate = candidate.copyWith(id: storedKey);
          applyStoredKey(idController, storedKey);
        }
      } else {
        await _repository.updateEmoteTextData(originalKey, candidate);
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

  void _afterApplyCandidate(EmoteTextDataEntity emoteTextData) {}

  void _applyCandidate(EmoteTextDataEntity emoteTextData) {
    idController.init(emoteTextData.id);
    textLangEnUSController.init(emoteTextData.textLangEnUS);
    textLangKoKRController.init(emoteTextData.textLangKoKR);
    textLangFrFRController.init(emoteTextData.textLangFrFR);
    textLangDeDEController.init(emoteTextData.textLangDeDE);
    textLangZhCNController.init(emoteTextData.textLangZhCN);
    textLangZhTWController.init(emoteTextData.textLangZhTW);
    textLangEsESController.init(emoteTextData.textLangEsES);
    textLangEsMXController.init(emoteTextData.textLangEsMX);
    textLangRuRUController.init(emoteTextData.textLangRuRU);
    textLangJaJPController.init(emoteTextData.textLangJaJP);
    textLangPtPTController.init(emoteTextData.textLangPtPT);
    textLangPtBRController.init(emoteTextData.textLangPtBR);
    textLangItITController.init(emoteTextData.textLangItIT);
    textLangUnk1Controller.init(emoteTextData.textLangUnk1);
    textLangUnk2Controller.init(emoteTextData.textLangUnk2);
    textLangUnk3Controller.init(emoteTextData.textLangUnk3);
    textLangFlagsController.init(emoteTextData.textLangFlags);
    _afterApplyCandidate(emoteTextData);
  }

  EmoteTextDataEntity _collectCandidate() {
    return EmoteTextDataEntity(
      id: idController.collect(),
      textLangEnUS: textLangEnUSController.collect(),
      textLangKoKR: textLangKoKRController.collect(),
      textLangFrFR: textLangFrFRController.collect(),
      textLangDeDE: textLangDeDEController.collect(),
      textLangZhCN: textLangZhCNController.collect(),
      textLangZhTW: textLangZhTWController.collect(),
      textLangEsES: textLangEsESController.collect(),
      textLangEsMX: textLangEsMXController.collect(),
      textLangRuRU: textLangRuRUController.collect(),
      textLangJaJP: textLangJaJPController.collect(),
      textLangPtPT: textLangPtPTController.collect(),
      textLangPtBR: textLangPtBRController.collect(),
      textLangItIT: textLangItITController.collect(),
      textLangUnk1: textLangUnk1Controller.collect(),
      textLangUnk2: textLangUnk2Controller.collect(),
      textLangUnk3: textLangUnk3Controller.collect(),
      textLangFlags: textLangFlagsController.collect(),
    );
  }

  /// Fires the activity-log event after a write; persistence is handled by
  /// the single ActivityLogListener aspect.
  void _logActivity(
    ActivityActionType action,
    EmoteTextDataEntity emoteTextData,
  ) {
    EntityWrittenEvent.publish(
      GetIt.instance.get<EventBus>(),
      ActivityLogEntity(
        module: 'dbc_emotes_text_data',
        actionType: action,
        entityName: 'EmoteTextData ${emoteTextData.id}',
        createdAt: DateTime.now(),
      ),
    );
  }
}
