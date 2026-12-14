import 'package:foxy/feature/game_data/quest/entity/quest_details_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'quest_details_repository.g.dart';

@FoxyRepository(linkKey: ['id'])
class QuestDetailsRepository
    with RepositoryMixin, _QuestDetailsRepositoryMixin {
  Future<QuestDetailsEntity> createQuestDetails([int? id]) async {
    return QuestDetailsEntity(id: id ?? await nextMaxPlusOne(_table, 'ID'));
  }
}
