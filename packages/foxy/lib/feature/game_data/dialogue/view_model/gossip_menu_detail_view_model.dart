import 'package:foxy/feature/game_data/dialogue/entity/gossip_menu_entity.dart';
import 'package:foxy/feature/game_data/dialogue/repository/gossip_menu_repository.dart';
import 'package:foxy/feature/game_data/dialogue/repository/npc_text_repository.dart';
import 'package:foxy/feature/game_data/dialogue/use_case/create_gossip_menu_use_case.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'gossip_menu_detail_view_model.g.dart';

@FoxyDetailViewModel()
class GossipMenuDetailViewModel
    with FieldControllerMixin, _GossipMenuDetailViewModelMixin {
  final _npcTextRepository = GetIt.instance.get<NpcTextRepository>();
  final _createUseCase = GetIt.instance.get<CreateGossipMenuUseCase>();

  int? _reservedTextId;

  @override
  Future<void> initSignals({GossipMenuKey? key}) async {
    loading.value = true;
    errorMessage.value = null;
    try {
      if (key == null) {
        final reservedText = await _npcTextRepository.createNpcText();
        final blank = (await _repository.createGossipMenu()).copyWith(
          textId: reservedText.id,
        );
        if (isDisposed) return;
        _reservedTextId = reservedText.id;
        entity.value = blank;
        _applyCandidate(blank);
        persistedKey.value = null;
        return;
      }
      final existing = await _repository.getGossipMenu(key);
      if (existing == null) {
        throw RecordNotFoundException('record not found');
      }
      if (isDisposed) return;
      _reservedTextId = null;
      entity.value = existing;
      _applyCandidate(existing);
      persistedKey.value = key;
    } catch (error, stackTrace) {
      entity.value = null;
      errorMessage.value = FoxyExceptions.describe(error);
      LoggerUtil.instance.e(
        'Failed to load details',
        error: error,
        stackTrace: stackTrace,
      );
      rethrow;
    } finally {
      loading.value = false;
    }
  }

  @override
  Future<void> persist() async {
    if (!canSave) throw RecordNotFoundException('detail not loaded');
    if (submitting.value) throw BusyException('operation already in progress');
    submitting.value = true;
    errorMessage.value = null;
    try {
      final candidate = _collectCandidate();
      if (candidate.menuId <= 0) throw ValidationException('invalid MenuID');
      if (candidate.textId <= 0) {
        throw ValidationException('invalid NPC text selection');
      }
      // The reserved text row of the create path (backfilled by
      // CreateGossipMenuUseCase) need not pre-exist; all other paths (edit,
      // or changing textId to another value after creation) must point at a
      // real npc_text row, otherwise core loads the menu with empty text
      // after persisting.
      if (candidate.textId != _reservedTextId) {
        final text = await _npcTextRepository.getNpcText(candidate.textId);
        if (text == null) {
          throw ValidationException(
            'NPC text does not exist: ${candidate.textId}',
          );
        }
      }
      final originalKey = persistedKey.value;
      if (originalKey == null) {
        await _createUseCase.execute(
          CreateGossipMenuInput(
            candidate: candidate,
            reservedTextId: _reservedTextId,
          ),
        );
      } else {
        await EntityWrittenEvent.capture(() async {
          await _repository.updateGossipMenu(originalKey, candidate);
          _logActivity(ActivityActionType.update, candidate);
        });
      }
      persistedKey.value = GossipMenuKey.fromEntity(candidate);
      entity.value = candidate;
    } catch (error) {
      errorMessage.value = FoxyExceptions.describe(error);
      rethrow;
    } finally {
      submitting.value = false;
    }
  }
}
