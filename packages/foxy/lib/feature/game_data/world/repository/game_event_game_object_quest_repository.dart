import 'package:foxy/feature/game_data/world/entity/game_event_game_object_quest_entity.dart';
import 'package:foxy/feature/game_data/world/repository/quest_title_query.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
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
          localeEnabled
              ? "${LocalizedTextSql.preferredOrFallback('gtl.name', 'gt.name')} as gameObjectName"
              : 'gt.name as gameObjectName',
        ])
        .leftJoin(
          'gameobject_template as gt',
          (join) => join.on('gegq.id', 'gt.entry'),
        )
        .when(
          localeEnabled,
          (query) => query.leftJoin(
            'gameobject_template_locale as gtl',
            (join) =>
                join.on('gt.entry', 'gtl.entry').where('gtl.locale', 'zhCN'),
          ),
        )
        .withQuestTitle('gegq.quest', localeEnabled: localeEnabled)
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
