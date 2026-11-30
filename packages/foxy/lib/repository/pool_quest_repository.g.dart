// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pool_quest_repository.dart';

mixin _PoolQuestRepositoryMixin on RepositoryMixin {
  String get _table => 'pool_quest';

  Future<PoolQuestKey> copyPoolQuest(PoolQuestKey key) async {
    final source = await getPoolQuest(key);
    if (source == null) {
      throw RecordNotFoundException('pool_quest record not found');
    }
    final blank = await createPoolQuest(source.poolEntry);
    final copied = source.copyWith(
      entry: blank.entry,
      poolEntry: blank.poolEntry,
    );
    await storePoolQuest(copied);
    return PoolQuestKey.fromEntity(copied);
  }

  Future<int> countPoolQuests(int poolEntry) async {
    return laconic.table(_table).where('`pool_entry`', poolEntry).count();
  }

  Future<PoolQuestEntity> createPoolQuest(int poolEntry) async {
    return PoolQuestEntity(
      poolEntry: poolEntry,
      entry: await nextMaxPlusOne(
        _table,
        '`entry`',
        where: {'`pool_entry`': poolEntry},
      ),
    );
  }

  Future<void> destroyPoolQuest(PoolQuestKey key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('pool_quest record not found');
    }
  }

  Future<PoolQuestEntity?> getPoolQuest(PoolQuestKey key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return PoolQuestEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefPoolQuestEntity>> getBriefPoolQuests(
    int poolEntry, {
    int page = 1,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select([
      '`entry`',
      '`pool_entry`',
      '`description`',
    ]);
    builder = builder.where('`pool_entry`', poolEntry);
    builder = builder.orderBy('`entry`').orderBy('`pool_entry`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results
        .map((e) => BriefPoolQuestEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<void> storePoolQuest(PoolQuestEntity poolQuest) async {
    await _beforeStore(poolQuest);
    final json = prepareWriteJson(poolQuest.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(PoolQuestKey.fromEntity(poolQuest)),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = poolQuest.copyWith(
        entry: await nextMaxPlusOne(
          _table,
          '`entry`',
          where: {'`pool_entry`': poolQuest.poolEntry},
        ),
      );
      try {
        await trackActivityWrite(
          _table,
          afterKey: activityKey(PoolQuestKey.fromEntity(retried)),
          write: () => laconic.table(_table).insert([
            prepareWriteJson(retried.toJson()),
          ]),
        );
        return;
      } catch (retryError) {
        if (MysqlErrorUtil.isDuplicateEntry(retryError)) {
          throw DuplicateKeyException('duplicate key in pool_quest');
        }
        rethrow;
      }
    }
  }

  Future<void> updatePoolQuest(
    PoolQuestKey originalKey,
    PoolQuestEntity poolQuest,
  ) async {
    await _beforeUpdate(originalKey, poolQuest);
    final values = poolQuest.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(PoolQuestKey.fromEntity(poolQuest)),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in pool_quest');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('pool_quest record not found');
    }
  }

  Future<void> _beforeDestroy(PoolQuestKey key) async {}

  Future<void> _beforeStore(PoolQuestEntity poolQuest) async {}

  Future<void> _beforeUpdate(
    PoolQuestKey originalKey,
    PoolQuestEntity poolQuest,
  ) async {}

  Map<String, Object?> activityKey(PoolQuestKey key) => {
    'entry': key.entry,
    'pool_entry': key.poolEntry,
  };

  QueryBuilder _whereKey(QueryBuilder builder, PoolQuestKey key) {
    var query = builder;
    query = query.where('`entry`', key.entry);
    query = query.where('`pool_entry`', key.poolEntry);
    return query;
  }
}
