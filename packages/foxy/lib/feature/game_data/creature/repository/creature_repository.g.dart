// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'creature_repository.dart';

final class CreatureFilter {
  final int guid;
  final int id;
  final int mapId;
  final int zoneId;
  final int areaId;

  const CreatureFilter({
    this.guid = 0,
    this.id = 0,
    this.mapId = -1,
    this.zoneId = -1,
    this.areaId = -1,
  });

  factory CreatureFilter.fromJson(Map<String, dynamic> json) {
    return CreatureFilter(
      guid: (json['guid'] as num?)?.toInt() ?? 0,
      id: (json['id'] as num?)?.toInt() ?? 0,
      mapId: (json['mapId'] as num?)?.toInt() ?? -1,
      zoneId: (json['zoneId'] as num?)?.toInt() ?? -1,
      areaId: (json['areaId'] as num?)?.toInt() ?? -1,
    );
  }

  CreatureFilter copyWith({
    int? guid,
    int? id,
    int? mapId,
    int? zoneId,
    int? areaId,
  }) {
    return CreatureFilter(
      guid: guid ?? this.guid,
      id: id ?? this.id,
      mapId: mapId ?? this.mapId,
      zoneId: zoneId ?? this.zoneId,
      areaId: areaId ?? this.areaId,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'guid': guid,
      'id': id,
      'mapId': mapId,
      'zoneId': zoneId,
      'areaId': areaId,
    };
  }
}

mixin _CreatureRepositoryMixin on RepositoryMixin {
  String get _table => 'creature';

  Future<int> copyCreature(int key) async {
    final source = await getCreature(key);
    if (source == null) {
      throw RecordNotFoundException('creature record not found');
    }
    final blank = await createCreature();
    final copied = source.copyWith(guid: blank.guid);
    return storeCreature(copied);
  }

  Future<int> countCreatures({CreatureFilter? filter}) async {
    return _applyFilter(laconic.table(_table), filter).count();
  }

  Future<CreatureEntity> createCreature() async {
    return CreatureEntity(guid: await nextMaxPlusOne(_table, '`guid`'));
  }

  Future<void> destroyCreature(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('creature record not found');
    }
  }

  Future<CreatureEntity?> getCreature(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return CreatureEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefCreatureEntity>> getBriefCreatures({
    int page = 1,
    CreatureFilter? filter,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select([
      '`guid`',
      '`id`',
      '`map`',
      '`zoneId`',
      '`areaId`',
      '`position_x`',
      '`position_y`',
      '`position_z`',
      '`spawntimesecs`',
    ]);
    builder = _applyFilter(builder, filter);
    builder = builder.orderBy('`guid`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results.map((e) => BriefCreatureEntity.fromJson(e.toMap())).toList();
  }

  Future<List<CreatureEntity>> getCreatures() async {
    var builder = laconic.table(_table).orderBy('`guid`');
    final results = await builder.get();
    return results.map((e) => CreatureEntity.fromJson(e.toMap())).toList();
  }

  Future<int> storeCreature(CreatureEntity creature) async {
    if (creature.guid <= 0) {
      throw InvalidPrimaryKeyException(
        'primary key must be assigned before store',
      );
    }
    await _beforeStore(creature);
    final json = prepareWriteJson(creature.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(creature.guid),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = creature.copyWith(
        guid: await nextMaxPlusOne(_table, '`guid`'),
      );
      try {
        await trackActivityWrite(
          _table,
          afterKey: activityKey(retried.guid),
          write: () => laconic.table(_table).insert([
            prepareWriteJson(retried.toJson()),
          ]),
        );
        return retried.guid;
      } catch (retryError) {
        if (MysqlErrorUtil.isDuplicateEntry(retryError)) {
          throw DuplicateKeyException('duplicate key in creature');
        }
        rethrow;
      }
    }
    return creature.guid;
  }

  Future<void> updateCreature(int originalKey, CreatureEntity creature) async {
    await _beforeUpdate(originalKey, creature);
    final values = creature.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(creature.guid),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in creature');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('creature record not found');
    }
  }

  QueryBuilder _applyFilter(QueryBuilder builder, CreatureFilter? filter) {
    if (filter == null) return builder;
    if (filter.guid != 0) {
      builder = builder.where('`guid`', filter.guid);
    }
    if (filter.id != 0) {
      builder = builder.where('`id`', filter.id);
    }
    if (filter.mapId != -1) {
      builder = builder.where('`map`', filter.mapId);
    }
    if (filter.zoneId != -1) {
      builder = builder.where('`zoneId`', filter.zoneId);
    }
    if (filter.areaId != -1) {
      builder = builder.where('`areaId`', filter.areaId);
    }
    return builder;
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(CreatureEntity creature) async {}

  Future<void> _beforeUpdate(int originalKey, CreatureEntity creature) async {}

  Map<String, Object?> activityKey(int key) => {'guid': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`guid`', key);
  }
}
