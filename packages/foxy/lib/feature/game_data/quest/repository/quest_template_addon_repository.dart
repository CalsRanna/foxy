import 'package:foxy/feature/game_data/quest/entity/quest_template_addon_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'quest_template_addon_repository.g.dart';

@FoxyRepository(linkKey: ['id'])
class QuestTemplateAddonRepository
    with RepositoryMixin, _QuestTemplateAddonRepositoryMixin {
  Future<QuestTemplateAddonEntity> createQuestTemplateAddon(int id) async {
    return QuestTemplateAddonEntity(id: id);
  }
}
