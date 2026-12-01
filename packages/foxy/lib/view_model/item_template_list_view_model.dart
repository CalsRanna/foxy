import 'package:foxy/entity/activity_log_entity.dart';
import 'package:foxy/entity/item_template_entity.dart';
import 'package:foxy/event/entity_written_event.dart';
import 'package:foxy/event/event_bus.dart';
import 'package:foxy/infrastructure/logging/logger_util.dart';
import 'package:foxy/repository/item_template_repository.dart';
import 'package:foxy/use_case/item_template/copy_item_template_use_case.dart';
import 'package:foxy/use_case/item_template/destroy_item_template_use_case.dart';
import 'package:foxy/view_model/form/field_controller.dart';
import 'package:foxy/view_model/query_version_mixin.dart';
import 'package:foxy_annotation/list_annotations.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'item_template_list_view_model.g.dart';

@FoxyListViewModel()
class ItemTemplateListViewModel
    with
        FieldControllerMixin,
        QueryVersionMixin,
        _ItemTemplateListViewModelMixin {
  late final _copyUseCase = GetIt.instance.get<CopyItemTemplateUseCase>();
  late final _destroyUseCase = GetIt.instance.get<DestroyItemTemplateUseCase>();

  @override
  Future<void> copy(int key) async {
    if (submitting.value) {
      throw BusyException('operation already in progress');
    }
    submitting.value = true;
    errorMessage.value = null;
    try {
      await _copyUseCase.execute(key);
      await _refresh();
    } catch (error) {
      errorMessage.value = FoxyExceptions.message(error);
      rethrow;
    } finally {
      submitting.value = false;
    }
  }

  @override
  Future<void> destroy(int key) async {
    if (submitting.value) {
      throw BusyException('operation already in progress');
    }
    submitting.value = true;
    errorMessage.value = null;
    try {
      await _destroyUseCase.execute(key);
      normalizePageAfterDelete(total.value - 1);
      await _refresh();
    } catch (error) {
      errorMessage.value = FoxyExceptions.message(error);
      rethrow;
    } finally {
      submitting.value = false;
    }
  }
}
