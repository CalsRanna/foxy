// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dbc_faction_template_detail_view_model.dart';

mixin _DbcFactionTemplateDetailViewModelMixin on FieldControllerMixin {
  final _repository = GetIt.instance.get<DbcFactionTemplateRepository>();

  final entity = signal<DbcFactionTemplateEntity?>(null);

  final persistedKey = signal<int?>(null);

  final loading = signal(false);

  final submitting = signal(false);

  final errorMessage = signal<FoxyMessage?>(null);

  late final idController = registerController(IntFieldController());
  late final factionController = registerController(IntFieldController());
  late final flagsController = registerController(FlagFieldController());
  late final factionGroupController = registerController(FlagFieldController());
  late final friendGroupController = registerController(FlagFieldController());
  late final enemyGroupController = registerController(FlagFieldController());
  late final enemies0Controller = registerController(IntFieldController());
  late final enemies1Controller = registerController(IntFieldController());
  late final enemies2Controller = registerController(IntFieldController());
  late final enemies3Controller = registerController(IntFieldController());
  late final friend0Controller = registerController(IntFieldController());
  late final friend1Controller = registerController(IntFieldController());
  late final friend2Controller = registerController(IntFieldController());
  late final friend3Controller = registerController(IntFieldController());

  @override
  bool get canSave => !loading.value && entity.value != null;

  @override
  String get formTableName => 'foxy.dbc_faction_template';

  void dispose() {
    disposeControllers();
  }

  Future<void> initSignals({int? key}) async {
    loading.value = true;
    errorMessage.value = null;
    try {
      if (key == null) {
        final blank = await _repository.createDbcFactionTemplate();
        if (isDisposed) return;
        entity.value = blank;
        _applyCandidate(blank);
        persistedKey.value = null;
        return;
      }
      final result = await _repository.getDbcFactionTemplate(key);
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
        final storedKey = await _repository.storeDbcFactionTemplate(candidate);
        persistedKey.value = storedKey;
        if (storedKey != candidate.id) {
          candidate = candidate.copyWith(id: storedKey);
          applyStoredKey(idController, storedKey);
        }
      } else {
        await _repository.updateDbcFactionTemplate(originalKey, candidate);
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

  void _afterApplyCandidate(DbcFactionTemplateEntity dbcFactionTemplate) {}

  void _applyCandidate(DbcFactionTemplateEntity dbcFactionTemplate) {
    idController.init(dbcFactionTemplate.id);
    factionController.init(dbcFactionTemplate.faction);
    flagsController.init(dbcFactionTemplate.flags);
    factionGroupController.init(dbcFactionTemplate.factionGroup);
    friendGroupController.init(dbcFactionTemplate.friendGroup);
    enemyGroupController.init(dbcFactionTemplate.enemyGroup);
    enemies0Controller.init(dbcFactionTemplate.enemies0);
    enemies1Controller.init(dbcFactionTemplate.enemies1);
    enemies2Controller.init(dbcFactionTemplate.enemies2);
    enemies3Controller.init(dbcFactionTemplate.enemies3);
    friend0Controller.init(dbcFactionTemplate.friend0);
    friend1Controller.init(dbcFactionTemplate.friend1);
    friend2Controller.init(dbcFactionTemplate.friend2);
    friend3Controller.init(dbcFactionTemplate.friend3);
    _afterApplyCandidate(dbcFactionTemplate);
  }

  DbcFactionTemplateEntity _collectCandidate() {
    return DbcFactionTemplateEntity(
      id: idController.collect(),
      faction: factionController.collect(),
      flags: flagsController.collect(),
      factionGroup: factionGroupController.collect(),
      friendGroup: friendGroupController.collect(),
      enemyGroup: enemyGroupController.collect(),
      enemies0: enemies0Controller.collect(),
      enemies1: enemies1Controller.collect(),
      enemies2: enemies2Controller.collect(),
      enemies3: enemies3Controller.collect(),
      friend0: friend0Controller.collect(),
      friend1: friend1Controller.collect(),
      friend2: friend2Controller.collect(),
      friend3: friend3Controller.collect(),
    );
  }

  /// Fires the activity-log event after a write; persistence is handled by
  /// the single ActivityLogListener aspect.
  void _logActivity(
    ActivityActionType action,
    DbcFactionTemplateEntity dbcFactionTemplate,
  ) {
    EntityWrittenEvent.publish(
      GetIt.instance.get<EventBus>(),
      ActivityLogEntity(
        module: 'dbc_faction_template',
        actionType: action,
        entityName: 'DbcFactionTemplate ${dbcFactionTemplate.id}',
        createdAt: DateTime.now(),
      ),
    );
  }
}
