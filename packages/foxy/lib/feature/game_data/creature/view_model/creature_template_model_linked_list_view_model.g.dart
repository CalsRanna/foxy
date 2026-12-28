// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'creature_template_model_linked_list_view_model.dart';

mixin _CreatureTemplateModelLinkedListViewModelMixin on FieldControllerMixin {
  final _repository = GetIt.instance.get<CreatureTemplateModelRepository>();

  final linkKey = signal<int?>(null);

  final items = signal(<BriefCreatureTemplateModelEntity>[]);

  final editingKey = signal<CreatureTemplateModelKey?>(null);

  final selectedKey = signal<CreatureTemplateModelKey?>(null);

  final page = signal(1);

  final total = signal(0);

  final queryVersion = signal(0);

  final loading = signal(false);

  final submitting = signal(false);

  final errorMessage = signal<String?>(null);
  FoxyMessage? lastRefreshFailure;
  final refreshError = signal<String?>(null);

  late final creatureIDController = registerController(IntFieldController());
  late final idxController = registerController(IntFieldController());
  late final creatureDisplayIDController = registerController(
    IntFieldController(),
  );
  late final displayScaleController = registerController(
    DoubleFieldController(),
  );
  late final probabilityController = registerController(
    DoubleFieldController(),
  );
  late final verifiedBuildController = registerController(IntFieldController());

  void _afterApplyCandidate(
    CreatureTemplateModelEntity creatureTemplateModel,
  ) {}

  void _applyCandidate(CreatureTemplateModelEntity creatureTemplateModel) {
    creatureIDController.init(creatureTemplateModel.creatureID);
    idxController.init(creatureTemplateModel.idx);
    creatureDisplayIDController.init(creatureTemplateModel.creatureDisplayID);
    displayScaleController.init(creatureTemplateModel.displayScale);
    probabilityController.init(creatureTemplateModel.probability);
    verifiedBuildController.init(creatureTemplateModel.verifiedBuild);
    _afterApplyCandidate(creatureTemplateModel);
  }

  CreatureTemplateModelEntity _collectCandidate() {
    return CreatureTemplateModelEntity(
      creatureID: creatureIDController.collect(),
      idx: idxController.collect(),
      creatureDisplayID: creatureDisplayIDController.collect(),
      displayScale: displayScaleController.collect(),
      probability: probabilityController.collect(),
      verifiedBuild: verifiedBuildController.collect(),
    );
  }

  int _refreshToken = 0;
  int _interactionToken = 0;

  @override
  String get formTableName => 'creature_template_model';

  Future<void> copy(CreatureTemplateModelKey key) =>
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
          await _repository.copyCreatureTemplateModel(key);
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
      final candidate = await _repository.createCreatureTemplateModel(link);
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

  Future<void> destroy(CreatureTemplateModelKey key) =>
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
          await _repository.destroyCreatureTemplateModel(key);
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

  Future<void> edit(CreatureTemplateModelKey key) async {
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
      final candidate = await _repository.getCreatureTemplateModel(key);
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
        await _repository.storeCreatureTemplateModel(candidate);
      } else {
        await _repository.updateCreatureTemplateModel(originalKey, candidate);
      }
      final action = originalKey == null
          ? ActivityActionType.create
          : ActivityActionType.update;
      try {
        _logActivity(action, CreatureTemplateModelKey.fromEntity(candidate));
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
    _applyCandidate(CreatureTemplateModelEntity(creatureID: link));
    await _refresh();
  }

  /// Fires the activity-log event after a write; persistence is handled by
  /// the single ActivityLogListener aspect.
  void _logActivity(ActivityActionType action, CreatureTemplateModelKey key) {
    EntityWrittenEvent.publish(
      GetIt.instance.get<EventBus>(),
      ActivityLogEntity(
        module: 'creature_template_model',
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
      final count = await _repository.countCreatureTemplateModels(link);
      if (token != _refreshToken) return;
      final lastPage = max(1, (count / _repository.kPageSize).ceil());
      final nextPage = min(currentPage, lastPage);
      final data = await _repository.getBriefCreatureTemplateModels(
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
