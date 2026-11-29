import 'package:foxy/entity/activity_log_entity.dart';
import 'package:foxy/entity/item_enchantment_template_entity.dart';
import 'package:foxy/event/entity_written_event.dart';
import 'package:foxy/event/event_bus.dart';
import 'package:foxy/infrastructure/logging/logger_util.dart';
import 'package:foxy/repository/item_enchantment_template_repository.dart';
import 'package:foxy/view_model/form/field_controller.dart';
import 'package:foxy_annotation/form_annotations.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'item_enchantment_template_detail_view_model.g.dart';

@FoxyDetailViewModel()
class ItemEnchantmentTemplateDetailViewModel
    with FieldControllerMixin, _ItemEnchantmentTemplateDetailViewModelMixin {
  final kindController = EnumFieldController<int>(fallback: 0);

  ItemEnchantmentKind get kind => kindController.collect() == 1
      ? ItemEnchantmentKind.randomSuffix
      : ItemEnchantmentKind.randomProperty;

  @override
  void dispose() {
    kindController.dispose();
    super.dispose();
  }

  Future<void> initWithKind({
    ItemEnchantmentTemplateKey? key,
    ItemEnchantmentKind initialKind = ItemEnchantmentKind.randomProperty,
  }) async {
    kindController.init(
      initialKind == ItemEnchantmentKind.randomSuffix ? 1 : 0,
    );
    await initSignals(key: key);
  }

  @override
  Future<void> persist() => EntityWrittenEvent.capture(() async {
    if (submitting.value) throw BusyException('operation already in progress');
    final candidate = _collectCandidate();
    final originalKey = persistedKey.value;
    submitting.value = true;
    errorMessage.value = null;
    try {
      final action = originalKey == null
          ? ActivityActionType.create
          : ActivityActionType.update;
      if (originalKey == null) {
        await _repository.storeItemEnchantmentTemplate(candidate);
      } else {
        await _repository.updateItemEnchantmentTemplate(originalKey, candidate);
      }
      entity.value = candidate;
      persistedKey.value = ItemEnchantmentTemplateKey.fromEntity(candidate);
      _logActivity(action, candidate);
    } catch (error) {
      errorMessage.value = FoxyExceptions.message(error);
      rethrow;
    } finally {
      submitting.value = false;
    }
  });
}
