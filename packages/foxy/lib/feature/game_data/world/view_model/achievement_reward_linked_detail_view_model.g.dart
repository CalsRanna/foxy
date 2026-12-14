// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'achievement_reward_linked_detail_view_model.dart';

mixin _AchievementRewardLinkedDetailViewModelMixin on FieldControllerMixin {
  final _repository = GetIt.instance.get<AchievementRewardRepository>();

  final linkKey = signal<int?>(null);

  final editingKey = signal<int?>(null);

  final entity = signal<AchievementRewardEntity?>(null);

  final loading = signal(false);

  final submitting = signal(false);

  final errorMessage = signal<String?>(null);
  final refreshError = signal<String?>(null);

  late final idController = registerController(IntFieldController());
  late final titleAController = registerController(IntFieldController());
  late final titleHController = registerController(IntFieldController());
  late final itemIdController = registerController(IntFieldController());
  late final senderController = registerController(IntFieldController());
  late final subjectController = registerController(StringFieldController());
  late final bodyController = registerController(StringFieldController());
  late final mailTemplateIdController = registerController(
    IntFieldController(),
  );

  void _afterApplyCandidate(AchievementRewardEntity achievementReward) {}

  void _applyCandidate(AchievementRewardEntity achievementReward) {
    idController.init(achievementReward.id);
    titleAController.init(achievementReward.titleA);
    titleHController.init(achievementReward.titleH);
    itemIdController.init(achievementReward.itemId);
    senderController.init(achievementReward.sender);
    subjectController.init(achievementReward.subject);
    bodyController.init(achievementReward.body);
    mailTemplateIdController.init(achievementReward.mailTemplateId);
    _afterApplyCandidate(achievementReward);
  }

  AchievementRewardEntity _collectCandidate() {
    return AchievementRewardEntity(
      id: idController.collect(),
      titleA: titleAController.collect(),
      titleH: titleHController.collect(),
      itemId: itemIdController.collect(),
      sender: senderController.collect(),
      subject: subjectController.collect(),
      body: bodyController.collect(),
      mailTemplateId: mailTemplateIdController.collect(),
    );
  }

  int _refreshToken = 0;
  int _linkToken = 0;

  Future<void> destroy() => EntityWrittenEvent.capture(() async {
    if (submitting.value) {
      throw BusyException('operation already in progress');
    }
    final key = editingKey.value;
    if (key == null) return;
    final linkSnapshot = linkKey.value;
    final linkToken = _linkToken;
    submitting.value = true;
    errorMessage.value = null;
    try {
      await _repository.destroyAchievementReward(key);
      if (linkToken != _linkToken || linkKey.value != linkSnapshot) {
        return;
      }
      try {
        _logActivity(ActivityActionType.delete, key);
      } catch (_) {
        // Activity log is best-effort; failure (e.g. not registered in
        // tests) must not affect the main flow.
      }
      editingKey.value = null;
      await _refresh();
    } catch (error) {
      if (linkToken != _linkToken || linkKey.value != linkSnapshot) {
        return;
      }
      errorMessage.value = FoxyExceptions.message(error);
      rethrow;
    } finally {
      submitting.value = false;
    }
  });

  void dispose() {
    disposeControllers();
  }

  Future<void> initSignals({required int linkKey}) {
    return setLinkKey(linkKey);
  }

  Future<void> persist() => EntityWrittenEvent.capture(() async {
    if (submitting.value) {
      throw BusyException('operation already in progress');
    }
    final linkSnapshot = linkKey.value;
    if (linkSnapshot == null) {
      throw LinkNotLoadedException('link record not loaded');
    }
    final linkToken = _linkToken;
    final candidate = _collectCandidate();
    final originalKey = editingKey.value;
    submitting.value = true;
    errorMessage.value = null;
    try {
      if (originalKey == null) {
        await _repository.storeAchievementReward(candidate);
      } else {
        await _repository.updateAchievementReward(originalKey, candidate);
      }
      final action = originalKey == null
          ? ActivityActionType.create
          : ActivityActionType.update;
      try {
        _logActivity(action, candidate.id);
      } catch (_) {
        // Activity log is best-effort; failure (e.g. not registered in
        // tests) must not affect the main flow.
      }
      if (linkToken != _linkToken || linkKey.value != linkSnapshot) {
        return;
      }
      entity.value = candidate;
      editingKey.value = candidate.id;
      await _refresh();
    } catch (error) {
      if (linkToken != _linkToken || linkKey.value != linkSnapshot) {
        return;
      }
      if (originalKey == null && error is DuplicateKeyException) {
        await _refresh();
        if (linkToken != _linkToken || isDisposed) rethrow;
      }
      errorMessage.value = FoxyExceptions.message(error);
      rethrow;
    } finally {
      submitting.value = false;
    }
  });

  Future<void> setLinkKey(int linkKey) async {
    if (this.linkKey.value == linkKey && entity.value != null) return;
    _linkToken++;
    this.linkKey.value = linkKey;
    editingKey.value = null;
    await _refresh();
  }

  /// Fires the activity-log event after a write; persistence is handled by
  /// the single ActivityLogListener aspect.
  void _logActivity(ActivityActionType action, int key) {
    EntityWrittenEvent.publish(
      GetIt.instance.get<EventBus>(),
      ActivityLogEntity(
        module: 'achievement_reward',
        actionType: action,
        entityName: key.toString(),
        createdAt: DateTime.now(),
      ),
    );
  }

  Future<void> _refresh() async {
    final token = ++_refreshToken;
    final linkSnapshot = linkKey.value;
    if (linkSnapshot == null) {
      entity.value = null;
      editingKey.value = null;
      return;
    }
    loading.value = true;
    errorMessage.value = null;
    refreshError.value = null;
    try {
      final existing = await _repository.getAchievementReward(linkSnapshot);
      if (token != _refreshToken || isDisposed) return;
      final candidate =
          existing ?? await _repository.createAchievementReward(linkSnapshot);
      if (token != _refreshToken || isDisposed) return;
      entity.value = candidate;
      editingKey.value = existing == null ? null : linkSnapshot;
      _applyCandidate(candidate);
    } catch (error, stackTrace) {
      if (token != _refreshToken || isDisposed) return;
      errorMessage.value = FoxyExceptions.message(error);
      refreshError.value = errorMessage.value;
      LoggerUtil.instance.e(
        'Failed to load single-row editor',
        error: error,
        stackTrace: stackTrace,
      );
    } finally {
      if (token == _refreshToken && !isDisposed) loading.value = false;
    }
  }
}
