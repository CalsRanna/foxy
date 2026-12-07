import 'package:foxy/feature/game_data/dialogue/entity/gossip_menu_entity.dart';
import 'package:foxy/feature/game_data/dialogue/entity/npc_text_entity.dart';
import 'package:foxy/feature/game_data/dialogue/repository/gossip_menu_repository.dart';
import 'package:foxy/feature/game_data/dialogue/repository/npc_text_repository.dart';
import 'package:foxy_core/foxy_core.dart';

final class CreateGossipMenuInput {
  final GossipMenuEntity candidate;

  final int? reservedTextId;
  const CreateGossipMenuInput({
    required this.candidate,
    required this.reservedTextId,
  });
}

final class CreateGossipMenuUseCase {
  final DatabaseTransaction _transaction;

  final GossipMenuRepository _gossipMenuRepository;
  final NpcTextRepository _npcTextRepository;
  final ActivityLogService _activityLogService;
  CreateGossipMenuUseCase({
    required this._transaction,
    required this._gossipMenuRepository,
    required this._npcTextRepository,
    required this._activityLogService,
  });

  Future<void> execute(CreateGossipMenuInput input) =>
      EntityWrittenEvent.capture(() async {
        final candidate = input.candidate;
        await _transaction.execute(() async {
          if (candidate.textId == input.reservedTextId) {
            await _npcTextRepository.storeNpcText(
              NpcTextEntity(id: candidate.textId),
            );
          }
          await _gossipMenuRepository.storeGossipMenu(candidate);
        });
        _activityLogService.publishBestEffort(
          ActivityLogEntity(
            module: 'gossip_menu',
            actionType: ActivityActionType.create,
            entityName: 'GossipMenu ${candidate.menuId}/${candidate.textId}',
            createdAt: DateTime.now(),
          ),
        );
      });
}
