import 'package:foxy/entity/creature_template_movement_entity.dart';
import 'package:foxy/infrastructure/database/mysql_error_util.dart';
import 'package:foxy/repository/repository_mixin.dart';
import 'package:foxy_annotation/repository_annotations.dart';
import 'package:laconic/laconic.dart';

part 'creature_template_movement_repository.g.dart';

@FoxyRepository()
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
