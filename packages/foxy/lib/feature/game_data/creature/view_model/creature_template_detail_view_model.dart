import 'package:foxy/feature/game_data/creature/entity/creature_template_entity.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_template_repository.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'creature_template_detail_view_model.g.dart';

@FoxyDetailViewModel(
  flags: {
    'dynamicFlags',
    'flagsExtra',
    'npcFlag',
    'typeFlags',
    'unitFlags',
    'unitFlags2',
  },
  enums: {
    'damageSchool': 0,
    'exp': 0,
    'family': 0,
    'movementType': 0,
    'racialLeader': 0,
    'rank': 0,
    'regenHealth': 0,
    'type': 0,
    'unitClass': 1,
  },
)
class CreatureTemplateDetailViewModel
    with FieldControllerMixin, _CreatureTemplateDetailViewModelMixin {
  /// Collects data from all fields to build the CreatureTemplate

  /// Leaves the page
  @override
  Future<void> persist() => EntityWrittenEvent.capture(() async {
    if (!canSave) throw RecordNotFoundException('detail not loaded');
    if (submitting.value) throw BusyException('operation already in progress');
    submitting.value = true;
    errorMessage.value = null;
    try {
      var candidate = _collectCandidate();
      if (candidate.entry <= 0) {
        throw ValidationException('invalid creature template entry');
      }
      final originalKey = persistedKey.value;
      final action = originalKey == null
          ? ActivityActionType.create
          : ActivityActionType.update;
      if (originalKey == null) {
        // store returns the actual written key: a duplicate-key retry may
        // reallocate it, so persistedKey and the entry field must reflect
        // reality.
        final storedKey = await _repository.storeCreatureTemplate(candidate);
        if (storedKey != candidate.entry) {
          candidate = candidate.copyWith(entry: storedKey);
          applyStoredKey(entryController, storedKey);
        }
        persistedKey.value = storedKey;
      } else {
        await _repository.updateCreatureTemplate(originalKey, candidate);
        persistedKey.value = candidate.entry;
      }
      entity.value = candidate;
      _logActivity(action, candidate);
    } catch (error) {
      errorMessage.value = FoxyExceptions.describe(error);
      rethrow;
    } finally {
      submitting.value = false;
    }
  });
}
