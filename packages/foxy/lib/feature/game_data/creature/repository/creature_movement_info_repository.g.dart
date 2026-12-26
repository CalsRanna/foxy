// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'creature_movement_info_repository.dart';

final class CreatureMovementInfoFilter {
  final int id;

  const CreatureMovementInfoFilter({this.id = 0});

  factory CreatureMovementInfoFilter.fromJson(Map<String, dynamic> json) {
    return CreatureMovementInfoFilter(id: (json['id'] as num?)?.toInt() ?? 0);
  }

  CreatureMovementInfoFilter copyWith({int? id}) {
    return CreatureMovementInfoFilter(id: id ?? this.id);
  }

  Map<String, dynamic> toJson() {
    return {'id': id};
  }
}

mixin _CreatureMovementInfoRepositoryMixin on RepositoryMixin {
  String get _table => 'foxy.dbc_creature_movement_info';

  Future<void> destroyCreatureMovementInfo(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException(
        'foxy.dbc_creature_movement_info record not found',
      );
    }
  }

  Future<CreatureMovementInfoEntity?> getCreatureMovementInfo(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return CreatureMovementInfoEntity.fromJson(results.first.toMap());
  }

  Future<int> storeCreatureMovementInfo(
    CreatureMovementInfoEntity creatureMovementInfo,
  ) async {
    _validatePrimaryKey(creatureMovementInfo);
    await _beforeStore(creatureMovementInfo);
    final json = prepareWriteJson(creatureMovementInfo.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(creatureMovementInfo.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = creatureMovementInfo.copyWith(
        id: await nextMaxPlusOne(_table, '`ID`'),
      );
      try {
        await trackActivityWrite(
          _table,
          afterKey: activityKey(retried.id),
          write: () => laconic.table(_table).insert([
            prepareWriteJson(retried.toJson()),
          ]),
        );
        return retried.id;
      } catch (retryError) {
        if (MysqlErrorUtil.isDuplicateEntry(retryError)) {
          throw DuplicateKeyException(
            'duplicate key in foxy.dbc_creature_movement_info',
          );
        }
        rethrow;
      }
    }
    return creatureMovementInfo.id;
  }

  Future<void> updateCreatureMovementInfo(
    int originalKey,
    CreatureMovementInfoEntity creatureMovementInfo,
  ) async {
    _validatePrimaryKey(creatureMovementInfo);
    await _beforeUpdate(originalKey, creatureMovementInfo);
    final values = creatureMovementInfo.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(creatureMovementInfo.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException(
          'duplicate key in foxy.dbc_creature_movement_info',
        );
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException(
        'foxy.dbc_creature_movement_info record not found',
      );
    }
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(
    CreatureMovementInfoEntity creatureMovementInfo,
  ) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    CreatureMovementInfoEntity creatureMovementInfo,
  ) async {}

  void _validatePrimaryKey(CreatureMovementInfoEntity creatureMovementInfo) {
    if (creatureMovementInfo.id <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'ID': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`ID`', key);
  }
}
