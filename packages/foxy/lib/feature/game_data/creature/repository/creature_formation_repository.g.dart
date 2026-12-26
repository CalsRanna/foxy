// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'creature_formation_repository.dart';

mixin _CreatureFormationRepositoryMixin on RepositoryMixin {
  String get _table => 'creature_formations';

  Future<void> destroyCreatureFormation(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('creature_formations record not found');
    }
  }

  Future<CreatureFormationEntity?> getCreatureFormation(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return CreatureFormationEntity.fromJson(results.first.toMap());
  }

  Future<int> storeCreatureFormation(
    CreatureFormationEntity creatureFormation,
  ) async {
    _validatePrimaryKey(creatureFormation);
    await _beforeStore(creatureFormation);
    final json = prepareWriteJson(creatureFormation.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(creatureFormation.memberGuid),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      throw DuplicateKeyException('duplicate key in creature_formations');
    }
    return creatureFormation.memberGuid;
  }

  Future<void> updateCreatureFormation(
    int originalKey,
    CreatureFormationEntity creatureFormation,
  ) async {
    _validatePrimaryKey(creatureFormation);
    await _beforeUpdate(originalKey, creatureFormation);
    final values = creatureFormation.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(creatureFormation.memberGuid),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in creature_formations');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('creature_formations record not found');
    }
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(CreatureFormationEntity creatureFormation) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    CreatureFormationEntity creatureFormation,
  ) async {}

  void _validatePrimaryKey(CreatureFormationEntity creatureFormation) {
    if (creatureFormation.memberGuid <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'memberGUID': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`memberGUID`', key);
  }
}
