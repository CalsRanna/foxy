// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_enchantment_template_list_view_model.dart';

mixin _ItemEnchantmentTemplateListViewModelMixin
    on FieldControllerMixin, QueryVersionMixin {
  final _repository = GetIt.instance.get<ItemEnchantmentTemplateRepository>();

  final items = signal(<BriefItemEnchantmentTemplateEntity>[]);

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

  late final enchController = registerController(StringFieldController());

  int _refreshToken = 0;

  Future<void> copy(ItemEnchantmentTemplateKey key) =>
      EntityWrittenEvent.capture(() async {
        if (submitting.value) {
          throw BusyException('operation already in progress');
        }
        submitting.value = true;
        errorMessage.value = null;
        try {
          await _repository.copyItemEnchantmentTemplate(key);
          _logActivity(ActivityActionType.copy, key);
          await _refresh();
        } catch (error) {
          errorMessage.value = FoxyExceptions.message(error);
          rethrow;
        } finally {
          submitting.value = false;
        }
      }, sourceKey: _repository.activityKey(key));

  Future<void> destroy(ItemEnchantmentTemplateKey key) =>
      EntityWrittenEvent.capture(() async {
        if (submitting.value) {
          throw BusyException('operation already in progress');
        }
        submitting.value = true;
        errorMessage.value = null;
        try {
          await _repository.destroyItemEnchantmentTemplate(key);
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
    entryController.clear();
    enchController.init('');
    page.value = 1;
    markQueryVersion();
    await _refresh();
  }

  Future<void> search() async {
    page.value = 1;
    markQueryVersion();
    await _refresh();
  }

  ItemEnchantmentTemplateFilter _collectFilter() {
    return ItemEnchantmentTemplateFilter(
      entry: entryController.collect(),
      ench: enchController.collect(),
    );
  }

  /// Fires the activity-log event after a write; persistence is handled by
  /// the single ActivityLogListener aspect.
  void _logActivity(ActivityActionType action, ItemEnchantmentTemplateKey key) {
    EntityWrittenEvent.publish(
      GetIt.instance.get<EventBus>(),
      ActivityLogEntity(
        module: 'item_enchantment_template',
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
    lastRefreshFailure = null;
    refreshError.value = null;
    try {
      final (nextItems, nextTotal) = await (
        _repository.getBriefItemEnchantmentTemplates(
          page: currentPage,
          filter: filter,
        ),
        _repository.countItemEnchantmentTemplates(filter: filter),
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
