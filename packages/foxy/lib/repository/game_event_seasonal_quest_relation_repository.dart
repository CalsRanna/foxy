import 'package:foxy/entity/game_event_seasonal_quest_relation_entity.dart';
import 'package:foxy/infrastructure/database/mysql_error_util.dart';
import 'package:foxy/repository/repository_mixin.dart';
import 'package:foxy_annotation/repository_annotations.dart';
import 'package:laconic/laconic.dart';

part 'game_event_seasonal_quest_relation_repository.g.dart';

@FoxyRepository(linkKey: ['eventEntry'])
class GameEventSeasonalQuestRelationRepository
    with RepositoryMixin, _GameEventSeasonalQuestRelationRepositoryMixin {
  @override
  Future<GameEventSeasonalQuestRelationKey> copyGameEventSeasonalQuestRelation(
    GameEventSeasonalQuestRelationKey key,
  ) async {
    throw const CopyNotSupportedException(
      'seasonal quest relation is unique; add a new entry instead',
    );
  }

  @override
  Future<int> countGameEventSeasonalQuestRelations(int eventEntry) {
    return laconic.table(_table).where('eventEntry', eventEntry).count();
  }

  @override
  Future<GameEventSeasonalQuestRelationEntity>
  createGameEventSeasonalQuestRelation(int eventEntry) async {
    return GameEventSeasonalQuestRelationEntity(eventEntry: eventEntry);
  }

  @override
  Future<List<BriefGameEventSeasonalQuestRelationEntity>>
  getBriefGameEventSeasonalQuestRelations(
    int eventEntry, {
    int page = 1,
  }) async {
    final rows = await laconic
        .table('$_table as gesq')
        .select([
          'gesq.questId',
          'gesq.eventEntry',
          'COALESCE(NULLIF(qtl.Title, ""), qt.LogTitle, "") as questTitle',
        ])
        .leftJoin(
          'quest_template as qt',
          (join) => join.on('gesq.questId', 'qt.ID'),
        )
        .leftJoin(
          'quest_template_locale as qtl',
          (join) => join.on('qt.ID', 'qtl.ID').where('qtl.locale', 'zhCN'),
        )
        .where('gesq.eventEntry', eventEntry)
        .orderBy('gesq.questId')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize)
        .get();
    return rows
        .map(
          (row) =>
              BriefGameEventSeasonalQuestRelationEntity.fromJson(row.toMap()),
        )
        .toList();
  }
}
