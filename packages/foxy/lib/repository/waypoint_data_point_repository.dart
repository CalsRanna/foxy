import 'package:foxy/entity/waypoint_data_point_entity.dart';
import 'package:foxy/infrastructure/database/mysql_error_util.dart';
import 'package:foxy/repository/repository_mixin.dart';
import 'package:foxy_annotation/repository_annotations.dart';
import 'package:laconic/laconic.dart';

part 'waypoint_data_point_repository.g.dart';

@FoxyRepository(autoIncrementKey: 'point', autoIncrementScope: ['id'])
@FoxyFilter.text('id')
@FoxyFilter.text('point')
@FoxyFilter.text('moveType', column: 'move_type')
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
    final nextPoint = await nextMaxPlusOne(
      _table,
      'point',
      where: {'id': source.id},
    );
    final candidate = source.copyWith(point: nextPoint);
    await storeWaypointDataPoint(candidate);
    return WaypointDataPointKey.fromEntity(candidate);
  }

  @override
  Future<WaypointDataPointEntity> createWaypointDataPoint() async {
    return WaypointDataPointEntity(
      id: await nextMaxPlusOne(_table, 'id'),
      point: 1,
      actionChance: 100,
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

  @override
  QueryBuilder _applyFilter(
    QueryBuilder builder,
    WaypointDataPointFilter? filter,
  ) {
    if (filter == null) return builder;
    if (filter.id.isNotEmpty) {
      builder = builder.where('id', int.tryParse(filter.id) ?? 0);
    }
    if (filter.point.isNotEmpty) {
      builder = builder.where('point', int.tryParse(filter.point) ?? 0);
    }
    if (filter.moveType.isNotEmpty) {
      builder = builder.where('move_type', int.tryParse(filter.moveType) ?? 0);
    }
    return builder;
  }
}
