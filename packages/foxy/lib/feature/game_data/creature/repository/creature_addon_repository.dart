import 'package:foxy/feature/game_data/creature/entity/creature_addon_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'creature_addon_repository.g.dart';

@FoxyRepository(linkKey: ['guid'])
class CreatureAddonRepository
    with RepositoryMixin, _CreatureAddonRepositoryMixin {
  Future<CreatureAddonEntity> createCreatureAddon(int guid) async {
    return CreatureAddonEntity(guid: guid);
  }

  @override
  Future<void> _beforeStore(CreatureAddonEntity creatureAddon) async {
    if (await laconic
            .table('creature')
            .where('guid', creatureAddon.guid)
            .count() ==
        0) {
      throw const ValidationException('creature spawn not found');
    }
  }

  @override
  Future<void> _beforeUpdate(
    int originalKey,
    CreatureAddonEntity creatureAddon,
  ) async {
    if (creatureAddon.guid != originalKey) {
      await _beforeStore(creatureAddon);
    }
  }
}
