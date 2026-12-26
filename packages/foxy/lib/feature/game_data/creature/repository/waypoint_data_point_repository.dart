import 'package:foxy/feature/game_data/creature/entity/waypoint_data_point_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'waypoint_data_point_repository.g.dart';

@FoxyRepository(
  listQuery: true,
  autoIncrementKey: 'point',
  autoIncrementScope: ['id'],
)
@FoxyFilter.integer('id')
@FoxyFilter.integer('point')
@FoxyFilter.integer('moveType', column: 'move_type', defaultValue: -1)
class WaypointDataPointRepository
    with RepositoryMixin, _WaypointDataPointRepositoryMixin {
  @override
  Future<WaypointDataPointKey> copyWaypointDataPoint(
    WaypointDataPointKey key,
  ) async {
    final source = await getWaypointDataPoint(key);
    if (source == null) {
      throw const RecordNotFoundException('record not found');
    }
    final candidate = source.copyWith(point: await _nextPoint(source.id));
    await storeWaypointDataPoint(candidate);
    return WaypointDataPointKey.fromEntity(candidate);
  }

  @override
  Future<WaypointDataPointEntity> createWaypointDataPoint({int? pathId}) async {
    return WaypointDataPointEntity(
      id: pathId ?? await nextMaxPlusOne(_table, 'id'),
      point: pathId == null ? 1 : await _nextPoint(pathId),
    );
  }

  @override
  Map<String, dynamic> prepareWriteJson(Map<String, dynamic> json) {
    final normalized = Map<String, dynamic>.of(json);
    final raw = normalized['orientation'];
    if (raw is String) {
      final trimmed = raw.trim();
      if (trimmed.isEmpty) {
        normalized['orientation'] = null;
      } else {
        final parsed = double.tryParse(trimmed);
        if (parsed == null) {
          throw const ValidationException(
            'orientation must be a valid number or empty',
          );
        }
        normalized['orientation'] = parsed;
      }
    }
    return super.prepareWriteJson(normalized);
  }

  Future<int> _nextPoint(int pathId) =>
      nextMaxPlusOne(_table, 'point', where: {'id': pathId});
}
