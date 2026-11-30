import 'package:foxy/entity/activity_log_entity.dart';
import 'package:foxy/entity/disenchant_loot_template_entity.dart';
import 'package:foxy/event/entity_written_event.dart';
import 'package:foxy/event/event_bus.dart';
import 'package:foxy/infrastructure/logging/logger_util.dart';
import 'package:foxy/repository/disenchant_loot_template_repository.dart';
import 'package:foxy/view_model/form/field_controller.dart';
import 'package:foxy_annotation/form_annotations.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'disenchant_loot_template_detail_view_model.g.dart';

@FoxyDetailViewModel(flags: {'lootMode'})
class DisenchantLootTemplateDetailViewModel
    with FieldControllerMixin, _DisenchantLootTemplateDetailViewModelMixin {
  final hasReference = signal(false);

  DisenchantLootTemplateDetailViewModel() {
    referenceController.addListener(_syncReferenceState);
  }

  @override
  void dispose() {
    referenceController.removeListener(_syncReferenceState);
    disposeControllers();
  }

  @override
  Future<void> persist() => EntityWrittenEvent.capture(() async {
    if (submitting.value) throw BusyException('operation already in progress');
    final originalKey = persistedKey.value;
    submitting.value = true;
    errorMessage.value = null;
    try {
      final candidate = _collectCandidate();
      final action = originalKey == null
          ? ActivityActionType.create
          : ActivityActionType.update;
      if (originalKey == null) {
        await _repository.storeDisenchantLootTemplate(candidate);
      } else {
        await _repository.updateDisenchantLootTemplate(originalKey, candidate);
      }
      entity.value = candidate;
      persistedKey.value = DisenchantLootTemplateKey.fromEntity(candidate);
      _logActivity(action, candidate);
    } catch (error) {
      errorMessage.value = FoxyExceptions.message(error);
      rethrow;
    } finally {
      submitting.value = false;
    }
  });

  void _syncReferenceState() {
    try {
      final value = referenceController.collect() != 0;
      hasReference.value = value;
      if (value && questRequiredController.collect() != 0) {
        questRequiredController.init(0);
      }
    } on FormatException {
      hasReference.value = false;
    }
  }
}
