import 'package:foxy/feature/game_data/world/entity/player_create_info_cast_spell_entity.dart';
import 'package:foxy/feature/game_data/world/entity/player_create_info_entity.dart';
import 'package:foxy/feature/game_data/world/repository/player_create_info_cast_spell_repository.dart';
import 'package:foxy/feature/game_data/world/view_model/player_create_info_linked_list_view_model.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';

part 'player_create_info_cast_spell_linked_list_view_model.g.dart';

@FoxyDetailViewModel(flags: {'classMask', 'raceMask'}, skeleton: false)
class PlayerCreateInfoCastSpellLinkedListViewModel
    extends
        PlayerCreateInfoLinkedListViewModel<
          PlayerCreateInfoCastSpellKey,
          BriefPlayerCreateInfoCastSpellEntity
        >
    with
        FieldControllerMixin,
        _PlayerCreateInfoCastSpellLinkedListViewModelMixin {
  final _repository = GetIt.instance.get<PlayerCreateInfoCastSpellRepository>();

  @override
  int get pageSize => _repository.kPageSize;

  @override
  Future<int> countRows(PlayerCreateInfoKey link) =>
      _repository.countPlayerCreateInfoCastSpells(link.race, link.class_);

  Future<void> create() async {
    if (submitting.value) throw BusyException('operation already in progress');
    final link = linkKey.value;
    if (link == null) {
      throw LinkNotLoadedException('link record not loaded');
    }
    final token = beginInteraction();
    errorMessage.value = null;
    try {
      final candidate = await _repository.createPlayerCreateInfoCastSpell(
        link.race,
        link.class_,
      );
      if (!isCurrentInteraction(token, link)) return;
      editingKey.value = null;
      selectedKey.value = null;
      _applyCandidate(candidate);
    } catch (error) {
      if (!isCurrentInteraction(token, link)) {
        return;
      }
      errorMessage.value = FoxyExceptions.describe(error);
      rethrow;
    }
  }

  Future<void> destroy(PlayerCreateInfoCastSpellKey key) =>
      EntityWrittenEvent.capture(() async {
        if (submitting.value) {
          throw BusyException('operation already in progress');
        }
        final link = linkKey.value;
        if (link == null) {
          throw LinkNotLoadedException('link record not loaded');
        }
        final token = beginInteraction();
        submitting.value = true;
        errorMessage.value = null;
        try {
          await _repository.destroyPlayerCreateInfoCastSpell(key);
          try {
            _logActivity(
              ActivityActionType.delete,
              const PlayerCreateInfoCastSpellEntity(),
            );
          } catch (_) {
            // Activity log is best-effort; failure (e.g. not registered in
            // tests) must not affect the main flow.
          }
          if (!isCurrentInteraction(token, link)) return;
          await refresh();
        } catch (error) {
          if (!isCurrentInteraction(token, link)) {
            return;
          }
          errorMessage.value = FoxyExceptions.describe(error);
          rethrow;
        } finally {
          submitting.value = false;
        }
      });

  void dispose() => disposeControllers();

  Future<void> edit(PlayerCreateInfoCastSpellKey key) async {
    if (submitting.value) throw BusyException('operation already in progress');
    final link = linkKey.value;
    if (link == null) {
      throw LinkNotLoadedException('link record not loaded');
    }
    final token = beginInteraction();
    editingKey.value = key;
    selectedKey.value = key;
    loading.value = true;
    errorMessage.value = null;
    try {
      final candidate = await _repository.getPlayerCreateInfoCastSpell(key);
      if (!isCurrentInteraction(token, link)) return;
      if (candidate == null) {
        throw RecordNotFoundException('record not found');
      }
      _applyCandidate(candidate);
    } catch (error) {
      if (!isCurrentInteraction(token, link)) {
        return;
      }
      editingKey.value = null;
      errorMessage.value = FoxyExceptions.describe(error);
      rethrow;
    } finally {
      if (isCurrentInteraction(token, link)) loading.value = false;
    }
  }

  @override
  Future<List<BriefPlayerCreateInfoCastSpellEntity>> fetchRows(
    PlayerCreateInfoKey link,
    int page,
  ) => _repository.getBriefPlayerCreateInfoCastSpells(
    link.race,
    link.class_,
    page: page,
  );

  Future<void> persist() => EntityWrittenEvent.capture(() async {
    if (submitting.value) throw BusyException('operation already in progress');
    final link = linkKey.value;
    if (link == null) {
      throw LinkNotLoadedException('link record not loaded');
    }
    final candidate = _collectCandidate();
    final originalKey = editingKey.value;
    final token = beginInteraction();
    submitting.value = true;
    errorMessage.value = null;
    try {
      if (originalKey == null) {
        await _repository.storePlayerCreateInfoCastSpell(candidate);
      } else {
        await _repository.updatePlayerCreateInfoCastSpell(
          originalKey,
          candidate,
        );
      }
      _logActivity(
        originalKey == null
            ? ActivityActionType.create
            : ActivityActionType.update,
        candidate,
      );
      if (!isCurrentInteraction(token, link)) return;
      await refresh();
    } catch (error) {
      if (!isCurrentInteraction(token, link)) {
        return;
      }
      errorMessage.value = FoxyExceptions.describe(error);
      rethrow;
    } finally {
      submitting.value = false;
    }
  });

  @override
  void resetDraft(PlayerCreateInfoKey link) {
    _applyCandidate(const PlayerCreateInfoCastSpellEntity());
  }
}
