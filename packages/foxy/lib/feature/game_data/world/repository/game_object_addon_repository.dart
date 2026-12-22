import 'package:foxy/feature/game_data/world/entity/game_object_addon_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'game_object_addon_repository.g.dart';

@FoxyRepository(linkKey: ['guid'])
class GameObjectAddonRepository
    with RepositoryMixin, _GameObjectAddonRepositoryMixin {
  Future<GameObjectAddonEntity> createGameObjectAddon(int guid) async {
    return GameObjectAddonEntity(guid: guid);
  }

  @override
  Future<void> _beforeStore(GameObjectAddonEntity gameObjectAddon) async {
    if (await laconic
            .table('gameobject')
            .where('guid', gameObjectAddon.guid)
            .count() ==
        0) {
      throw const ValidationException('gameobject spawn not found');
    }
  }

  @override
  Future<void> _beforeUpdate(
    int originalKey,
    GameObjectAddonEntity gameObjectAddon,
  ) async {
    if (gameObjectAddon.guid != originalKey) {
      await _beforeStore(gameObjectAddon);
    }
  }
}
