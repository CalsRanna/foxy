import 'package:foxy/entity/game_object_quest_starter_entity.dart';
import 'package:foxy/infrastructure/database/mysql_error_util.dart';
import 'package:foxy/model/entity_quest_relation.dart';
import 'package:foxy/repository/repository_mixin.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:laconic/laconic.dart';

part 'game_object_quest_starter_repository.g.dart';

@FoxyRepository(linkKey: ['quest'])
class GameObjectQuestStarterRepository
    with RepositoryMixin, _GameObjectQuestStarterRepositoryMixin {
  static const primaryKeyColumns = {'id', 'quest'};

  @override
  Future<int> countGameObjectQuestStarters(int quest) {
    return laconic.table(_table).where('quest', quest).count();
  }

  @override
  Future<GameObjectQuestStarterEntity> createGameObjectQuestStarter(
    int quest,
  ) async {
    return GameObjectQuestStarterEntity(quest: quest);
  }

  @override
  Future<List<BriefGameObjectQuestStarterEntity>>
  getBriefGameObjectQuestStarters(int quest, {int page = 1}) async {
    final fields = <String>[
      'gos.id',
      'gos.quest',
      'got.name',
      if (localeEnabled) 'gotl.name as localeName',
    ];
    var builder = laconic.table('$_table as gos');
    builder = builder.select(fields);
    builder = builder.leftJoin(
      'gameobject_template as got',
      (join) => join.on('gos.id', 'got.entry'),
    );
    if (localeEnabled) {
      builder = builder.leftJoin(
        'gameobject_template_locale as gotl',
        (join) =>
            join.on('got.entry', 'gotl.entry').where('gotl.locale', 'zhCN'),
      );
    }
    builder = builder.where('gos.quest', quest);
    builder = builder.orderBy('gos.id');
    builder = builder.limit(kPageSize).offset((page - 1) * kPageSize);
    final results = await builder.get();
    return results
        .map((e) => BriefGameObjectQuestStarterEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<List<EntityQuestRelation>> getQuestRelationsForGameObject(
    int gameObjectId,
  ) async {
    if (gameObjectId <= 0) return const [];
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
        'SELECT quest, 1 AS isStarter, 0 AS isEnder FROM gameobject_queststarter WHERE id = ? '
        'UNION ALL '
        'SELECT quest, 0 AS isStarter, 1 AS isEnder FROM gameobject_questender WHERE id = ?'
        ') AS r '
        'LEFT JOIN quest_template AS qt ON qt.ID = r.quest '
        '$localeJoin'
        'GROUP BY r.quest, questTitle '
        'ORDER BY r.quest';
    final rows = await laconic.select(sql, [gameObjectId, gameObjectId]);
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
