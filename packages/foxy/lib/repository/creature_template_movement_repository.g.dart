// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'creature_template_movement_repository.dart';

mixin _CreatureTemplateMovementRepositoryMixin on RepositoryMixin {
  String get _table => 'creature_template_movement';

  Future<void> destroyCreatureTemplateMovement(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException(
        'creature_template_movement record not found',
      );
    }
  }

  Future<CreatureTemplateMovementEntity?> getCreatureTemplateMovement(
    int key,
  ) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return CreatureTemplateMovementEntity.fromJson(results.first.toMap());
  }

  Future<int> storeCreatureTemplateMovement(
    CreatureTemplateMovementEntity creatureTemplateMovement,
  ) async {
    if (creatureTemplateMovement.creatureId <= 0) {
      throw InvalidPrimaryKeyException(
        'primary key must be assigned before store',
      );
    }
    await _beforeStore(creatureTemplateMovement);
    final json = prepareWriteJson(creatureTemplateMovement.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(creatureTemplateMovement.creatureId),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = creatureTemplateMovement.copyWith(
        creatureId: await nextMaxPlusOne(_table, '`CreatureId`'),
      );
      try {
        await trackActivityWrite(
          _table,
          afterKey: activityKey(retried.creatureId),
          write: () => laconic.table(_table).insert([
            prepareWriteJson(retried.toJson()),
          ]),
        );
        return retried.creatureId;
      } catch (retryError) {
        if (MysqlErrorUtil.isDuplicateEntry(retryError)) {
          throw DuplicateKeyException(
            'duplicate key in creature_template_movement',
          );
        }
        rethrow;
      }
    }
    return creatureTemplateMovement.creatureId;
  }

  Future<void> updateCreatureTemplateMovement(
    int originalKey,
    CreatureTemplateMovementEntity creatureTemplateMovement,
  ) async {
    await _beforeUpdate(originalKey, creatureTemplateMovement);
    final values = creatureTemplateMovement.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(creatureTemplateMovement.creatureId),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException(
          'duplicate key in creature_template_movement',
        );
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException(
        'creature_template_movement record not found',
      );
    }
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(
    CreatureTemplateMovementEntity creatureTemplateMovement,
  ) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    CreatureTemplateMovementEntity creatureTemplateMovement,
  ) async {}

  Map<String, Object?> activityKey(int key) => {'CreatureId': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`CreatureId`', key);
  }
}
