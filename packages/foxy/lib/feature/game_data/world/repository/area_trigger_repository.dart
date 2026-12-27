import 'package:foxy/feature/game_data/world/entity/area_trigger_entity.dart';
import 'package:foxy/feature/game_data/world/repository/world_map_query.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'area_trigger_repository.g.dart';

@FoxyRepository(listQuery: true)
@FoxyFilter.integer('entry', column: 't.entry')
@FoxyFilter.text('map', column: 'm.MapName_lang_zhCN')
class AreaTriggerRepository with RepositoryMixin, _AreaTriggerRepositoryMixin {
  @override
  Future<int> countAreaTriggers({AreaTriggerFilter? filter}) =>
      _filteredQuery(filter).count();

  @override
  Future<List<BriefAreaTriggerEntity>> getBriefAreaTriggers({
    int page = 1,
    AreaTriggerFilter? filter,
  }) async {
    final rows = await _filteredQuery(filter)
        .select(['t.entry', 't.map', 't.x', 't.y', 't.z', 't.radius'])
        .withMapName()
        .orderBy('t.entry')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize)
        .get();
    return rows
        .map((row) => BriefAreaTriggerEntity.fromJson(row.toMap()))
        .toList();
  }

  QueryBuilder _filteredQuery(AreaTriggerFilter? filter) {
    final query = laconic
        .table('$_table as t')
        .withMapFilter('t.map', filter?.map ?? '');
    return _applyFilter(query, filter?.copyWith(map: ''));
  }
}
