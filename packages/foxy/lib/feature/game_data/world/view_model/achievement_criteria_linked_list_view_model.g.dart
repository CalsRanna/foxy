// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'achievement_criteria_linked_list_view_model.dart';

mixin _AchievementCriteriaLinkedListViewModelMixin on FieldControllerMixin {
  final _repository = GetIt.instance.get<AchievementCriteriaRepository>();

  final linkKey = signal<int?>(null);

  final items = signal(<BriefAchievementCriteriaEntity>[]);

  final editingKey = signal<AchievementCriteriaKey?>(null);

  final selectedKey = signal<AchievementCriteriaKey?>(null);

  final page = signal(1);

  final total = signal(0);

  final queryVersion = signal(0);

  final loading = signal(false);

  final submitting = signal(false);

  final errorMessage = signal<String?>(null);
  FoxyMessage? lastRefreshFailure;
  final refreshError = signal<String?>(null);

  late final idController = registerController(IntFieldController());
  late final achievementIdController = registerController(IntFieldController());
  late final typeController = registerController(IntFieldController());
  late final assetIdController = registerController(IntFieldController());
  late final quantityController = registerController(IntFieldController());
  late final startEventController = registerController(IntFieldController());
  late final startAssetController = registerController(IntFieldController());
  late final failEventController = registerController(IntFieldController());
  late final failAssetController = registerController(IntFieldController());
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
  late final descriptionLangFlagsController = registerController(
    IntFieldController(),
  );
  late final flagsController = registerController(FlagFieldController());
  late final timerStartEventController = registerController(
    IntFieldController(),
  );
  late final timerAssetIdController = registerController(IntFieldController());
  late final timerTimeController = registerController(IntFieldController());
  late final uiOrderController = registerController(IntFieldController());

  void _afterApplyCandidate(AchievementCriteriaEntity achievementCriteria) {}

  void _applyCandidate(AchievementCriteriaEntity achievementCriteria) {
    idController.init(achievementCriteria.id);
    achievementIdController.init(achievementCriteria.achievementId);
    typeController.init(achievementCriteria.type);
    assetIdController.init(achievementCriteria.assetId);
    quantityController.init(achievementCriteria.quantity);
    startEventController.init(achievementCriteria.startEvent);
    startAssetController.init(achievementCriteria.startAsset);
    failEventController.init(achievementCriteria.failEvent);
    failAssetController.init(achievementCriteria.failAsset);
    descriptionLangEnUSController.init(achievementCriteria.descriptionLangEnUS);
    descriptionLangKoKRController.init(achievementCriteria.descriptionLangKoKR);
    descriptionLangFrFRController.init(achievementCriteria.descriptionLangFrFR);
    descriptionLangDeDEController.init(achievementCriteria.descriptionLangDeDE);
    descriptionLangZhCNController.init(achievementCriteria.descriptionLangZhCN);
    descriptionLangZhTWController.init(achievementCriteria.descriptionLangZhTW);
    descriptionLangEsESController.init(achievementCriteria.descriptionLangEsES);
    descriptionLangEsMXController.init(achievementCriteria.descriptionLangEsMX);
    descriptionLangRuRUController.init(achievementCriteria.descriptionLangRuRU);
    descriptionLangJaJPController.init(achievementCriteria.descriptionLangJaJP);
    descriptionLangPtPTController.init(achievementCriteria.descriptionLangPtPT);
    descriptionLangPtBRController.init(achievementCriteria.descriptionLangPtBR);
    descriptionLangItITController.init(achievementCriteria.descriptionLangItIT);
    descriptionLangUnk1Controller.init(achievementCriteria.descriptionLangUnk1);
    descriptionLangUnk2Controller.init(achievementCriteria.descriptionLangUnk2);
    descriptionLangUnk3Controller.init(achievementCriteria.descriptionLangUnk3);
    descriptionLangFlagsController.init(
      achievementCriteria.descriptionLangFlags,
    );
    flagsController.init(achievementCriteria.flags);
    timerStartEventController.init(achievementCriteria.timerStartEvent);
    timerAssetIdController.init(achievementCriteria.timerAssetId);
    timerTimeController.init(achievementCriteria.timerTime);
    uiOrderController.init(achievementCriteria.uiOrder);
    _afterApplyCandidate(achievementCriteria);
  }

  AchievementCriteriaEntity _collectCandidate() {
    return AchievementCriteriaEntity(
      id: idController.collect(),
      achievementId: achievementIdController.collect(),
      type: typeController.collect(),
      assetId: assetIdController.collect(),
      quantity: quantityController.collect(),
      startEvent: startEventController.collect(),
      startAsset: startAssetController.collect(),
      failEvent: failEventController.collect(),
      failAsset: failAssetController.collect(),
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
      descriptionLangFlags: descriptionLangFlagsController.collect(),
      flags: flagsController.collect(),
      timerStartEvent: timerStartEventController.collect(),
      timerAssetId: timerAssetIdController.collect(),
      timerTime: timerTimeController.collect(),
      uiOrder: uiOrderController.collect(),
    );
  }

  int _refreshToken = 0;
  int _interactionToken = 0;

  @override
  String get formTableName => 'foxy.dbc_achievement_criteria';

  Future<void> copy(AchievementCriteriaKey key) =>
      EntityWrittenEvent.capture(() async {
        if (submitting.value) {
          throw BusyException('operation already in progress');
        }
        final link = linkKey.value;
        if (link == null) {
          throw LinkNotLoadedException('link record not loaded');
        }
        final token = ++_interactionToken;
        submitting.value = true;
        errorMessage.value = null;
        try {
          await _repository.copyAchievementCriteria(key);
          if (token != _interactionToken || linkKey.value != link) return;
          try {
            _logActivity(ActivityActionType.copy, key);
          } catch (_) {
            // Activity log is best-effort; failure (e.g. not registered in
            // tests) must not affect the main flow.
          }
          await _refresh();
        } catch (error) {
          if (token != _interactionToken || linkKey.value != link) {
            return;
          }
          errorMessage.value = FoxyExceptions.message(error);
          rethrow;
        } finally {
          submitting.value = false;
        }
      }, sourceKey: _repository.activityKey(key));

  Future<void> create() async {
    if (submitting.value) throw BusyException('operation already in progress');
    final link = linkKey.value;
    if (link == null) {
      throw LinkNotLoadedException('link record not loaded');
    }
    final token = ++_interactionToken;
    errorMessage.value = null;
    try {
      final candidate = await _repository.createAchievementCriteria(link);
      if (token != _interactionToken || linkKey.value != link) return;
      editingKey.value = null;
      selectedKey.value = null;
      _applyCandidate(candidate);
    } catch (error) {
      if (token != _interactionToken || linkKey.value != link) {
        return;
      }
      errorMessage.value = FoxyExceptions.message(error);
      rethrow;
    }
  }

  Future<void> destroy(AchievementCriteriaKey key) =>
      EntityWrittenEvent.capture(() async {
        if (submitting.value) {
          throw BusyException('operation already in progress');
        }
        final link = linkKey.value;
        if (link == null) {
          throw LinkNotLoadedException('link record not loaded');
        }
        final token = ++_interactionToken;
        submitting.value = true;
        errorMessage.value = null;
        try {
          await _repository.destroyAchievementCriteria(key);
          if (token != _interactionToken || linkKey.value != link) return;
          try {
            _logActivity(ActivityActionType.delete, key);
          } catch (_) {
            // Activity log is best-effort; failure (e.g. not registered in
            // tests) must not affect the main flow.
          }
          await _refresh();
        } catch (error) {
          if (token != _interactionToken || linkKey.value != link) {
            return;
          }
          errorMessage.value = FoxyExceptions.message(error);
          rethrow;
        } finally {
          submitting.value = false;
        }
      });

  void dispose() => disposeControllers();

  Future<void> edit(AchievementCriteriaKey key) async {
    if (submitting.value) throw BusyException('operation already in progress');
    final link = linkKey.value;
    if (link == null) {
      throw LinkNotLoadedException('link record not loaded');
    }
    final token = ++_interactionToken;
    editingKey.value = key;
    selectedKey.value = key;
    loading.value = true;
    errorMessage.value = null;
    try {
      final candidate = await _repository.getAchievementCriteria(key);
      if (token != _interactionToken || linkKey.value != link) return;
      if (candidate == null) {
        throw RecordNotFoundException('record not found');
      }
      _applyCandidate(candidate);
    } catch (error) {
      if (token != _interactionToken || linkKey.value != link) {
        return;
      }
      editingKey.value = null;
      errorMessage.value = FoxyExceptions.message(error);
      rethrow;
    } finally {
      if (token == _interactionToken) loading.value = false;
    }
  }

  Future<void> initSignals({required int linkKey}) => setLinkKey(linkKey);

  Future<void> paginate(int page) async {
    _interactionToken++;
    this.page.value = page;
    queryVersion.value++;
    await _refresh();
  }

  Future<void> persist() => EntityWrittenEvent.capture(() async {
    if (submitting.value) {
      throw BusyException('operation already in progress');
    }
    final link = linkKey.value;
    if (link == null) {
      throw LinkNotLoadedException('link record not loaded');
    }
    final candidate = _collectCandidate();
    final originalKey = editingKey.value;
    final token = ++_interactionToken;
    submitting.value = true;
    errorMessage.value = null;
    try {
      if (originalKey == null) {
        await _repository.storeAchievementCriteria(candidate);
      } else {
        await _repository.updateAchievementCriteria(originalKey, candidate);
      }
      final action = originalKey == null
          ? ActivityActionType.create
          : ActivityActionType.update;
      try {
        _logActivity(action, AchievementCriteriaKey.fromEntity(candidate));
      } catch (_) {
        // Activity log is best-effort; failure (e.g. not registered in
        // tests) must not affect the main flow.
      }
      if (token != _interactionToken || linkKey.value != link) return;
      await _refresh();
    } catch (error) {
      if (token != _interactionToken || linkKey.value != link) {
        return;
      }
      errorMessage.value = FoxyExceptions.message(error);
      rethrow;
    } finally {
      submitting.value = false;
    }
  });

  Future<void> setLinkKey(int linkKey) async {
    _interactionToken++;
    if (this.linkKey.value != linkKey) {
      items.value = [];
      total.value = 0;
      page.value = 1;
      queryVersion.value++;
    }
    this.linkKey.value = linkKey;
    final link = linkKey;
    editingKey.value = null;
    selectedKey.value = null;
    _applyCandidate(AchievementCriteriaEntity(achievementId: link));
    await _refresh();
  }

  /// Fires the activity-log event after a write; persistence is handled by
  /// the single ActivityLogListener aspect.
  void _logActivity(ActivityActionType action, AchievementCriteriaKey key) {
    EntityWrittenEvent.publish(
      GetIt.instance.get<EventBus>(),
      ActivityLogEntity(
        module: 'dbc_achievement_criteria',
        actionType: action,
        entityName: key.toString(),
        createdAt: DateTime.now(),
      ),
    );
  }

  Future<void> _refresh() async {
    final link = linkKey.value;
    if (link == null) return;
    final currentPage = page.value;
    final token = ++_refreshToken;
    loading.value = true;
    errorMessage.value = null;
    lastRefreshFailure = null;
    refreshError.value = null;
    try {
      final count = await _repository.countAchievementCriterias(link);
      if (token != _refreshToken) return;
      final lastPage = max(1, (count / _repository.kPageSize).ceil());
      final nextPage = min(currentPage, lastPage);
      final data = await _repository.getBriefAchievementCriterias(
        link,
        page: nextPage,
      );
      if (token != _refreshToken) return;
      if (nextPage != currentPage) queryVersion.value++;
      page.value = nextPage;
      items.value = data;
      total.value = count;
      editingKey.value = null;
      selectedKey.value = null;
    } catch (error) {
      if (token == _refreshToken) {
        final failure = FoxyExceptions.describe(error);
        lastRefreshFailure = failure;
        errorMessage.value = FoxyTexts.chinese.resolve(failure);
        refreshError.value = errorMessage.value;
        LoggerUtil.instance.e('Failed to refresh child table list: $error');
      }
    } finally {
      if (token == _refreshToken) loading.value = false;
    }
  }
}
