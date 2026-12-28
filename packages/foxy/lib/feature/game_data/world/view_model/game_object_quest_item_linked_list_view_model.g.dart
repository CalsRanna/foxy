// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_object_quest_item_linked_list_view_model.dart';

mixin _GameObjectQuestItemLinkedListViewModelMixin on FieldControllerMixin {
  final _repository = GetIt.instance.get<GameObjectQuestItemRepository>();

  final linkKey = signal<int?>(null);

  final items = signal(<BriefGameObjectQuestItemEntity>[]);

  final editingKey = signal<GameObjectQuestItemKey?>(null);

  final selectedKey = signal<GameObjectQuestItemKey?>(null);

  final page = signal(1);

  final total = signal(0);

  final queryVersion = signal(0);

  final loading = signal(false);

  final submitting = signal(false);

  final errorMessage = signal<String?>(null);
  FoxyMessage? lastRefreshFailure;
  final refreshError = signal<String?>(null);

  late final gameObjectEntryController = registerController(
    IntFieldController(),
  );
  late final idxController = registerController(IntFieldController());
  late final itemIdController = registerController(IntFieldController());
  late final verifiedBuildController = registerController(IntFieldController());

  void _afterApplyCandidate(GameObjectQuestItemEntity gameObjectQuestItem) {}

  void _applyCandidate(GameObjectQuestItemEntity gameObjectQuestItem) {
    gameObjectEntryController.init(gameObjectQuestItem.gameObjectEntry);
    idxController.init(gameObjectQuestItem.idx);
    itemIdController.init(gameObjectQuestItem.itemId);
    verifiedBuildController.init(gameObjectQuestItem.verifiedBuild);
    _afterApplyCandidate(gameObjectQuestItem);
  }

  GameObjectQuestItemEntity _collectCandidate() {
    return GameObjectQuestItemEntity(
      gameObjectEntry: gameObjectEntryController.collect(),
      idx: idxController.collect(),
      itemId: itemIdController.collect(),
      verifiedBuild: verifiedBuildController.collect(),
    );
  }

  int _refreshToken = 0;
  int _interactionToken = 0;

  @override
  String get formTableName => 'gameobject_questitem';

  Future<void> copy(GameObjectQuestItemKey key) =>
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
          await _repository.copyGameObjectQuestItem(key);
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
      final candidate = await _repository.createGameObjectQuestItem(link);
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

  Future<void> destroy(GameObjectQuestItemKey key) =>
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
          await _repository.destroyGameObjectQuestItem(key);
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

  Future<void> edit(GameObjectQuestItemKey key) async {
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
      final candidate = await _repository.getGameObjectQuestItem(key);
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
        await _repository.storeGameObjectQuestItem(candidate);
      } else {
        await _repository.updateGameObjectQuestItem(originalKey, candidate);
      }
      final action = originalKey == null
          ? ActivityActionType.create
          : ActivityActionType.update;
      try {
        _logActivity(action, GameObjectQuestItemKey.fromEntity(candidate));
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
    _applyCandidate(GameObjectQuestItemEntity(gameObjectEntry: link));
    await _refresh();
  }

  /// Fires the activity-log event after a write; persistence is handled by
  /// the single ActivityLogListener aspect.
  void _logActivity(ActivityActionType action, GameObjectQuestItemKey key) {
    EntityWrittenEvent.publish(
      GetIt.instance.get<EventBus>(),
      ActivityLogEntity(
        module: 'gameobject_questitem',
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
      final count = await _repository.countGameObjectQuestItems(link);
      if (token != _refreshToken) return;
      final lastPage = max(1, (count / _repository.kPageSize).ceil());
      final nextPage = min(currentPage, lastPage);
      final data = await _repository.getBriefGameObjectQuestItems(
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
