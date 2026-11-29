import 'package:foxy/entity/quest_details_entity.dart';
import 'package:foxy/infrastructure/database/mysql_error_util.dart';
import 'package:foxy/repository/repository_mixin.dart';
import 'package:foxy_annotation/repository_annotations.dart';
import 'package:laconic/laconic.dart';

part 'quest_details_repository.g.dart';

@FoxyRepository()
class QuestDetailsRepository
    with RepositoryMixin, _QuestDetailsRepositoryMixin {
  Future<QuestDetailsEntity> createQuestDetails([int? id]) async {
    return QuestDetailsEntity(id: id ?? await nextMaxPlusOne(_table, 'ID'));
  }
}
