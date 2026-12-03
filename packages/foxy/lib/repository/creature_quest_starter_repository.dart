import 'package:foxy/entity/creature_quest_starter_entity.dart';
import 'package:foxy/infrastructure/database/mysql_error_util.dart';
import 'package:foxy/model/entity_quest_relation.dart';
import 'package:foxy/repository/repository_mixin.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:laconic/laconic.dart';

part 'creature_quest_starter_repository.g.dart';

@FoxyRepository(linkKey: ['quest'])
class CreatureQuestStarterRepository
    with RepositoryMixin, _CreatureQuestStarterRepositoryMixin {
  static const primaryKeyColumns = {'id', 'quest'};

  @override
  Future<int> countCreatureQuestStarters(int quest) {
    return laconic.table(_table).where('quest', quest).count();
  }

  @override
  Future<CreatureQuestStarterEntity> createCreatureQuestStarter(
    int quest,
  ) async {
    return CreatureQuestStarterEntity(quest: quest);
  }

  @override
  Future<List<BriefCreatureQuestStarterEntity>> getBriefCreatureQuestStarters(
    int quest, {
    int page = 1,
  }) async {
    final fields = <String>[
      'cqs.id',
      'cqs.quest',
      'ct.name',
      if (localeEnabled) 'ctl.Name as localeName',
    ];
    var builder = laconic.table('$_table as cqs');
    builder = builder.select(fields);
    builder = builder.leftJoin(
      'creature_template as ct',
      (join) => join.on('cqs.id', 'ct.entry'),
    );
    if (localeEnabled) {
      builder = builder.leftJoin(
        'creature_template_locale as ctl',
        (join) => join.on('cqs.id', 'ctl.entry').where('ctl.locale', 'zhCN'),
      );
    }
    builder = builder.where('cqs.quest', quest);
    builder = builder.orderBy('cqs.id');
    builder = builder.limit(kPageSize).offset((page - 1) * kPageSize);
    final results = await builder.get();
    return results
        .map((e) => BriefCreatureQuestStarterEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<List<EntityQuestRelation>> getQuestRelationsForCreature(
    int creatureId,
  ) async {
    if (creatureId <= 0) return const [];
    final titleSelect = localeEnabled
        ? "COALESCE(NULLIF(qtl.Title, ''), qt.LogTitle, '') AS questTitle"
        : "COALESCE(qt.LogTitle, '') AS questTitle";
    final localeJoin = localeEnabled
        ? "LEFT JOIN quest_template_locale AS qtl "
              "ON qtl.ID = r.quest AND qtl.locale = 'zhCN' "
        : '';
    final sql =
        'SELECT r.quest AS questId, '
        'MAX(r.isStarter) AS isStarter, '
        'MAX(r.isEnder) AS isEnder, '
        '$titleSelect '
        'FROM ('
        'SELECT quest, 1 AS isStarter, 0 AS isEnder FROM creature_queststarter WHERE id = ? '
        'UNION ALL '
        'SELECT quest, 0 AS isStarter, 1 AS isEnder FROM creature_questender WHERE id = ?'
        ') AS r '
        'LEFT JOIN quest_template AS qt ON qt.ID = r.quest '
        '$localeJoin'
        'GROUP BY r.quest, questTitle '
        'ORDER BY r.quest';
    final rows = await laconic.select(sql, [creatureId, creatureId]);
    return rows.map((row) {
      final map = row.toMap();
      return EntityQuestRelation(
        questId: (map['questId'] as num?)?.toInt() ?? 0,
        questTitle: map['questTitle']?.toString() ?? '',
        isStarter: map['isStarter'] == true || map['isStarter'] == 1,
        isEnder: map['isEnder'] == true || map['isEnder'] == 1,
      );
    }).toList();
  }
}
