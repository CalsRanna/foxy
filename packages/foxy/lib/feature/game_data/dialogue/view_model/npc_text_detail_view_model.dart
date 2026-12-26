import 'package:foxy/feature/game_data/dialogue/entity/npc_text_entity.dart';
import 'package:foxy/feature/game_data/dialogue/repository/npc_text_repository.dart';
import 'package:foxy/feature/game_data/dialogue/use_case/save_npc_text_use_case.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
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
    if (!canSave) throw RecordNotFoundException('detail not loaded');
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
        applyStoredKey(idController, result.persistedKey);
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
