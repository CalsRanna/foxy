// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'waypoint_data_point_repository.dart';

final class WaypointDataPointFilter {
  final String id;
  final String point;
  final String moveType;

  const WaypointDataPointFilter({
    this.id = '',
    this.point = '',
    this.moveType = '',
  });

  factory WaypointDataPointFilter.fromJson(Map<String, dynamic> json) {
    return WaypointDataPointFilter(
      id: json['id']?.toString() ?? '',
      point: json['point']?.toString() ?? '',
      moveType: json['moveType']?.toString() ?? '',
    );
  }

  WaypointDataPointFilter copyWith({
    String? id,
    String? point,
    String? moveType,
  }) {
    return WaypointDataPointFilter(
      id: id ?? this.id,
      point: point ?? this.point,
      moveType: moveType ?? this.moveType,
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'point': point, 'moveType': moveType};
  }
}

mixin _WaypointDataPointRepositoryMixin on RepositoryMixin {
  String get _table => 'waypoint_data';

  Future<WaypointDataPointKey> copyWaypointDataPoint(
    WaypointDataPointKey key,
  ) async {
    final source = await getWaypointDataPoint(key);
    if (source == null) {
      throw RecordNotFoundException('waypoint_data record not found');
    }
    final blank = await createWaypointDataPoint();
    final copied = source.copyWith(id: blank.id, point: blank.point);
    await storeWaypointDataPoint(copied);
    return WaypointDataPointKey.fromEntity(copied);
  }

  Future<int> countWaypointDataPoints({WaypointDataPointFilter? filter}) async {
    return _applyFilter(laconic.table(_table), filter).count();
  }

  Future<WaypointDataPointEntity> createWaypointDataPoint() async {
    return WaypointDataPointEntity(
      id: await nextMaxPlusOne(_table, '`id`'),
      point: await nextMaxPlusOne(_table, '`point`'),
    );
  }

  Future<void> destroyWaypointDataPoint(WaypointDataPointKey key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('waypoint_data record not found');
    }
  }

  Future<WaypointDataPointEntity?> getWaypointDataPoint(
    WaypointDataPointKey key,
  ) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return WaypointDataPointEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefWaypointDataPointEntity>> getBriefWaypointDataPoints({
    int page = 1,
    WaypointDataPointFilter? filter,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select([
      '`id`',
      '`point`',
      '`position_x`',
      '`position_y`',
      '`position_z`',
      '`delay`',
      '`move_type`',
      '`action`',
    ]);
    builder = _applyFilter(builder, filter);
    builder = builder.orderBy('`id`').orderBy('`point`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results
        .map((e) => BriefWaypointDataPointEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<List<WaypointDataPointEntity>> getWaypointDataPoints() async {
    var builder = laconic.table(_table).orderBy('`id`').orderBy('`point`');
    final results = await builder.get();
    return results
        .map((e) => WaypointDataPointEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<void> storeWaypointDataPoint(
    WaypointDataPointEntity waypointDataPoint,
  ) async {
    await _beforeStore(waypointDataPoint);
    final json = prepareWriteJson(waypointDataPoint.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(
          WaypointDataPointKey.fromEntity(waypointDataPoint),
        ),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = waypointDataPoint.copyWith(
        point: await nextMaxPlusOne(
          _table,
          '`point`',
          where: {'`id`': waypointDataPoint.id},
        ),
      );
      try {
        await trackActivityWrite(
          _table,
          afterKey: activityKey(WaypointDataPointKey.fromEntity(retried)),
          write: () => laconic.table(_table).insert([
            prepareWriteJson(retried.toJson()),
          ]),
        );
        return;
      } catch (retryError) {
        if (MysqlErrorUtil.isDuplicateEntry(retryError)) {
          throw DuplicateKeyException('duplicate key in waypoint_data');
        }
        rethrow;
      }
    }
  }

  Future<void> updateWaypointDataPoint(
    WaypointDataPointKey originalKey,
    WaypointDataPointEntity waypointDataPoint,
  ) async {
    await _beforeUpdate(originalKey, waypointDataPoint);
    final values = waypointDataPoint.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(
          WaypointDataPointKey.fromEntity(waypointDataPoint),
        ),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in waypoint_data');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('waypoint_data record not found');
    }
  }

  QueryBuilder _applyFilter(
    QueryBuilder builder,
    WaypointDataPointFilter? filter,
  ) {
    if (filter == null) return builder;
    if (filter.id.isNotEmpty) {
      builder = builder.where(
        '`id`',
        '%${ParseUtil.escapeLike(filter.id)}%',
        comparator: 'like',
      );
    }
    if (filter.point.isNotEmpty) {
      builder = builder.where(
        '`point`',
        '%${ParseUtil.escapeLike(filter.point)}%',
        comparator: 'like',
      );
    }
    if (filter.moveType.isNotEmpty) {
      builder = builder.where(
        '`move_type`',
        '%${ParseUtil.escapeLike(filter.moveType)}%',
        comparator: 'like',
      );
    }
    return builder;
  }

  Future<void> _beforeDestroy(WaypointDataPointKey key) async {}

  Future<void> _beforeStore(WaypointDataPointEntity waypointDataPoint) async {}

  Future<void> _beforeUpdate(
    WaypointDataPointKey originalKey,
    WaypointDataPointEntity waypointDataPoint,
  ) async {}

  Map<String, Object?> activityKey(WaypointDataPointKey key) => {
    'id': key.id,
    'point': key.point,
  };

  QueryBuilder _whereKey(QueryBuilder builder, WaypointDataPointKey key) {
    var query = builder;
    query = query.where('`id`', key.id);
    query = query.where('`point`', key.point);
    return query;
  }
}
