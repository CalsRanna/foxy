import 'package:foxy/entity/activity_log_entity.dart';
import 'package:foxy/entity/npc_text_entity.dart';
import 'package:foxy/event/entity_written_event.dart';
import 'package:foxy/event/event_bus.dart';
import 'package:foxy/infrastructure/logging/logger_util.dart';
import 'package:foxy/repository/npc_text_repository.dart';
import 'package:foxy/use_case/gossip_menu/save_npc_text_use_case.dart';
import 'package:foxy/view_model/form/field_controller.dart';
import 'package:foxy_annotation/form_annotations.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'npc_text_detail_view_model.g.dart';

@FoxyDetailViewModel(
  enums: {
    'lang0',
    'lang1',
    'lang2',
    'lang3',
    'lang4',
    'lang5',
    'lang6',
    'lang7',
  },
)
class NpcTextDetailViewModel
    with FieldControllerMixin, _NpcTextDetailViewModelMixin {
  late final _saveUseCase = GetIt.instance.get<SaveNpcTextUseCase>();

  @override
  Future<void> persist() async {
    if (submitting.value) {
      throw BusyException('operation already in progress');
    }
    submitting.value = true;
    errorMessage.value = null;
    try {
      var candidate = _collectCandidate();
      final result = await _saveUseCase.execute(
        SaveNpcTextInput(
          originalKey: persistedKey.value,
          candidate: candidate,
          originalLocaleKey: null,
          localeCandidate: null,
        ),
      );
      persistedKey.value = result.persistedKey;
      if (result.persistedKey != candidate.id) {
        candidate = candidate.copyWith(id: result.persistedKey);
        if (!isDisposed) {
          idController.init(result.persistedKey);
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
