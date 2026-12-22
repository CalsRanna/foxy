import 'package:foxy/feature/game_data/creature/entity/creature_formation_entity.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_formation_repository.dart';
import 'package:foxy_core/foxy_core.dart';

final class EditCreatureFormationUseCase {
  final CreatureFormationRepository _repository;
  final DatabaseTransaction _transaction;

  EditCreatureFormationUseCase(this._repository, this._transaction);

  Future<void> disband(int leaderGuid) => _transaction.execute(() async {
    final guids = await _repository.lockedMemberGuids(leaderGuid);
    for (final guid in guids) {
      await _repository.destroyCreatureFormation(guid);
    }
  });

  Future<void> remove(CreatureFormationEntity member) =>
      _repository.removeMember(member);

  Future<void> save(CreatureFormationEntity member, {int? originalGuid}) =>
      _transaction.execute(() async {
        if (originalGuid == null) {
          await _repository.storeCreatureFormation(member);
        } else {
          await _repository.updateCreatureFormation(originalGuid, member);
        }
      });
}
