// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dungeon_access_requirement_linked_list_view_model.dart';

mixin _DungeonAccessRequirementLinkedListViewModelMixin
    on FieldControllerMixin {
  final _repository = GetIt.instance.get<DungeonAccessRequirementRepository>();

  final linkKey = signal<int?>(null);

  final items = signal(<BriefDungeonAccessRequirementEntity>[]);

  final editingKey = signal<DungeonAccessRequirementKey?>(null);

  final selectedKey = signal<DungeonAccessRequirementKey?>(null);

  final page = signal(1);

  final total = signal(0);

  final queryVersion = signal(0);

  final loading = signal(false);

  final submitting = signal(false);

  final errorMessage = signal<String?>(null);
  FoxyMessage? lastRefreshFailure;
  final refreshError = signal<String?>(null);

  late final dungeonAccessIdController = registerController(
    IntFieldController(),
  );
  late final requirementTypeController = registerController(
    EnumFieldController<int>(fallback: 0),
  );
  late final requirementIdController = registerController(IntFieldController());
  String? _requirementNoteOriginal;
  late final requirementNoteController = registerController(
    StringFieldController(),
  );
  late final factionController = registerController(
    EnumFieldController<int>(fallback: 2),
  );
  late final leaderOnlyController = registerController(
    EnumFieldController<int>(fallback: 0),
  );
  String? _commentOriginal;
  late final commentController = registerController(StringFieldController());

  void _afterApplyCandidate(
    DungeonAccessRequirementEntity dungeonAccessRequirement,
  ) {}

  void _applyCandidate(
    DungeonAccessRequirementEntity dungeonAccessRequirement,
  ) {
    dungeonAccessIdController.init(dungeonAccessRequirement.dungeonAccessId);
    requirementTypeController.init(dungeonAccessRequirement.requirementType);
    requirementIdController.init(dungeonAccessRequirement.requirementId);
    _requirementNoteOriginal = dungeonAccessRequirement.requirementNote;
    requirementNoteController.init(
      dungeonAccessRequirement.requirementNote ?? '',
    );
    factionController.init(dungeonAccessRequirement.faction);
    leaderOnlyController.init(dungeonAccessRequirement.leaderOnly);
    _commentOriginal = dungeonAccessRequirement.comment;
    commentController.init(dungeonAccessRequirement.comment ?? '');
    _afterApplyCandidate(dungeonAccessRequirement);
  }

  DungeonAccessRequirementEntity _collectCandidate() {
    final requirementNoteText = requirementNoteController.collect();
    final commentText = commentController.collect();
    return DungeonAccessRequirementEntity(
      dungeonAccessId: dungeonAccessIdController.collect(),
      requirementType: requirementTypeController.collect(),
      requirementId: requirementIdController.collect(),
      requirementNote:
          requirementNoteText.isEmpty && _requirementNoteOriginal != ''
          ? null
          : requirementNoteText,
      faction: factionController.collect(),
      leaderOnly: leaderOnlyController.collect(),
      comment: commentText.isEmpty && _commentOriginal != ''
          ? null
          : commentText,
    );
  }

  int _refreshToken = 0;
  int _interactionToken = 0;

  @override
  String get formTableName => 'dungeon_access_requirements';

  Future<void> copy(DungeonAccessRequirementKey key) =>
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
          await _repository.copyDungeonAccessRequirement(key);
          if (token != _interactionToken || linkKey.value != link) return;
          try {
            await _logActivity(ActivityActionType.copy, key);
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
      final candidate = await _repository.createDungeonAccessRequirement(link);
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

  Future<void> destroy(DungeonAccessRequirementKey key) =>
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
          final record = await _repository.getDungeonAccessRequirement(key);
          await _repository.destroyDungeonAccessRequirement(key);
          if (token != _interactionToken || linkKey.value != link) return;
          try {
            await _logActivity(ActivityActionType.delete, key, record);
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

  Future<void> edit(DungeonAccessRequirementKey key) async {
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
      final candidate = await _repository.getDungeonAccessRequirement(key);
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
        await _repository.storeDungeonAccessRequirement(candidate);
      } else {
        await _repository.updateDungeonAccessRequirement(
          originalKey,
          candidate,
        );
      }
      final action = originalKey == null
          ? ActivityActionType.create
          : ActivityActionType.update;
      try {
        await _logActivity(
          action,
          DungeonAccessRequirementKey.fromEntity(candidate),
        );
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
    _applyCandidate(DungeonAccessRequirementEntity(dungeonAccessId: link));
    await _refresh();
  }

  /// Fires the activity-log event after a write; persistence is handled by
  /// the single ActivityLogListener aspect. The default resolves the
  /// record's name from the database via the generated query layer
  /// (pass [record] to skip the lookup, e.g. after a delete); override
  /// in the hand-written class when the business log content differs.
  Future<void> _logActivity(
    ActivityActionType action,
    DungeonAccessRequirementKey key, [
    DungeonAccessRequirementEntity? record,
  ]) async {
    final resolved =
        record ?? await _repository.getDungeonAccessRequirement(key);
    final entityName = resolved == null
        ? key.toString()
        : resolved.comment?.isNotEmpty == true
        ? resolved.comment!
        : key.toString();
    EntityWrittenEvent.publish(
      GetIt.instance.get<EventBus>(),
      ActivityLogEntity(
        module: 'dungeon_access_requirements',
        actionType: action,
        entityName: entityName,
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
      final count = await _repository.countDungeonAccessRequirements(link);
      if (token != _refreshToken) return;
      final lastPage = max(1, (count / _repository.kPageSize).ceil());
      final nextPage = min(currentPage, lastPage);
      final data = await _repository.getBriefDungeonAccessRequirements(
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
