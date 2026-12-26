import 'package:foxy/feature/game_data/creature/entity/creature_immunity_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'creature_immunity_repository.g.dart';

@FoxyRepository()
@FoxyFilter.integer('id')
@FoxyFilter.text('comment')
class CreatureImmunityRepository
    with RepositoryMixin, _CreatureImmunityRepositoryMixin {
  Future<int> countCreatureImmunities({CreatureImmunityFilter? filter}) async {
    var builder = laconic.table(_table);
    builder = _applyFilter(builder, filter);
    return builder.count();
  }

  Future<List<BriefCreatureImmunityEntity>> getBriefCreatureImmunities({
    int page = 1,
    CreatureImmunityFilter? filter,
  }) async {
    final offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table);
    builder = builder.select([
      'ID',
      'SchoolMask',
      'MechanicsMask',
      'ImmuneAoE',
      'ImmuneChain',
      'Comment',
    ]);
    builder = _applyFilter(builder, filter);
    builder = builder.orderBy('ID');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results
        .map((row) => BriefCreatureImmunityEntity.fromJson(row.toMap()))
        .toList();
  }

  QueryBuilder _applyFilter(
    QueryBuilder builder,
    CreatureImmunityFilter? filter,
  ) {
    if (filter == null) return builder;
    if (filter.id != 0) {
      builder = builder.where('ID', filter.id);
    }
    if (filter.comment.isNotEmpty) {
      builder = builder.where(
        'Comment',
        '%${ParseUtil.escapeLike(filter.comment)}%',
        comparator: 'like',
      );
    }
    return builder;
  }
}
