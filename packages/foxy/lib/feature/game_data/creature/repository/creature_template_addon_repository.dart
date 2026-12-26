import 'package:foxy/feature/game_data/creature/entity/creature_template_addon_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'creature_template_addon_repository.g.dart';

@FoxyRepository(linkKey: ['entry'])
class CreatureTemplateAddonRepository
    with RepositoryMixin, _CreatureTemplateAddonRepositoryMixin {
  Future<CreatureTemplateAddonEntity> createCreatureTemplateAddon(
    int entry,
  ) async {
    return CreatureTemplateAddonEntity(entry: entry);
  }
}
