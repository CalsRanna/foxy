import 'package:foxy/feature/game_data/reference/entity/taxi_path_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'taxi_path_repository.g.dart';

@FoxyRepository.picker()
@FoxyFilter.integer('id')
class TaxiPathRepository with RepositoryMixin, _TaxiPathRepositoryMixin {
  Future<int> countTaxiPaths({TaxiPathFilter? filter}) =>
      _applyFilter(laconic.table(_table), filter).count();

  Future<List<BriefTaxiPathEntity>> getBriefTaxiPaths({
    int page = 1,
    TaxiPathFilter? filter,
  }) async {
    final rows = await _applyFilter(
      laconic.table(_table).select([
        'ID',
        'FromTaxiNode',
        'ToTaxiNode',
        'Cost',
      ]),
      filter,
    ).orderBy('ID').limit(kPageSize).offset((page - 1) * kPageSize).get();
    return rows
        .map((row) => BriefTaxiPathEntity.fromJson(row.toMap()))
        .toList();
  }

  QueryBuilder _applyFilter(QueryBuilder builder, TaxiPathFilter? filter) {
    if (filter != null && filter.id != 0) {
      builder = builder.where('ID', filter.id);
    }
    return builder;
  }
}
