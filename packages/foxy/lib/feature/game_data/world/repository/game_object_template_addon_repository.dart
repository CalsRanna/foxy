import 'package:foxy/feature/game_data/world/entity/game_object_template_addon_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'game_object_template_addon_repository.g.dart';

@FoxyRepository(linkKey: ['entry'])
class GameObjectTemplateAddonRepository
    with RepositoryMixin, _GameObjectTemplateAddonRepositoryMixin {
  Future<GameObjectTemplateAddonEntity> createGameObjectTemplateAddon(
    int entry,
  ) async {
    return GameObjectTemplateAddonEntity(entry: entry);
  }
}
