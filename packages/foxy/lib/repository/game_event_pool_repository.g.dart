// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_event_pool_repository.dart';

mixin _GameEventPoolRepositoryMixin on RepositoryMixin {
  String get _table => 'game_event_pool';

  Future<GameEventPoolKey> copyGameEventPool(GameEventPoolKey key) async {
    final source = await getGameEventPool(key);
    if (source == null) {
      throw RecordNotFoundException('game_event_pool record not found');
    }
    final blank = await createGameEventPool(source.eventEntry);
    final copied = source.copyWith(
      eventEntry: blank.eventEntry,
      poolEntry: blank.poolEntry,
    );
    await storeGameEventPool(copied);
    return GameEventPoolKey.fromEntity(copied);
  }

  Future<int> countGameEventPools(int eventEntry) async {
    return laconic.table(_table).where('`eventEntry`', eventEntry).count();
  }

  Future<GameEventPoolEntity> createGameEventPool(int eventEntry) async {
    return GameEventPoolEntity(
      eventEntry: eventEntry,
      poolEntry: await nextMaxPlusOne(
        _table,
        '`pool_entry`',
        where: {'`eventEntry`': eventEntry},
      ),
    );
  }

  Future<void> destroyGameEventPool(GameEventPoolKey key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('game_event_pool record not found');
    }
  }

  Future<GameEventPoolEntity?> getGameEventPool(GameEventPoolKey key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return GameEventPoolEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefGameEventPoolEntity>> getBriefGameEventPools(
    int eventEntry, {
    int page = 1,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select([
      '`eventEntry`',
      '`pool_entry`',
    ]);
    builder = builder.where('`eventEntry`', eventEntry);
    builder = builder.orderBy('`eventEntry`').orderBy('`pool_entry`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results
        .map((e) => BriefGameEventPoolEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<void> storeGameEventPool(GameEventPoolEntity gameEventPool) async {
    await _beforeStore(gameEventPool);
    final json = prepareWriteJson(gameEventPool.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(GameEventPoolKey.fromEntity(gameEventPool)),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = gameEventPool.copyWith(
        poolEntry: await nextMaxPlusOne(
          _table,
          '`pool_entry`',
          where: {'`eventEntry`': gameEventPool.eventEntry},
        ),
      );
      try {
        await trackActivityWrite(
          _table,
          afterKey: activityKey(GameEventPoolKey.fromEntity(retried)),
          write: () => laconic.table(_table).insert([
            prepareWriteJson(retried.toJson()),
          ]),
        );
        return;
      } catch (retryError) {
        if (MysqlErrorUtil.isDuplicateEntry(retryError)) {
          throw DuplicateKeyException('duplicate key in game_event_pool');
        }
        rethrow;
      }
    }
  }

  Future<void> updateGameEventPool(
    GameEventPoolKey originalKey,
    GameEventPoolEntity gameEventPool,
  ) async {
    await _beforeUpdate(originalKey, gameEventPool);
    final values = gameEventPool.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(GameEventPoolKey.fromEntity(gameEventPool)),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in game_event_pool');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('game_event_pool record not found');
    }
  }

  Future<void> _beforeDestroy(GameEventPoolKey key) async {}

  Future<void> _beforeStore(GameEventPoolEntity gameEventPool) async {}

  Future<void> _beforeUpdate(
    GameEventPoolKey originalKey,
    GameEventPoolEntity gameEventPool,
  ) async {}

  Map<String, Object?> activityKey(GameEventPoolKey key) => {
    'eventEntry': key.eventEntry,
    'pool_entry': key.poolEntry,
  };

  QueryBuilder _whereKey(QueryBuilder builder, GameEventPoolKey key) {
    var query = builder;
    query = query.where('`eventEntry`', key.eventEntry);
    query = query.where('`pool_entry`', key.poolEntry);
    return query;
  }
}
