import 'package:foxy/feature/game_data/dialogue/entity/gossip_menu_option_entity.dart';
import 'package:foxy/feature/game_data/dialogue/repository/gossip_menu_option_repository.dart';
import 'package:foxy_core/foxy_core.dart';

final class SaveGossipMenuOptionUseCase {
  final GossipMenuOptionRepository _optionRepository;
  final ActivityLogService _activityLogService;

  SaveGossipMenuOptionUseCase({
    required this._optionRepository,
    required this._activityLogService,
  });

  Future<GossipMenuOptionKey> execute({
    required GossipMenuOptionKey? originalKey,
    required GossipMenuOptionEntity candidate,
  }) => EntityWrittenEvent.capture(() async {
    final GossipMenuOptionKey stored;
    if (originalKey == null) {
      stored = await _optionRepository.storeGossipMenuOption(candidate);
    } else {
      await _optionRepository.updateGossipMenuOption(originalKey, candidate);
      stored = GossipMenuOptionKey.fromEntity(candidate);
    }

    _activityLogService.publishBestEffort(
      ActivityLogEntity(
        module: 'gossip_menu_option',
        actionType: originalKey == null
            ? ActivityActionType.create
            : ActivityActionType.update,
        entityName: 'GossipMenuOption ${stored.menuId}/${stored.optionId}',
        createdAt: DateTime.now(),
      ),
    );
    return stored;
  });
}
