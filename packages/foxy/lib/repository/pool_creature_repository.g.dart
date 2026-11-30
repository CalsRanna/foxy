// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pool_creature_repository.dart';

mixin _PoolCreatureRepositoryMixin on RepositoryMixin {
  String get _table => 'pool_creature';

  Future<PoolCreatureKey> copyPoolCreature(PoolCreatureKey key) async {
    final source = await getPoolCreature(key);
    if (source == null) {
      throw RecordNotFoundException('pool_creature record not found');
    }
    final blank = await createPoolCreature(source.poolEntry);
    final copied = source.copyWith(
      guid: blank.guid,
      poolEntry: blank.poolEntry,
    );
    await storePoolCreature(copied);
    return PoolCreatureKey.fromEntity(copied);
  }

  Future<int> countPoolCreatures(int poolEntry) async {
    return laconic.table(_table).where('`pool_entry`', poolEntry).count();
  }

  Future<PoolCreatureEntity> createPoolCreature(int poolEntry) async {
    return PoolCreatureEntity(
      poolEntry: poolEntry,
      guid: await nextMaxPlusOne(
        _table,
        '`guid`',
        where: {'`pool_entry`': poolEntry},
      ),
    );
  }

  Future<void> destroyPoolCreature(PoolCreatureKey key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('pool_creature record not found');
    }
  }

  Future<PoolCreatureEntity?> getPoolCreature(PoolCreatureKey key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return PoolCreatureEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefPoolCreatureEntity>> getBriefPoolCreatures(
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
        .map((e) => BriefPoolCreatureEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<void> storePoolCreature(PoolCreatureEntity poolCreature) async {
    await _beforeStore(poolCreature);
    final json = prepareWriteJson(poolCreature.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(PoolCreatureKey.fromEntity(poolCreature)),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = poolCreature.copyWith(
        guid: await nextMaxPlusOne(
          _table,
          '`guid`',
          where: {'`pool_entry`': poolCreature.poolEntry},
        ),
      );
      try {
        await trackActivityWrite(
          _table,
          afterKey: activityKey(PoolCreatureKey.fromEntity(retried)),
          write: () => laconic.table(_table).insert([
            prepareWriteJson(retried.toJson()),
          ]),
        );
        return;
      } catch (retryError) {
        if (MysqlErrorUtil.isDuplicateEntry(retryError)) {
          throw DuplicateKeyException('duplicate key in pool_creature');
        }
        rethrow;
      }
    }
  }

  Future<void> updatePoolCreature(
    PoolCreatureKey originalKey,
    PoolCreatureEntity poolCreature,
  ) async {
    await _beforeUpdate(originalKey, poolCreature);
    final values = poolCreature.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(PoolCreatureKey.fromEntity(poolCreature)),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in pool_creature');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('pool_creature record not found');
    }
  }

  Future<void> _beforeDestroy(PoolCreatureKey key) async {}

  Future<void> _beforeStore(PoolCreatureEntity poolCreature) async {}

  Future<void> _beforeUpdate(
    PoolCreatureKey originalKey,
    PoolCreatureEntity poolCreature,
  ) async {}

  Map<String, Object?> activityKey(PoolCreatureKey key) => {
    'guid': key.guid,
    'pool_entry': key.poolEntry,
  };

  QueryBuilder _whereKey(QueryBuilder builder, PoolCreatureKey key) {
    var query = builder;
    query = query.where('`guid`', key.guid);
    query = query.where('`pool_entry`', key.poolEntry);
    return query;
  }
}
