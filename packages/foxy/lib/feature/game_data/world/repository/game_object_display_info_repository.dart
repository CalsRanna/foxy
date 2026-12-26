import 'package:foxy/feature/game_data/world/entity/game_object_display_info_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'game_object_display_info_repository.g.dart';

@FoxyRepository()
@FoxyFilter.integer('id')
@FoxyFilter.text('modelName')
class GameObjectDisplayInfoRepository
    with RepositoryMixin, _GameObjectDisplayInfoRepositoryMixin {
  Future<int> countGameObjectDisplayInfos({
    GameObjectDisplayInfoFilter? filter,
  }) => _applyFilter(laconic.table(_table), filter).count();

  Future<List<BriefGameObjectDisplayInfoEntity>>
  getBriefGameObjectDisplayInfos({
    int page = 1,
    GameObjectDisplayInfoFilter? filter,
  }) async {
    var builder = _applyFilter(
      laconic.table(_table).select(['ID', 'ModelName']),
      filter,
    );
    final rows = await builder
        .orderBy('ID')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize)
        .get();
    return rows
        .map((row) => BriefGameObjectDisplayInfoEntity.fromJson(row.toMap()))
        .toList();
  }

  QueryBuilder _applyFilter(
    QueryBuilder builder,
    GameObjectDisplayInfoFilter? filter,
  ) {
    if (filter == null) return builder;
    if (filter.id != 0) {
      builder = builder.where('ID', filter.id);
    }
    if (filter.modelName.isNotEmpty) {
      builder = builder.where(
        'ModelName',
        '%${ParseUtil.escapeLike(filter.modelName)}%',
        comparator: 'like',
      );
    }
    return builder;
  }
}
