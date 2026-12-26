// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'creature_movement_override_repository.dart';

mixin _CreatureMovementOverrideRepositoryMixin on RepositoryMixin {
  String get _table => 'creature_movement_override';

  Future<void> destroyCreatureMovementOverride(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException(
        'creature_movement_override record not found',
      );
    }
  }

  Future<CreatureMovementOverrideEntity?> getCreatureMovementOverride(
    int key,
  ) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return CreatureMovementOverrideEntity.fromJson(results.first.toMap());
  }

  Future<int> storeCreatureMovementOverride(
    CreatureMovementOverrideEntity creatureMovementOverride,
  ) async {
    _validatePrimaryKey(creatureMovementOverride);
    await _beforeStore(creatureMovementOverride);
    final json = prepareWriteJson(creatureMovementOverride.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(creatureMovementOverride.spawnId),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      throw DuplicateKeyException(
        'duplicate key in creature_movement_override',
      );
    }
    return creatureMovementOverride.spawnId;
  }

  Future<void> updateCreatureMovementOverride(
    int originalKey,
    CreatureMovementOverrideEntity creatureMovementOverride,
  ) async {
    _validatePrimaryKey(creatureMovementOverride);
    await _beforeUpdate(originalKey, creatureMovementOverride);
    final values = creatureMovementOverride.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(creatureMovementOverride.spawnId),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException(
          'duplicate key in creature_movement_override',
        );
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException(
        'creature_movement_override record not found',
      );
    }
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(
    CreatureMovementOverrideEntity creatureMovementOverride,
  ) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    CreatureMovementOverrideEntity creatureMovementOverride,
  ) async {}

  void _validatePrimaryKey(
    CreatureMovementOverrideEntity creatureMovementOverride,
  ) {
    if (creatureMovementOverride.spawnId <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'SpawnId': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`SpawnId`', key);
  }
}
