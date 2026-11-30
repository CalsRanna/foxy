// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pool_game_object_repository.dart';

mixin _PoolGameObjectRepositoryMixin on RepositoryMixin {
  String get _table => 'pool_gameobject';

  Future<PoolGameObjectKey> copyPoolGameObject(PoolGameObjectKey key) async {
    final source = await getPoolGameObject(key);
    if (source == null) {
      throw RecordNotFoundException('pool_gameobject record not found');
    }
    final blank = await createPoolGameObject(source.poolEntry);
    final copied = source.copyWith(
      guid: blank.guid,
      poolEntry: blank.poolEntry,
    );
    await storePoolGameObject(copied);
    return PoolGameObjectKey.fromEntity(copied);
  }

  Future<int> countPoolGameObjects(int poolEntry) async {
    return laconic.table(_table).where('`pool_entry`', poolEntry).count();
  }

  Future<PoolGameObjectEntity> createPoolGameObject(int poolEntry) async {
    return PoolGameObjectEntity(
      poolEntry: poolEntry,
      guid: await nextMaxPlusOne(
        _table,
        '`guid`',
        where: {'`pool_entry`': poolEntry},
      ),
    );
  }

  Future<void> destroyPoolGameObject(PoolGameObjectKey key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('pool_gameobject record not found');
    }
  }

  Future<PoolGameObjectEntity?> getPoolGameObject(PoolGameObjectKey key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return PoolGameObjectEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefPoolGameObjectEntity>> getBriefPoolGameObjects(
    int poolEntry, {
    int page = 1,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select([
      '`guid`',
      '`pool_entry`',
      '`chance`',
      '`description`',
    ]);
    builder = builder.where('`pool_entry`', poolEntry);
    builder = builder.orderBy('`guid`').orderBy('`pool_entry`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results
        .map((e) => BriefPoolGameObjectEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<void> storePoolGameObject(PoolGameObjectEntity poolGameObject) async {
    await _beforeStore(poolGameObject);
    final json = prepareWriteJson(poolGameObject.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(PoolGameObjectKey.fromEntity(poolGameObject)),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = poolGameObject.copyWith(
        guid: await nextMaxPlusOne(
          _table,
          '`guid`',
          where: {'`pool_entry`': poolGameObject.poolEntry},
        ),
      );
      try {
        await trackActivityWrite(
          _table,
          afterKey: activityKey(PoolGameObjectKey.fromEntity(retried)),
          write: () => laconic.table(_table).insert([
            prepareWriteJson(retried.toJson()),
          ]),
        );
        return;
      } catch (retryError) {
        if (MysqlErrorUtil.isDuplicateEntry(retryError)) {
          throw DuplicateKeyException('duplicate key in pool_gameobject');
        }
        rethrow;
      }
    }
  }

  Future<void> updatePoolGameObject(
    PoolGameObjectKey originalKey,
    PoolGameObjectEntity poolGameObject,
  ) async {
    await _beforeUpdate(originalKey, poolGameObject);
    final values = poolGameObject.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(PoolGameObjectKey.fromEntity(poolGameObject)),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in pool_gameobject');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('pool_gameobject record not found');
    }
  }

  Future<void> _beforeDestroy(PoolGameObjectKey key) async {}

  Future<void> _beforeStore(PoolGameObjectEntity poolGameObject) async {}

  Future<void> _beforeUpdate(
    PoolGameObjectKey originalKey,
    PoolGameObjectEntity poolGameObject,
  ) async {}

  Map<String, Object?> activityKey(PoolGameObjectKey key) => {
    'guid': key.guid,
    'pool_entry': key.poolEntry,
  };

  QueryBuilder _whereKey(QueryBuilder builder, PoolGameObjectKey key) {
    var query = builder;
    query = query.where('`guid`', key.guid);
    query = query.where('`pool_entry`', key.poolEntry);
    return query;
  }
}
