// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'creature_list_view_model.dart';

mixin _CreatureListViewModelMixin on FieldControllerMixin, QueryVersionMixin {
  final _repository = GetIt.instance.get<CreatureRepository>();

  final items = signal(<BriefCreatureEntity>[]);

  @override
  final page = signal(1);

  final total = signal(0);

  final loading = signal(false);

  final submitting = signal(false);

  final errorMessage = signal<String?>(null);
  final refreshError = signal<String?>(null);

  late final guidController = registerController(
    IntFilterFieldController(fallback: 0),
  );

  late final idController = registerController(
    IntFilterFieldController(fallback: 0),
  );

  late final mapIdController = registerController(
    IntFilterFieldController(fallback: -1),
  );

  late final zoneIdController = registerController(
    IntFilterFieldController(fallback: -1),
  );

  late final areaIdController = registerController(
    IntFilterFieldController(fallback: -1),
  );

  int _refreshToken = 0;

  Future<void> copy(int key) => EntityWrittenEvent.capture(() async {
    if (submitting.value) {
      throw BusyException('operation already in progress');
    }
    submitting.value = true;
    errorMessage.value = null;
    try {
      await _repository.copyCreature(key);
      _logActivity(ActivityActionType.copy, key);
      await _refresh();
    } catch (error) {
      errorMessage.value = FoxyExceptions.message(error);
      rethrow;
    } finally {
      submitting.value = false;
    }
  }, sourceKey: _repository.activityKey(key));

  Future<void> destroy(int key) => EntityWrittenEvent.capture(() async {
    if (submitting.value) {
      throw BusyException('operation already in progress');
    }
    submitting.value = true;
    errorMessage.value = null;
    try {
      await _repository.destroyCreature(key);
      _logActivity(ActivityActionType.delete, key);
      normalizePageAfterDelete(total.value - 1);
      await _refresh();
    } catch (error) {
      errorMessage.value = FoxyExceptions.message(error);
      rethrow;
    } finally {
      submitting.value = false;
    }
  });

  void dispose() {
    disposeControllers();
  }

  Future<void> initSignals() async {
    await _refresh();
  }

  Future<void> paginate(int page) async {
    this.page.value = page;
    markQueryVersion();
    await _refresh();
  }

  Future<void> reset() async {
    guidController.clear();
    idController.clear();
    mapIdController.clear();
    zoneIdController.clear();
    areaIdController.clear();
    page.value = 1;
    markQueryVersion();
    await _refresh();
  }

  Future<void> search() async {
    page.value = 1;
    markQueryVersion();
    await _refresh();
  }

  CreatureFilter _collectFilter() {
    return CreatureFilter(
      guid: guidController.collect(),
      id: idController.collect(),
      mapId: mapIdController.collect(),
      zoneId: zoneIdController.collect(),
      areaId: areaIdController.collect(),
    );
  }

  /// Fires the activity-log event after a write; persistence is handled by
  /// the single ActivityLogListener aspect.
  void _logActivity(ActivityActionType action, int key) {
    EntityWrittenEvent.publish(
      GetIt.instance.get<EventBus>(),
      ActivityLogEntity(
        module: 'creature',
        actionType: action,
        entityName: key.toString(),
        createdAt: DateTime.now(),
      ),
    );
  }

  Future<void> _refresh() async {
    final token = ++_refreshToken;
    final filter = _collectFilter();
    final currentPage = page.value;
    loading.value = true;
    errorMessage.value = null;
    refreshError.value = null;
    try {
      final (nextItems, nextTotal) = await (
        _repository.getBriefCreatures(page: currentPage, filter: filter),
        _repository.countCreatures(filter: filter),
      ).wait;
      if (token != _refreshToken) return;
      items.value = nextItems;
      total.value = nextTotal;
    } catch (error) {
      if (token != _refreshToken) return;
      LoggerUtil.instance.e('Failed to refresh list: $error');
      errorMessage.value = '刷新列表失败：${FoxyExceptions.message(error)}';
      refreshError.value = errorMessage.value;
    } finally {
      if (token == _refreshToken) loading.value = false;
    }
  }
}
