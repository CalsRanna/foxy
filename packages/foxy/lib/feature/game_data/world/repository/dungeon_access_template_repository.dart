import 'package:foxy/feature/game_data/world/entity/dungeon_access_template_entity.dart';
import 'package:foxy/feature/game_data/world/repository/world_map_query.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:laconic/laconic.dart';

part 'dungeon_access_template_repository.g.dart';

@FoxyRepository(listQuery: true)
@FoxyFilter.integer('id', column: 't.id')
@FoxyFilter.text('map', column: 'm.MapName_lang_zhCN')
@FoxyFilter.text('comment', column: 't.comment')
class DungeonAccessTemplateRepository
    with RepositoryMixin, _DungeonAccessTemplateRepositoryMixin {
  @override
  Future<int> copyDungeonAccessTemplate(int key) async {
    throw const CopyNotSupportedException(
      'Dungeon access requires a distinct map and difficulty',
    );
  }

  @override
  Future<int> countDungeonAccessTemplates({
    DungeonAccessTemplateFilter? filter,
  }) => _filteredQuery(filter).count();

  @override
  Future<List<BriefDungeonAccessTemplateEntity>>
  getBriefDungeonAccessTemplates({
    int page = 1,
    DungeonAccessTemplateFilter? filter,
  }) async {
    final rows = await _filteredQuery(filter)
        .select([
          't.id',
          't.map_id',
          't.difficulty',
          't.min_level',
          't.max_level',
          't.min_avg_item_level',
          't.comment',
        ])
        .withMapName()
        .orderBy('t.id')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize)
        .get();
    return rows
        .map((row) => BriefDungeonAccessTemplateEntity.fromJson(row.toMap()))
        .toList();
  }

  @override
  Future<int> nextMaxPlusOne(
    String table,
    String column, {
    Map<String, Object?> where = const {},
    int firstValue = 1,
  }) async {
    final id = await super.nextMaxPlusOne(
      table,
      column,
      where: where,
      firstValue: firstValue,
    );
    if (id > 255) {
      throw const IdExhaustedException(
        'no free tinyint unsigned ID left in dungeon_access_template',
      );
    }
    return id;
  }

  @override
  Future<void> _beforeStore(
    DungeonAccessTemplateEntity dungeonAccessTemplate,
  ) => _validate(dungeonAccessTemplate);

  @override
  Future<void> _beforeUpdate(
    int originalKey,
    DungeonAccessTemplateEntity dungeonAccessTemplate,
  ) => _validate(dungeonAccessTemplate, excludingKey: originalKey);

  QueryBuilder _filteredQuery(DungeonAccessTemplateFilter? filter) {
    final query = laconic
        .table('$_table as t')
        .withMapFilter('t.map_id', filter?.map ?? '');
    return _applyFilter(query, filter?.copyWith(map: ''));
  }

  Future<void> _validate(
    DungeonAccessTemplateEntity template, {
    int? excludingKey,
  }) async {
    final map = template.mapId;
    final min = template.minLevel ?? 0;
    final max = template.maxLevel ?? 0;
    final gear = template.minAvgItemLevel ?? 0;
    if (template.id > 255 ||
        map == null ||
        map <= 0 ||
        !ConditionValueConfig.conditionDifficultyOptions.containsKey(
          template.difficulty,
        ) ||
        min < 0 ||
        min > 255 ||
        max < 0 ||
        max > 255 ||
        max != 0 && min > max ||
        gear < 0 ||
        gear > 65535) {
      throw const ValidationException('Invalid dungeon access limits');
    }
    if (await laconic.table('instance_template').where('map', map).count() ==
        0) {
      throw const ValidationException('Instance template not found');
    }
    // ObjectMgr keeps only one template per (map, difficulty).
    var query = laconic
        .table(_table)
        .where('map_id', map)
        .where('difficulty', template.difficulty);
    if (excludingKey != null) {
      query = query.where('id', excludingKey, comparator: '!=');
    }
    final matches = await query.select(['id']).limit(1).get();
    if (matches.isEmpty) return;
    final existingId = matches.first.toMap()['id'] as int;
    if (existingId == template.id) {
      // A new ID would still duplicate the same map and difficulty.
      throw const DuplicateKeyException(
        'duplicate key in dungeon_access_template',
      );
    }
    throw DungeonAccessConflictException(existingId);
  }
}
