import 'package:foxy/feature/game_data/creature/entity/creature_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'creature_repository.g.dart';

@FoxyRepository()
@FoxyFilter.integer('guid')
@FoxyFilter.integer('id')
@FoxyFilter.integer('mapId', defaultValue: -1)
@FoxyFilter.integer('zoneId', defaultValue: -1)
@FoxyFilter.integer('areaId', defaultValue: -1)
class CreatureRepository with RepositoryMixin, _CreatureRepositoryMixin {
  @override
  Future<CreatureEntity> createCreature() async {
    final guid = await nextMaxPlusOne(_table, 'guid');
    if (guid > 0xffffffff) {
      throw const IdExhaustedException('creature guid exceeds unsigned int');
    }
    return CreatureEntity(guid: guid, scriptName: '');
  }

  @override
  Future<void> _beforeDestroy(int key) async {
    if (await laconic.table('creature_addon').where('guid', key).count() > 0) {
      throw const ValidationException(
        'remove creature_addon before deleting the spawn',
      );
    }
  }

  @override
  Future<void> _beforeStore(CreatureEntity creature) async {
    if (creature.id <= 0 ||
        await laconic
                .table('creature_template')
                .where('entry', creature.id)
                .count() ==
            0) {
      throw const ValidationException('invalid creature template');
    }
    if (creature.spawnMask <= 0 || creature.phaseMask <= 0) {
      throw const ValidationException('spawn and phase masks must be positive');
    }
  }

  @override
  Future<void> _beforeUpdate(int originalKey, CreatureEntity creature) async {
    if (creature.guid != originalKey) {
      throw const InvalidPrimaryKeyException('creature guid cannot change');
    }
    await _beforeStore(creature);
  }
}
