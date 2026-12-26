import 'package:foxy/feature/game_data/quest/entity/creature_quest_ender_entity.dart';
import 'package:foxy/feature/game_data/quest/entity/creature_quest_starter_entity.dart';
import 'package:foxy/feature/game_data/quest/entity/game_object_quest_ender_entity.dart';
import 'package:foxy/feature/game_data/quest/entity/game_object_quest_starter_entity.dart';
import 'package:foxy/feature/game_data/quest/repository/creature_quest_ender_repository.dart';
import 'package:foxy/feature/game_data/quest/repository/creature_quest_starter_repository.dart';
import 'package:foxy/feature/game_data/quest/repository/game_object_quest_ender_repository.dart';
import 'package:foxy/feature/game_data/quest/repository/game_object_quest_starter_repository.dart';
import 'package:foxy_core/foxy_core.dart';

/// One quest relationship may occupy a starter row and an ender row.
final class WriteEntityQuestRelationUseCase {
  final DatabaseTransaction _transaction;
  final ActivityLogService _activityLogService;
  final CreatureQuestStarterRepository _creatureStarter;
  final CreatureQuestEnderRepository _creatureEnder;
  final GameObjectQuestStarterRepository _goStarter;
  final GameObjectQuestEnderRepository _goEnder;

  WriteEntityQuestRelationUseCase({
    required this._transaction,
    required this._activityLogService,
    required this._creatureStarter,
    required this._creatureEnder,
    required this._goStarter,
    required this._goEnder,
  });

  Future<void> execute({
    required int entityId,
    required bool isGameObject,
    required int questId,
    required bool starter,
    required bool ender,
    required bool remove,
  }) => EntityWrittenEvent.capture(() async {
    if (entityId <= 0 || questId <= 0 || (!starter && !ender)) {
      throw const ValidationException('invalid entity quest relation');
    }
    await _transaction.execute(() async {
      if (!isGameObject && starter) {
        if (remove) {
          await _creatureStarter.destroyCreatureQuestStarter(
            CreatureQuestStarterKey(id: entityId, quest: questId),
          );
        } else {
          await _creatureStarter.storeCreatureQuestStarter(
            CreatureQuestStarterEntity(id: entityId, quest: questId),
          );
        }
      }
      if (!isGameObject && ender) {
        if (remove) {
          await _creatureEnder.destroyCreatureQuestEnder(
            CreatureQuestEnderKey(id: entityId, quest: questId),
          );
        } else {
          await _creatureEnder.storeCreatureQuestEnder(
            CreatureQuestEnderEntity(id: entityId, quest: questId),
          );
        }
      }
      if (isGameObject && starter) {
        if (remove) {
          await _goStarter.destroyGameObjectQuestStarter(
            GameObjectQuestStarterKey(id: entityId, quest: questId),
          );
        } else {
          await _goStarter.storeGameObjectQuestStarter(
            GameObjectQuestStarterEntity(id: entityId, quest: questId),
          );
        }
      }
      if (isGameObject && ender) {
        if (remove) {
          await _goEnder.destroyGameObjectQuestEnder(
            GameObjectQuestEnderKey(id: entityId, quest: questId),
          );
        } else {
          await _goEnder.storeGameObjectQuestEnder(
            GameObjectQuestEnderEntity(id: entityId, quest: questId),
          );
        }
      }
    });
    final owner = isGameObject ? 'gameobject' : 'creature';
    final role = starter ? 'queststarter' : 'questender';
    _activityLogService.publishBestEffort(
      ActivityLogEntity(
        module: '${owner}_$role',
        actionType: remove
            ? ActivityActionType.delete
            : ActivityActionType.create,
        entityName: '$owner $entityId / quest $questId',
        createdAt: DateTime.now(),
      ),
    );
  });
}
