import 'package:foxy/feature/game_data/creature/entity/creature_movement_info_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'creature_movement_info_repository.g.dart';

@FoxyRepository()
@FoxyFilter.integer('id')
class CreatureMovementInfoRepository
    with RepositoryMixin, _CreatureMovementInfoRepositoryMixin {
  Future<int> countCreatureMovementInfos({
    CreatureMovementInfoFilter? filter,
  }) async {
    var builder = laconic.table(_table);
    builder = _applyFilter(builder, filter);
    return builder.count();
  }

  Future<List<BriefCreatureMovementInfoEntity>> getBriefCreatureMovementInfos({
    int page = 1,
    CreatureMovementInfoFilter? filter,
  }) async {
    final offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select(['ID', 'SmoothFacingChaseRate']);
    builder = _applyFilter(builder, filter);
    builder = builder.orderBy('ID');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results
        .map((row) => BriefCreatureMovementInfoEntity.fromJson(row.toMap()))
        .toList();
  }

  QueryBuilder _applyFilter(
    QueryBuilder builder,
    CreatureMovementInfoFilter? filter,
  ) {
    if (filter == null) return builder;
    if (filter.id != 0) {
      builder = builder.where('ID', filter.id);
    }
    return builder;
  }
}
