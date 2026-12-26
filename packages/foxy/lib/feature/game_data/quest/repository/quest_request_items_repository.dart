import 'package:foxy/feature/game_data/quest/entity/quest_request_items_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'quest_request_items_repository.g.dart';

@FoxyRepository(linkKey: ['id'])
class QuestRequestItemsRepository
    with RepositoryMixin, _QuestRequestItemsRepositoryMixin {
  Future<QuestRequestItemsEntity> createQuestRequestItems(int id) async {
    return QuestRequestItemsEntity(id: id);
  }
}
