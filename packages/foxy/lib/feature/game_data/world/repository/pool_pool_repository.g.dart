// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pool_pool_repository.dart';

mixin _PoolPoolRepositoryMixin on RepositoryMixin {
  String get _table => 'pool_pool';

  Future<PoolPoolKey> copyPoolPool(PoolPoolKey key) async {
    final source = await getPoolPool(key);
    if (source == null) {
      throw RecordNotFoundException('pool_pool record not found');
    }
    final blank = await createPoolPool(source.motherPool);
    final copied = source.copyWith(
      poolId: blank.poolId,
      motherPool: blank.motherPool,
    );
    await storePoolPool(copied);
    return PoolPoolKey.fromEntity(copied);
  }

  Future<int> countPoolPools(int motherPool) async {
    return laconic.table(_table).where('`mother_pool`', motherPool).count();
  }

  Future<PoolPoolEntity> createPoolPool(int motherPool) async {
    return PoolPoolEntity(
      motherPool: motherPool,
      poolId: await nextMaxPlusOne(
        _table,
        '`pool_id`',
        where: {'`mother_pool`': motherPool},
      ),
    );
  }

  Future<void> destroyPoolPool(PoolPoolKey key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('pool_pool record not found');
    }
  }

  Future<PoolPoolEntity?> getPoolPool(PoolPoolKey key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return PoolPoolEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefPoolPoolEntity>> getBriefPoolPools(
    int motherPool, {
    int page = 1,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select([
      '`pool_id`',
      '`mother_pool`',
      '`chance`',
      '`description`',
    ]);
    builder = builder.where('`mother_pool`', motherPool);
    builder = builder.orderBy('`pool_id`').orderBy('`mother_pool`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results.map((e) => BriefPoolPoolEntity.fromJson(e.toMap())).toList();
  }

  Future<void> storePoolPool(PoolPoolEntity poolPool) async {
    await _beforeStore(poolPool);
    final json = prepareWriteJson(poolPool.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(PoolPoolKey.fromEntity(poolPool)),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = poolPool.copyWith(
        poolId: await nextMaxPlusOne(
          _table,
          '`pool_id`',
          where: {'`mother_pool`': poolPool.motherPool},
        ),
      );
      try {
        await trackActivityWrite(
          _table,
          afterKey: activityKey(PoolPoolKey.fromEntity(retried)),
          write: () => laconic.table(_table).insert([
            prepareWriteJson(retried.toJson()),
          ]),
        );
        return;
      } catch (retryError) {
        if (MysqlErrorUtil.isDuplicateEntry(retryError)) {
          throw DuplicateKeyException('duplicate key in pool_pool');
        }
        rethrow;
      }
    }
  }

  Future<void> updatePoolPool(
    PoolPoolKey originalKey,
    PoolPoolEntity poolPool,
  ) async {
    await _beforeUpdate(originalKey, poolPool);
    final values = poolPool.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(PoolPoolKey.fromEntity(poolPool)),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in pool_pool');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('pool_pool record not found');
    }
  }

  Future<void> _beforeDestroy(PoolPoolKey key) async {}

  Future<void> _beforeStore(PoolPoolEntity poolPool) async {}

  Future<void> _beforeUpdate(
    PoolPoolKey originalKey,
    PoolPoolEntity poolPool,
  ) async {}

  Map<String, Object?> activityKey(PoolPoolKey key) => {
    'pool_id': key.poolId,
    'mother_pool': key.motherPool,
  };

  QueryBuilder _whereKey(QueryBuilder builder, PoolPoolKey key) {
    var query = builder;
    query = query.where('`pool_id`', key.poolId);
    query = query.where('`mother_pool`', key.motherPool);
    return query;
  }
}
