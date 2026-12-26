import 'package:foxy/feature/game_data/creature/entity/creature_on_kill_reputation_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'creature_on_kill_reputation_repository.g.dart';

@FoxyRepository(linkKey: ['creatureID'])
class CreatureOnKillReputationRepository
    with RepositoryMixin, _CreatureOnKillReputationRepositoryMixin {
  Future<CreatureOnKillReputationEntity> createCreatureOnKillReputation(
    int creatureID,
  ) async {
    return CreatureOnKillReputationEntity(creatureID: creatureID);
  }
}
