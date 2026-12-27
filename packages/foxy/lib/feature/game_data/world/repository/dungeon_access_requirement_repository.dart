import 'package:foxy/feature/game_data/world/entity/dungeon_access_requirement_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:laconic/laconic.dart';

part 'dungeon_access_requirement_repository.g.dart';

@FoxyRepository(linkKey: ['dungeonAccessId'], retryOnDuplicate: false)
class DungeonAccessRequirementRepository
    with RepositoryMixin, _DungeonAccessRequirementRepositoryMixin {
  @override
  Future<DungeonAccessRequirementKey> copyDungeonAccessRequirement(
    DungeonAccessRequirementKey key,
  ) async {
    throw const CopyNotSupportedException(
      'Requirement type and target must be selected',
    );
  }

  @override
  Future<DungeonAccessRequirementEntity> createDungeonAccessRequirement(
    int dungeonAccessId,
  ) async => DungeonAccessRequirementEntity(dungeonAccessId: dungeonAccessId);

  @override
  Future<void> _beforeStore(
    DungeonAccessRequirementEntity dungeonAccessRequirement,
  ) => _validate(dungeonAccessRequirement);

  @override
  Future<void> _beforeUpdate(
    DungeonAccessRequirementKey originalKey,
    DungeonAccessRequirementEntity dungeonAccessRequirement,
  ) => _validate(dungeonAccessRequirement, originalKey.dungeonAccessId);

  Future<void> _validate(
    DungeonAccessRequirementEntity dungeonAccessRequirement, [
    int? originalAccessId,
  ]) async {
    final priority = dungeonAccessRequirement.priority;
    if (dungeonAccessRequirement.dungeonAccessId <= 0 ||
        dungeonAccessRequirement.dungeonAccessId > 255 ||
        !DungeonAccessConstants.requirementTypes.containsKey(
          dungeonAccessRequirement.requirementType,
        ) ||
        dungeonAccessRequirement.requirementId <= 0 ||
        dungeonAccessRequirement.requirementId > 4294967295 ||
        !DungeonAccessConstants.factions.containsKey(
          dungeonAccessRequirement.faction,
        ) ||
        priority != null && (priority < 0 || priority > 255) ||
        !CreatureEnums.booleanOptions.containsKey(
          dungeonAccessRequirement.leaderOnly,
        )) {
      throw const ValidationException('Invalid dungeon access requirement');
    }
    if (dungeonAccessRequirement.dungeonAccessId == originalAccessId) return;
    if (await laconic
            .table('dungeon_access_template')
            .where('id', dungeonAccessRequirement.dungeonAccessId)
            .count() ==
        0) {
      throw const ValidationException('Dungeon access template not found');
    }
  }
}
