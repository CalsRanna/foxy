import 'package:foxy/entity/game_event_game_object_quest_entity.dart';
import 'package:foxy/infrastructure/database/mysql_error_util.dart';
import 'package:foxy/repository/repository_mixin.dart';
import 'package:foxy_annotation/repository_annotations.dart';
import 'package:laconic/laconic.dart';

part 'game_event_game_object_quest_repository.g.dart';

@FoxyRepository(linkKey: ['eventEntry'])
class GameEventGameObjectQuestRepository
    with RepositoryMixin, _GameEventGameObjectQuestRepositoryMixin {
  @override
  Future<GameEventGameObjectQuestKey> copyGameEventGameObjectQuest(
    GameEventGameObjectQuestKey key,
  ) async {
    throw const CopyNotSupportedException(
      'gameobject quest pair is unique; add a new entry instead',
    );
  }

  @override
  Future<int> countGameEventGameObjectQuests(int eventEntry) {
    return laconic.table(_table).where('eventEntry', eventEntry).count();
  }

  @override
  Future<GameEventGameObjectQuestEntity> createGameEventGameObjectQuest(
    int eventEntry,
  ) async {
    return GameEventGameObjectQuestEntity(eventEntry: eventEntry);
  }

  @override
  Future<List<BriefGameEventGameObjectQuestEntity>>
  getBriefGameEventGameObjectQuests(int eventEntry, {int page = 1}) async {
    final rows = await laconic
        .table('$_table as gegq')
        .select([
          'gegq.eventEntry',
          'gegq.id',
          'gegq.quest',
          'COALESCE(NULLIF(gtl.name, ""), gt.name, "") as gameObjectName',
          'COALESCE(NULLIF(qtl.Title, ""), qt.LogTitle, "") as questTitle',
        ])
        .leftJoin(
          'gameobject_template as gt',
          (join) => join.on('gegq.id', 'gt.entry'),
        )
        .leftJoin(
          'gameobject_template_locale as gtl',
          (join) =>
              join.on('gt.entry', 'gtl.entry').where('gtl.locale', 'zhCN'),
        )
        .leftJoin(
          'quest_template as qt',
          (join) => join.on('gegq.quest', 'qt.ID'),
        )
        .leftJoin(
          'quest_template_locale as qtl',
          (join) => join.on('qt.ID', 'qtl.ID').where('qtl.locale', 'zhCN'),
        )
        .where('gegq.eventEntry', eventEntry)
        .orderBy('gegq.id')
        .orderBy('gegq.quest')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize)
        .get();
    return rows
        .map((row) => BriefGameEventGameObjectQuestEntity.fromJson(row.toMap()))
        .toList();
  }
}
