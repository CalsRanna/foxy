import 'package:foxy/feature/game_data/creature/entity/creature_movement_override_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'creature_movement_override_repository.g.dart';

@FoxyRepository(linkKey: ['spawnId'])
class CreatureMovementOverrideRepository
    with RepositoryMixin, _CreatureMovementOverrideRepositoryMixin {
  Future<CreatureMovementOverrideEntity> createCreatureMovementOverride(
    int spawnId,
  ) async {
    return CreatureMovementOverrideEntity(spawnId: spawnId);
  }

  @override
  Future<void> _beforeStore(
    CreatureMovementOverrideEntity creatureMovementOverride,
  ) async {
    if (await laconic
            .table('creature')
            .where('guid', creatureMovementOverride.spawnId)
            .count() ==
        0) {
      throw const ValidationException('creature spawn not found');
    }
  }

  @override
  Future<void> _beforeUpdate(
    int originalKey,
    CreatureMovementOverrideEntity creatureMovementOverride,
  ) async {
    if (creatureMovementOverride.spawnId != originalKey) {
      await _beforeStore(creatureMovementOverride);
    }
  }
}
