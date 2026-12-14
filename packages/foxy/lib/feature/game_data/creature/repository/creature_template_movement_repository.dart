import 'package:foxy/feature/game_data/creature/entity/creature_template_movement_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'creature_template_movement_repository.g.dart';

@FoxyRepository(linkKey: ['creatureId'])
class CreatureTemplateMovementRepository
    with RepositoryMixin, _CreatureTemplateMovementRepositoryMixin {
  Future<CreatureTemplateMovementEntity> createCreatureTemplateMovement([
    int? creatureId,
  ]) async {
    return CreatureTemplateMovementEntity(
      creatureId: creatureId ?? await nextMaxPlusOne(_table, 'CreatureId'),
    );
  }
}
