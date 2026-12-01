import 'package:foxy/entity/activity_log_entity.dart';
import 'package:foxy/entity/npc_text_entity.dart';
import 'package:foxy/event/entity_written_event.dart';
import 'package:foxy/event/event_bus.dart';
import 'package:foxy/infrastructure/logging/logger_util.dart';
import 'package:foxy/repository/npc_text_repository.dart';
import 'package:foxy/use_case/gossip_menu/destroy_npc_text_use_case.dart';
import 'package:foxy/view_model/form/field_controller.dart';
import 'package:foxy/view_model/query_version_mixin.dart';
import 'package:foxy_annotation/list_annotations.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'npc_text_list_view_model.g.dart';

@FoxyListViewModel()
class NpcTextListViewModel
    with FieldControllerMixin, QueryVersionMixin, _NpcTextListViewModelMixin {
  late final _destroyUseCase = GetIt.instance.get<DestroyNpcTextUseCase>();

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
