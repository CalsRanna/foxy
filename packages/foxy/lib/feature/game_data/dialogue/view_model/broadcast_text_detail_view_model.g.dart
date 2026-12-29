// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'broadcast_text_detail_view_model.dart';

mixin _BroadcastTextDetailViewModelMixin on FieldControllerMixin {
  final _repository = GetIt.instance.get<BroadcastTextRepository>();

  final entity = signal<BroadcastTextEntity?>(null);

  final persistedKey = signal<int?>(null);

  final loading = signal(false);

  final submitting = signal(false);

  final errorMessage = signal<FoxyMessage?>(null);

  late final idController = registerController(IntFieldController());
  late final languageIdController = registerController(
    EnumFieldController<int>(fallback: 0),
  );
  late final maleTextController = registerController(StringFieldController());
  late final femaleTextController = registerController(StringFieldController());
  late final emoteId1Controller = registerController(IntFieldController());
  late final emoteId2Controller = registerController(IntFieldController());
  late final emoteId3Controller = registerController(IntFieldController());
  late final emoteDelay1Controller = registerController(IntFieldController());
  late final emoteDelay2Controller = registerController(IntFieldController());
  late final emoteDelay3Controller = registerController(IntFieldController());
  late final soundEntriesIdController = registerController(
    IntFieldController(),
  );
  late final emotesIdController = registerController(IntFieldController());
  late final flagsController = registerController(IntFieldController());
  late final verifiedBuildController = registerController(IntFieldController());

  @override
  bool get canSave => !loading.value && entity.value != null;

  @override
  String get formTableName => 'broadcast_text';

  void dispose() {
    disposeControllers();
  }

  Future<void> initSignals({int? key}) async {
    loading.value = true;
    errorMessage.value = null;
    try {
      if (key == null) {
        final blank = await _repository.createBroadcastText();
        if (isDisposed) return;
        entity.value = blank;
        _applyCandidate(blank);
        persistedKey.value = null;
        return;
      }
      final result = await _repository.getBroadcastText(key);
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
        final storedKey = await _repository.storeBroadcastText(candidate);
        persistedKey.value = storedKey;
        if (storedKey != candidate.id) {
          candidate = candidate.copyWith(id: storedKey);
          applyStoredKey(idController, storedKey);
        }
      } else {
        await _repository.updateBroadcastText(originalKey, candidate);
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

  void _afterApplyCandidate(BroadcastTextEntity broadcastText) {}

  void _applyCandidate(BroadcastTextEntity broadcastText) {
    idController.init(broadcastText.id);
    languageIdController.init(broadcastText.languageId);
    maleTextController.init(broadcastText.maleText);
    femaleTextController.init(broadcastText.femaleText);
    emoteId1Controller.init(broadcastText.emoteId1);
    emoteId2Controller.init(broadcastText.emoteId2);
    emoteId3Controller.init(broadcastText.emoteId3);
    emoteDelay1Controller.init(broadcastText.emoteDelay1);
    emoteDelay2Controller.init(broadcastText.emoteDelay2);
    emoteDelay3Controller.init(broadcastText.emoteDelay3);
    soundEntriesIdController.init(broadcastText.soundEntriesId);
    emotesIdController.init(broadcastText.emotesId);
    flagsController.init(broadcastText.flags);
    verifiedBuildController.init(broadcastText.verifiedBuild);
    _afterApplyCandidate(broadcastText);
  }

  BroadcastTextEntity _collectCandidate() {
    return BroadcastTextEntity(
      id: idController.collect(),
      languageId: languageIdController.collect(),
      maleText: maleTextController.collect(),
      femaleText: femaleTextController.collect(),
      emoteId1: emoteId1Controller.collect(),
      emoteId2: emoteId2Controller.collect(),
      emoteId3: emoteId3Controller.collect(),
      emoteDelay1: emoteDelay1Controller.collect(),
      emoteDelay2: emoteDelay2Controller.collect(),
      emoteDelay3: emoteDelay3Controller.collect(),
      soundEntriesId: soundEntriesIdController.collect(),
      emotesId: emotesIdController.collect(),
      flags: flagsController.collect(),
      verifiedBuild: verifiedBuildController.collect(),
    );
  }

  /// Fires the activity-log event after a write; persistence is handled by
  /// the single ActivityLogListener aspect.
  void _logActivity(
    ActivityActionType action,
    BroadcastTextEntity broadcastText,
  ) {
    EntityWrittenEvent.publish(
      GetIt.instance.get<EventBus>(),
      ActivityLogEntity(
        module: 'broadcast_text',
        actionType: action,
        entityName: 'BroadcastText ${broadcastText.id}',
        createdAt: DateTime.now(),
      ),
    );
  }
}
