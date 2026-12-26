import 'package:foxy/feature/game_data/reference/entity/vehicle_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'vehicle_repository.g.dart';

@FoxyRepository.picker()
@FoxyFilter.integer('id')
class VehicleRepository with RepositoryMixin, _VehicleRepositoryMixin {
  Future<int> countVehicles({VehicleFilter? filter}) async {
    var builder = laconic.table(_table);
    builder = _applyFilter(builder, filter);
    return builder.count();
  }

  Future<List<BriefVehicleEntity>> getBriefVehicles({
    int page = 1,
    VehicleFilter? filter,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table);
    builder = builder.select(['ID', 'Flags', 'TurnSpeed']);
    builder = _applyFilter(builder, filter);
    builder = builder.orderBy('ID');
    builder = builder.limit(kPageSize).offset(offset);
    var results = await builder.get();
    return results.map((e) => BriefVehicleEntity.fromJson(e.toMap())).toList();
  }

  QueryBuilder _applyFilter(QueryBuilder builder, VehicleFilter? filter) {
    if (filter == null) return builder;
    if (filter.id != 0) {
      builder = builder.where('ID', filter.id);
    }
    return builder;
  }
}
