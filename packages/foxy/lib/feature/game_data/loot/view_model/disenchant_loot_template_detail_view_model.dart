import 'package:foxy/feature/game_data/loot/entity/disenchant_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/repository/disenchant_loot_template_repository.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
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
    if (!canSave) throw RecordNotFoundException('detail not loaded');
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
      errorMessage.value = FoxyExceptions.describe(error);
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
