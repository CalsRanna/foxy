// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fishing_loot_template_list_view_model.dart';

mixin _FishingLootTemplateListViewModelMixin
    on FieldControllerMixin, QueryVersionMixin {
  final _repository = GetIt.instance.get<FishingLootTemplateRepository>();

  final items = signal(<BriefFishingLootTemplateEntity>[]);

  @override
  final page = signal(1);

  final total = signal(0);

  final loading = signal(false);

  final submitting = signal(false);

  final errorMessage = signal<String?>(null);
  FoxyMessage? lastRefreshFailure;
  final refreshError = signal<String?>(null);

  late final entryController = registerController(
    IntFilterFieldController(fallback: 0),
  );

  late final areaNameController = registerController(StringFieldController());

  late final nameController = registerController(StringFieldController());

  int _refreshToken = 0;

  Future<void> copy(FishingLootTemplateKey key) =>
      EntityWrittenEvent.capture(() async {
        if (submitting.value) {
          throw BusyException('operation already in progress');
        }
        submitting.value = true;
        errorMessage.value = null;
        try {
          await _repository.copyFishingLootTemplate(key);
          await _logActivity(ActivityActionType.copy, key);
          await _refresh();
        } catch (error) {
          errorMessage.value = FoxyExceptions.message(error);
          rethrow;
        } finally {
          submitting.value = false;
        }
      }, sourceKey: _repository.activityKey(key));

  Future<void> destroy(FishingLootTemplateKey key) =>
      EntityWrittenEvent.capture(() async {
        if (submitting.value) {
          throw BusyException('operation already in progress');
        }
        submitting.value = true;
        errorMessage.value = null;
        try {
          final record = await _repository.getFishingLootTemplate(key);
          await _repository.destroyFishingLootTemplate(key);
          await _logActivity(ActivityActionType.delete, key, record);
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
    entryController.clear();
    areaNameController.init('');
    nameController.init('');
    page.value = 1;
    markQueryVersion();
    await _refresh();
  }

  Future<void> search() async {
    page.value = 1;
    markQueryVersion();
    await _refresh();
  }

  FishingLootTemplateFilter _collectFilter() {
    return FishingLootTemplateFilter(
      entry: entryController.collect(),
      areaName: areaNameController.collect(),
      name: nameController.collect(),
    );
  }

  /// Fires the activity-log event after a write; persistence is handled by
  /// the single ActivityLogListener aspect. The default resolves the
  /// record's name from the database via the generated query layer
  /// (pass [record] to skip the lookup, e.g. after a delete); override
  /// in the hand-written class when the business log content differs.
  Future<void> _logActivity(
    ActivityActionType action,
    FishingLootTemplateKey key, [
    FishingLootTemplateEntity? record,
  ]) async {
    final resolved = record ?? await _repository.getFishingLootTemplate(key);
    final entityName = resolved == null
        ? key.toString()
        : resolved.comment.isNotEmpty
        ? resolved.comment
        : key.toString();
    EntityWrittenEvent.publish(
      GetIt.instance.get<EventBus>(),
      ActivityLogEntity(
        module: 'fishing_loot_template',
        actionType: action,
        entityName: entityName,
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
    lastRefreshFailure = null;
    refreshError.value = null;
    try {
      final (nextItems, nextTotal) = await (
        _repository.getBriefFishingLootTemplates(
          page: currentPage,
          filter: filter,
        ),
        _repository.countFishingLootTemplates(filter: filter),
      ).wait;
      if (token != _refreshToken) return;
      items.value = nextItems;
      total.value = nextTotal;
    } catch (error) {
      if (token != _refreshToken) return;
      LoggerUtil.instance.e('Failed to refresh list: $error');
      final failure = FoxyTexts.msg.errors.refreshFailed(
        FoxyExceptions.describe(error),
      );
      lastRefreshFailure = failure;
      errorMessage.value = FoxyTexts.chinese.resolve(failure);
      refreshError.value = errorMessage.value;
    } finally {
      if (token == _refreshToken) loading.value = false;
    }
  }
}
