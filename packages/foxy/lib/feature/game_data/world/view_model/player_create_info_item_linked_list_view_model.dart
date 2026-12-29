import 'package:foxy/feature/game_data/world/entity/player_create_info_entity.dart';
import 'package:foxy/feature/game_data/world/entity/player_create_info_item_entity.dart';
import 'package:foxy/feature/game_data/world/repository/player_create_info_item_repository.dart';
import 'package:foxy/feature/game_data/world/view_model/player_create_info_linked_list_view_model.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';

part 'player_create_info_item_linked_list_view_model.g.dart';

@FoxyDetailViewModel(enums: {'class_', 'race'}, skeleton: false)
class PlayerCreateInfoItemLinkedListViewModel
    extends
        PlayerCreateInfoLinkedListViewModel<
          PlayerCreateInfoItemKey,
          BriefPlayerCreateInfoItemEntity
        >
    with FieldControllerMixin, _PlayerCreateInfoItemLinkedListViewModelMixin {
  final _repository = GetIt.instance.get<PlayerCreateInfoItemRepository>();

  @override
  int get pageSize => _repository.kPageSize;

  @override
  Future<int> countRows(PlayerCreateInfoKey link) =>
      _repository.countPlayerCreateInfoItems(link.race, link.class_);

  Future<void> create() async {
    if (submitting.value) throw BusyException('operation already in progress');
    final link = linkKey.value;
    if (link == null) {
      throw LinkNotLoadedException('link record not loaded');
    }
    final token = beginInteraction();
    errorMessage.value = null;
    try {
      final candidate = await _repository.createPlayerCreateInfoItem(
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

  Future<void> destroy(PlayerCreateInfoItemKey key) =>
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
          await _repository.destroyPlayerCreateInfoItem(key);
          try {
            _logActivity(
              ActivityActionType.delete,
              const PlayerCreateInfoItemEntity(),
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

  Future<void> edit(PlayerCreateInfoItemKey key) async {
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
      final candidate = await _repository.getPlayerCreateInfoItem(key);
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
  Future<List<BriefPlayerCreateInfoItemEntity>> fetchRows(
    PlayerCreateInfoKey link,
    int page,
  ) => _repository.getBriefPlayerCreateInfoItems(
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
        await _repository.storePlayerCreateInfoItem(candidate);
      } else {
        await _repository.updatePlayerCreateInfoItem(originalKey, candidate);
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
    _applyCandidate(
      PlayerCreateInfoItemEntity(race: link.race, class_: link.class_),
    );
  }
}
