import 'package:foxy/entity/activity_log_entity.dart';
import 'package:foxy/entity/npc_vendor_entity.dart';
import 'package:foxy/event/entity_written_event.dart';
import 'package:foxy/event/event_bus.dart';
import 'package:foxy/repository/npc_vendor_repository.dart';
import 'package:foxy/view_model/form/field_controller.dart';
import 'package:foxy/view_model/query_version_mixin.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

/// Global list ViewModel for standalone `npc_vendor` lookup.
class NpcVendorGlobalListViewModel
    with FieldControllerMixin, QueryVersionMixin {
  final _repository = GetIt.instance.get<NpcVendorRepository>();

  final items = signal<List<BriefNpcVendorEntity>>(const []);
  final total = signal(0);
  final loading = signal(false);
  final submitting = signal(false);
  final refreshError = signal<String?>(null);

  @override
  final page = signal(1);

  late final filterEntryController = registerController(
    StringFieldController(),
  );
  late final filterItemController = registerController(StringFieldController());
  late final filterItemNameController = registerController(
    StringFieldController(),
  );
  late final filterExtendedCostController = registerController(
    StringFieldController(),
  );

  int _refreshToken = 0;

  Future<void> destroy(NpcVendorKey key) =>
      EntityWrittenEvent.capture(() async {
        if (submitting.value) {
          throw BusyException('operation already in progress');
        }
        submitting.value = true;
        try {
          await _repository.destroyNpcVendor(key);
          _logActivity(ActivityActionType.delete, key);
          normalizePageAfterDelete(total.value - 1);
          await _refresh();
        } finally {
          submitting.value = false;
        }
      });

  void dispose() {
    _refreshToken++;
    disposeControllers();
  }

  Future<void> initSignals() => _refresh();

  Future<void> paginate(int nextPage) async {
    page.value = nextPage;
    markQueryVersion();
    await _refresh();
  }

  Future<void> reset() async {
    filterEntryController.init('');
    filterItemController.init('');
    filterItemNameController.init('');
    filterExtendedCostController.init('');
    page.value = 1;
    markQueryVersion();
    await _refresh();
  }

  Future<void> search() async {
    page.value = 1;
    markQueryVersion();
    await _refresh();
  }

  void _logActivity(ActivityActionType action, NpcVendorKey key) {
    try {
      EntityWrittenEvent.publish(
        GetIt.instance.get<EventBus>(),
        ActivityLogEntity(
          module: 'npc_vendor',
          actionType: action,
          entityName: '${key.entry}:${key.item}',
          createdAt: DateTime.now(),
        ),
      );
    } catch (_) {}
  }

  Future<void> _refresh() async {
    final token = ++_refreshToken;
    loading.value = true;
    refreshError.value = null;
    final entry = filterEntryController.collect().trim();
    final item = filterItemController.collect().trim();
    final itemName = filterItemNameController.collect().trim();
    final extendedCost = filterExtendedCostController.collect().trim();
    try {
      final count = await _repository.countAllNpcVendors(
        entry: entry,
        item: item,
        itemName: itemName,
        extendedCost: extendedCost,
      );
      final rows = await _repository.getAllBriefNpcVendors(
        entry: entry,
        item: item,
        itemName: itemName,
        extendedCost: extendedCost,
        page: page.value,
      );
      if (token != _refreshToken || isDisposed) return;
      total.value = count;
      items.value = rows;
    } catch (error) {
      if (token != _refreshToken || isDisposed) return;
      refreshError.value = FoxyExceptions.message(error);
    } finally {
      if (token == _refreshToken && !isDisposed) loading.value = false;
    }
  }
}
