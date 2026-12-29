import 'package:foxy/feature/game_data/loot/model/loot_template_row.dart';
import 'package:foxy/feature/game_data/loot/view_model/loot_activity.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/form/query_version_mixin.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:signals/signals.dart';

/// Standalone queries use the same repositories as the linked loot tabs.
/// Keep the filter, brief entity and key paired with the owning table.
abstract class LootTemplateGlobalListViewModel<K extends Object, F, R>
    with FieldControllerMixin, QueryVersionMixin {
  final String _module;
  final F Function({required int entry, required String name}) _filter;
  final Future<int> Function({required F filter}) _count;
  final Future<List<R>> Function({required F filter, required int page}) _fetch;
  final LootTemplateRow<K> Function(R) _toRow;
  final Future<K> Function(K) _copy;
  final Future<void> Function(K) _destroy;

  final items = signal(<LootTemplateRow<K>>[]);
  final total = signal(0);
  final loading = signal(false);
  final submitting = signal(false);
  FoxyMessage? lastRefreshFailure;
  final refreshError = signal<String?>(null);

  @override
  final page = signal(1);

  late final filterEntryController = registerController(
    IntFilterFieldController(fallback: 0),
  );
  late final filterNameController = registerController(StringFieldController());

  int _refreshToken = 0;

  LootTemplateGlobalListViewModel({
    required this._module,
    required this._filter,
    required this._count,
    required this._fetch,
    required this._toRow,
    required this._copy,
    required this._destroy,
  });

  Future<void> copy(LootTemplateRow<K> row) =>
      _write(row, ActivityActionType.copy, _copy);

  Future<void> destroy(LootTemplateRow<K> row) =>
      _write(row, ActivityActionType.delete, _destroy);

  void dispose() {
    _refreshToken++;
    disposeControllers();
  }

  Future<void> initSignals() => _refresh();

  Future<void> paginate(int nextPage) => _refresh(nextPage: nextPage);

  Future<void> reset() {
    filterEntryController.clear();
    filterNameController.init('');
    return search();
  }

  Future<void> search() => _refresh(nextPage: 1);

  Future<void> _refresh({int? nextPage}) async {
    final token = ++_refreshToken;
    final currentPage = nextPage ?? page.value;
    loading.value = true;
    lastRefreshFailure = null;
    refreshError.value = null;
    try {
      final filter = _filter(
        entry: filterEntryController.collectOptional() ?? 0,
        name: filterNameController.collect().trim(),
      );
      final count = await _count(filter: filter);
      if (token != _refreshToken || isDisposed) return;
      final records = await _fetch(filter: filter, page: currentPage);
      if (token != _refreshToken || isDisposed) return;
      final rows = records.map(_toRow).toList();
      if (nextPage != null) {
        page.value = nextPage;
        markQueryVersion();
      }
      total.value = count;
      items.value = rows;
    } catch (error) {
      if (token != _refreshToken || isDisposed) return;
      final failure = FoxyExceptions.describe(error);
      lastRefreshFailure = failure;
      refreshError.value = FoxyTexts.chinese.resolve(failure);
    } finally {
      if (token == _refreshToken && !isDisposed) loading.value = false;
    }
  }

  Future<void> _write(
    LootTemplateRow<K> row,
    ActivityActionType action,
    Future<void> Function(K) write,
  ) => EntityWrittenEvent.capture(() async {
    if (submitting.value) {
      throw BusyException('operation already in progress');
    }
    submitting.value = true;
    try {
      await write(row.key);
      LootActivity.log(_module, action, row.entry, row.item);
      if (isDisposed) return;
      if (action == ActivityActionType.delete) {
        normalizePageAfterDelete(total.value - 1);
      }
      await _refresh();
    } finally {
      submitting.value = false;
    }
  });
}
