// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_event_creature_repository.dart';

mixin _GameEventCreatureRepositoryMixin on RepositoryMixin {
  String get _table => 'game_event_creature';

  Future<GameEventCreatureKey> copyGameEventCreature(
    GameEventCreatureKey key,
  ) async {
    final source = await getGameEventCreature(key);
    if (source == null) {
      throw RecordNotFoundException('game_event_creature record not found');
    }
    final blank = await createGameEventCreature(source.eventEntry);
    final copied = source.copyWith(
      eventEntry: blank.eventEntry,
      guid: blank.guid,
    );
    await storeGameEventCreature(copied);
    return GameEventCreatureKey.fromEntity(copied);
  }

  Future<int> countGameEventCreatures(int eventEntry) async {
    return laconic.table(_table).where('`eventEntry`', eventEntry).count();
  }

  Future<GameEventCreatureEntity> createGameEventCreature(
    int eventEntry,
  ) async {
    return GameEventCreatureEntity(
      eventEntry: eventEntry,
      guid: await nextMaxPlusOne(
        _table,
        '`guid`',
        where: {'`eventEntry`': eventEntry},
      ),
    );
  }

  Future<void> destroyGameEventCreature(GameEventCreatureKey key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('game_event_creature record not found');
    }
  }

  Future<GameEventCreatureEntity?> getGameEventCreature(
    GameEventCreatureKey key,
  ) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return GameEventCreatureEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefGameEventCreatureEntity>> getBriefGameEventCreatures(
    int eventEntry, {
    int page = 1,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select(['`eventEntry`', '`guid`']);
    builder = builder.where('`eventEntry`', eventEntry);
    builder = builder.orderBy('`eventEntry`').orderBy('`guid`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results
        .map((e) => BriefGameEventCreatureEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<void> storeGameEventCreature(
    GameEventCreatureEntity gameEventCreature,
  ) async {
    await _beforeStore(gameEventCreature);
    final json = prepareWriteJson(gameEventCreature.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(
          GameEventCreatureKey.fromEntity(gameEventCreature),
        ),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = gameEventCreature.copyWith(
        guid: await nextMaxPlusOne(
          _table,
          '`guid`',
          where: {'`eventEntry`': gameEventCreature.eventEntry},
        ),
      );
      try {
        await trackActivityWrite(
          _table,
          afterKey: activityKey(GameEventCreatureKey.fromEntity(retried)),
          write: () => laconic.table(_table).insert([
            prepareWriteJson(retried.toJson()),
          ]),
        );
        return;
      } catch (retryError) {
        if (MysqlErrorUtil.isDuplicateEntry(retryError)) {
          throw DuplicateKeyException('duplicate key in game_event_creature');
        }
        rethrow;
      }
    }
  }

  Future<void> updateGameEventCreature(
    GameEventCreatureKey originalKey,
    GameEventCreatureEntity gameEventCreature,
  ) async {
    await _beforeUpdate(originalKey, gameEventCreature);
    final values = gameEventCreature.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(
          GameEventCreatureKey.fromEntity(gameEventCreature),
        ),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in game_event_creature');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('game_event_creature record not found');
    }
  }

  Future<void> _beforeDestroy(GameEventCreatureKey key) async {}

  Future<void> _beforeStore(GameEventCreatureEntity gameEventCreature) async {}

  Future<void> _beforeUpdate(
    GameEventCreatureKey originalKey,
    GameEventCreatureEntity gameEventCreature,
  ) async {}

  Map<String, Object?> activityKey(GameEventCreatureKey key) => {
    'eventEntry': key.eventEntry,
    'guid': key.guid,
  };

  QueryBuilder _whereKey(QueryBuilder builder, GameEventCreatureKey key) {
    var query = builder;
    query = query.where('`eventEntry`', key.eventEntry);
    query = query.where('`guid`', key.guid);
    return query;
  }
}
