import 'package:foxy/feature/game_data/reference/entity/liquid_type_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'liquid_type_repository.g.dart';

@FoxyRepository.picker()
@FoxyFilter.integer('id')
@FoxyFilter.text('name')
class LiquidTypeRepository with RepositoryMixin, _LiquidTypeRepositoryMixin {
  Future<int> countLiquidTypes({LiquidTypeFilter? filter}) =>
      _applyFilter(laconic.table(_table), filter).count();

  Future<List<BriefLiquidTypeEntity>> getBriefLiquidTypes({
    int page = 1,
    LiquidTypeFilter? filter,
  }) async {
    final rows = await _applyFilter(
      laconic.table(_table).select([
        'ID',
        'Name',
        'Flags',
        'SoundBank',
        'SpellID',
      ]),
      filter,
    ).orderBy('ID').limit(kPageSize).offset((page - 1) * kPageSize).get();
    return rows
        .map((row) => BriefLiquidTypeEntity.fromJson(row.toMap()))
        .toList();
  }

  QueryBuilder _applyFilter(QueryBuilder builder, LiquidTypeFilter? filter) {
    if (filter == null) return builder;
    if (filter.id != 0) {
      builder = builder.where('ID', filter.id);
    }
    if (filter.name.isNotEmpty) {
      builder = builder.where(
        'Name',
        '%${ParseUtil.escapeLike(filter.name)}%',
        comparator: 'like',
      );
    }
    return builder;
  }
}
