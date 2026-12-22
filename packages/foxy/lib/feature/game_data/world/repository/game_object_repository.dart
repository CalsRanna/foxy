import 'package:foxy/feature/game_data/world/entity/game_object_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'game_object_repository.g.dart';

@FoxyRepository()
@FoxyFilter.integer('id')
class GameObjectRepository with RepositoryMixin, _GameObjectRepositoryMixin {
  @override
  Future<GameObjectEntity> createGameObject() async {
    final guid = await nextMaxPlusOne(_table, 'guid');
    if (guid > 0xffffffff) {
      throw const IdExhaustedException('gameobject guid exceeds unsigned int');
    }
    return GameObjectEntity(guid: guid, scriptName: '');
  }

  @override
  Future<void> _beforeStore(GameObjectEntity gameObject) async {
    if (gameObject.id <= 0 ||
        await laconic
                .table('gameobject_template')
                .where('entry', gameObject.id)
                .count() ==
            0) {
      throw const ValidationException('invalid gameobject template');
    }
    if (gameObject.spawnMask <= 0 || gameObject.phaseMask <= 0) {
      throw const ValidationException('spawn and phase masks must be positive');
    }
  }

  @override
  Future<void> _beforeUpdate(int originalKey, GameObjectEntity gameObject) =>
      _beforeStore(gameObject);
}
