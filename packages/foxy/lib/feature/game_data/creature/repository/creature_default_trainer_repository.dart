import 'package:foxy/feature/game_data/creature/entity/creature_default_trainer_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'creature_default_trainer_repository.g.dart';

@FoxyRepository(linkKey: ['creatureId'])
class CreatureDefaultTrainerRepository
    with RepositoryMixin, _CreatureDefaultTrainerRepositoryMixin {
  static const primaryKeyColumns = {'CreatureId'};

  Future<CreatureDefaultTrainerEntity> createCreatureDefaultTrainer(
    int creatureId,
  ) async {
    return CreatureDefaultTrainerEntity(creatureId: creatureId);
  }
}
