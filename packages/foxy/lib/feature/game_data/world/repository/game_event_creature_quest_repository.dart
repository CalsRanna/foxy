import 'package:foxy/feature/game_data/world/entity/game_event_creature_quest_entity.dart';
import 'package:foxy/feature/game_data/world/repository/quest_title_query.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'game_event_creature_quest_repository.g.dart';

@FoxyRepository(linkKey: ['eventEntry'])
class GameEventCreatureQuestRepository
    with RepositoryMixin, _GameEventCreatureQuestRepositoryMixin {
  @override
  Future<GameEventCreatureQuestKey> copyGameEventCreatureQuest(
    GameEventCreatureQuestKey key,
  ) async {
    throw const CopyNotSupportedException(
      'creature quest pair is unique; add a new entry instead',
    );
  }

  @override
  Future<int> countGameEventCreatureQuests(int eventEntry) {
    return laconic.table(_table).where('eventEntry', eventEntry).count();
  }

  @override
  Future<GameEventCreatureQuestEntity> createGameEventCreatureQuest(
    int eventEntry,
  ) async {
    return GameEventCreatureQuestEntity(eventEntry: eventEntry);
  }

  @override
  Future<List<BriefGameEventCreatureQuestEntity>>
  getBriefGameEventCreatureQuests(int eventEntry, {int page = 1}) async {
    final rows = await laconic
        .table('$_table as gecq')
        .select([
          'gecq.eventEntry',
          'gecq.id',
          'gecq.quest',
          localeEnabled
              ? "${LocalizedTextSql.preferredOrFallback('ctl.Name', 'ct.name')} as creatureName"
              : 'ct.name as creatureName',
        ])
        .leftJoin(
          'creature_template as ct',
          (join) => join.on('gecq.id', 'ct.entry'),
        )
        .when(
          localeEnabled,
          (query) => query.leftJoin(
            'creature_template_locale as ctl',
            (join) =>
                join.on('ct.entry', 'ctl.entry').where('ctl.locale', 'zhCN'),
          ),
        )
        .withQuestTitle('gecq.quest', localeEnabled: localeEnabled)
        .where('gecq.eventEntry', eventEntry)
        .orderBy('gecq.id')
        .orderBy('gecq.quest')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize)
        .get();
    return rows
        .map((row) => BriefGameEventCreatureQuestEntity.fromJson(row.toMap()))
        .toList();
  }
}
