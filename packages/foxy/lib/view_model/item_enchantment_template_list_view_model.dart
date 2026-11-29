import 'dart:math';

import 'package:foxy/entity/activity_log_entity.dart';
import 'package:foxy/entity/brief_item_enchantment_template_entity.dart';
import 'package:foxy/entity/item_enchantment_template_entity.dart';
import 'package:foxy/event/entity_written_event.dart';
import 'package:foxy/event/event_bus.dart';
import 'package:foxy/infrastructure/logging/logger_util.dart';
import 'package:foxy/repository/item_enchantment_template_repository.dart';
import 'package:foxy/view_model/form/field_controller.dart';
import 'package:foxy/view_model/query_version_mixin.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

class ItemEnchantmentTemplateListViewModel
    with FieldControllerMixin, QueryVersionMixin {
  final _repository = GetIt.instance.get<ItemEnchantmentTemplateRepository>();

  late final entryController = registerController(StringFieldController());
  late final enchController = registerController(StringFieldController());

  final items = signal<List<BriefItemEnchantmentTemplateEntity>>([]);
  @override
  final page = signal(1);
  final total = signal(0);
  final loading = signal(false);
  final submitting = signal(false);
  final errorMessage = signal<String?>(null);
  final refreshError = signal<String?>(null);

  int _refreshToken = 0;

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

  void dispose() => disposeControllers();

  Future<void> initSignals() async {
    await _refresh();
  }

  Future<void> paginate(int nextPage) async {
    page.value = nextPage;
    markQueryVersion();
    await _refresh();
  }

  Future<void> reset() async {
    entryController.init('');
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

  void _logActivity(ActivityActionType action, ItemEnchantmentTemplateKey key) {
    try {
      EntityWrittenEvent.publish(
        GetIt.instance.get<EventBus>(),
        ActivityLogEntity(
          module: 'item_enchantment_template',
          actionType: action,
          entityName: '${key.entry}:${key.ench}',
          createdAt: DateTime.now(),
        ),
      );
    } catch (_) {
      // Activity log is best-effort.
    }
  }

  Future<void> _refresh() async {
    final token = ++_refreshToken;
    loading.value = true;
    errorMessage.value = null;
    refreshError.value = null;
    final filter = ItemEnchantmentTemplateFilter(
      entry: entryController.collect().trim(),
      ench: enchController.collect().trim(),
    );
    try {
      final count = await _repository.countItemEnchantmentTemplates(
        filter: filter,
      );
      if (token != _refreshToken || isDisposed) return;
      final lastPage = max(1, (count / _repository.kPageSize).ceil());
      final nextPage = min(page.value, lastPage);
      final data = await _repository.getBriefItemEnchantmentTemplates(
        filter: filter,
        page: nextPage,
      );
      if (token != _refreshToken || isDisposed) return;
      page.value = nextPage;
      items.value = data;
      total.value = count;
    } catch (error, stackTrace) {
      if (token != _refreshToken || isDisposed) return;
      errorMessage.value = FoxyExceptions.message(error);
      refreshError.value = errorMessage.value;
      LoggerUtil.instance.e(
        'Failed to load item enchantment templates',
        error: error,
        stackTrace: stackTrace,
      );
    } finally {
      if (token == _refreshToken && !isDisposed) loading.value = false;
    }
  }
}
