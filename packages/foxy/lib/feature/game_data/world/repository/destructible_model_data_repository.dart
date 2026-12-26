import 'package:foxy/feature/game_data/world/entity/destructible_model_data_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'destructible_model_data_repository.g.dart';

@FoxyRepository()
@FoxyFilter.integer('id')
class DestructibleModelDataRepository
    with RepositoryMixin, _DestructibleModelDataRepositoryMixin {
  Future<int> countDestructibleModelDatas({
    DestructibleModelDataFilter? filter,
  }) => _applyFilter(laconic.table(_table), filter).count();

  Future<List<BriefDestructibleModelDataEntity>>
  getBriefDestructibleModelDatas({
    int page = 1,
    DestructibleModelDataFilter? filter,
  }) async {
    final rows = await _applyFilter(
      laconic.table(_table).select([
        'ID',
        'State1WMO',
        'State2WMO',
        'State3WMO',
      ]),
      filter,
    ).orderBy('ID').limit(kPageSize).offset((page - 1) * kPageSize).get();
    return rows
        .map((row) => BriefDestructibleModelDataEntity.fromJson(row.toMap()))
        .toList();
  }

  QueryBuilder _applyFilter(
    QueryBuilder builder,
    DestructibleModelDataFilter? filter,
  ) {
    if (filter != null && filter.id != 0) {
      builder = builder.where('ID', filter.id);
    }
    return builder;
  }
}
