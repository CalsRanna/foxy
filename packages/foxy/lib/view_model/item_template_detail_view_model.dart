import 'package:foxy/entity/activity_log_entity.dart';
import 'package:foxy/entity/item_template_entity.dart';
import 'package:foxy/event/entity_written_event.dart';
import 'package:foxy/event/event_bus.dart';
import 'package:foxy/infrastructure/logging/logger_util.dart';
import 'package:foxy/repository/item_template_repository.dart';
import 'package:foxy/use_case/item_template/save_item_template_use_case.dart';
import 'package:foxy/view_model/form/field_controller.dart';
import 'package:foxy_annotation/form_annotations.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'item_template_detail_view_model.g.dart';

@FoxyDetailViewModel(
  flags: {
    'allowableClass',
    'allowableRace',
    'bagFamily',
    'flags',
    'flagsCustom',
    'flagsExtra',
    'scalingStatValue',
    'socketColor1',
    'socketColor2',
    'socketColor3',
  },
  enums: {
    'ammoType',
    'bonding',
    'className',
    'dmgType1',
    'dmgType2',
    'foodType',
    'inventoryType',
    'languageId',
    'material',
    'pageMaterial',
    'quality',
    'requiredReputationRank',
    'sheath',
    'spellTrigger1',
    'spellTrigger2',
    'spellTrigger3',
    'spellTrigger4',
    'spellTrigger5',
    'statType1',
    'statType10',
    'statType2',
    'statType3',
    'statType4',
    'statType5',
    'statType6',
    'statType7',
    'statType8',
    'statType9',
    'subclass',
  },
)
class ItemTemplateDetailViewModel
    with FieldControllerMixin, _ItemTemplateDetailViewModelMixin {
  late final _saveUseCase = GetIt.instance.get<SaveItemTemplateUseCase>();

  /// Signals

  bool get hasDisenchantLoot => (entity.value?.disenchantId ?? 0) != 0;

  /// Computed conditions
  bool get hasEnchantment =>
      (entity.value?.randomProperty ?? 0) != 0 ||
      (entity.value?.randomSuffix ?? 0) != 0;

  bool get hasItemLoot => ((entity.value?.flags ?? 0) & 4) != 0;

  bool get hasMillingLoot => ((entity.value?.flags ?? 0) & 536870912) != 0;

  bool get hasProspectingLoot => ((entity.value?.flags ?? 0) & 262144) != 0;

  @override
  Future<void> persist() async {
    if (submitting.value) {
      throw BusyException('operation already in progress');
    }
    submitting.value = true;
    errorMessage.value = null;
    try {
      var candidate = _collectCandidate();
      final storedKey = await _saveUseCase.execute(
        SaveItemTemplateInput(
          originalKey: persistedKey.value,
          candidate: candidate,
        ),
      );
      persistedKey.value = storedKey;
      if (storedKey != candidate.entry) {
        candidate = candidate.copyWith(entry: storedKey);
        if (!isDisposed) {
          entryController.init(storedKey);
        }
      }
      entity.value = candidate;
    } catch (error) {
      errorMessage.value = FoxyExceptions.message(error);
      rethrow;
    } finally {
      submitting.value = false;
    }
  }
}
