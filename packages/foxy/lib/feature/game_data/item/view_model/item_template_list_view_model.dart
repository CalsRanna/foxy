import 'package:foxy/feature/game_data/item/entity/item_template_entity.dart';
import 'package:foxy/feature/game_data/item/repository/item_template_repository.dart';
import 'package:foxy/feature/game_data/item/use_case/copy_item_template_use_case.dart';
import 'package:foxy/feature/game_data/item/use_case/destroy_item_template_use_case.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/form/query_version_mixin.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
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
      errorMessage.value = FoxyExceptions.describe(error);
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
      errorMessage.value = FoxyExceptions.describe(error);
      rethrow;
    } finally {
      submitting.value = false;
    }
  }
}
