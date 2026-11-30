// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_event_game_object_repository.dart';

mixin _GameEventGameObjectRepositoryMixin on RepositoryMixin {
  String get _table => 'game_event_gameobject';

  Future<GameEventGameObjectKey> copyGameEventGameObject(
    GameEventGameObjectKey key,
  ) async {
    final source = await getGameEventGameObject(key);
    if (source == null) {
      throw RecordNotFoundException('game_event_gameobject record not found');
    }
    final blank = await createGameEventGameObject(source.eventEntry);
    final copied = source.copyWith(
      eventEntry: blank.eventEntry,
      guid: blank.guid,
    );
    await storeGameEventGameObject(copied);
    return GameEventGameObjectKey.fromEntity(copied);
  }

  Future<int> countGameEventGameObjects(int eventEntry) async {
    return laconic.table(_table).where('`eventEntry`', eventEntry).count();
  }

  Future<GameEventGameObjectEntity> createGameEventGameObject(
    int eventEntry,
  ) async {
    return GameEventGameObjectEntity(
      eventEntry: eventEntry,
      guid: await nextMaxPlusOne(
        _table,
        '`guid`',
        where: {'`eventEntry`': eventEntry},
      ),
    );
  }

  Future<void> destroyGameEventGameObject(GameEventGameObjectKey key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('game_event_gameobject record not found');
    }
  }

  Future<GameEventGameObjectEntity?> getGameEventGameObject(
    GameEventGameObjectKey key,
  ) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return GameEventGameObjectEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefGameEventGameObjectEntity>> getBriefGameEventGameObjects(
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
        .map((e) => BriefGameEventGameObjectEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<void> storeGameEventGameObject(
    GameEventGameObjectEntity gameEventGameObject,
  ) async {
    await _beforeStore(gameEventGameObject);
    final json = prepareWriteJson(gameEventGameObject.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(
          GameEventGameObjectKey.fromEntity(gameEventGameObject),
        ),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = gameEventGameObject.copyWith(
        guid: await nextMaxPlusOne(
          _table,
          '`guid`',
          where: {'`eventEntry`': gameEventGameObject.eventEntry},
        ),
      );
      try {
        await trackActivityWrite(
          _table,
          afterKey: activityKey(GameEventGameObjectKey.fromEntity(retried)),
          write: () => laconic.table(_table).insert([
            prepareWriteJson(retried.toJson()),
          ]),
        );
        return;
      } catch (retryError) {
        if (MysqlErrorUtil.isDuplicateEntry(retryError)) {
          throw DuplicateKeyException('duplicate key in game_event_gameobject');
        }
        rethrow;
      }
    }
  }

  Future<void> updateGameEventGameObject(
    GameEventGameObjectKey originalKey,
    GameEventGameObjectEntity gameEventGameObject,
  ) async {
    await _beforeUpdate(originalKey, gameEventGameObject);
    final values = gameEventGameObject.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(
          GameEventGameObjectKey.fromEntity(gameEventGameObject),
        ),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in game_event_gameobject');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('game_event_gameobject record not found');
    }
  }

  Future<void> _beforeDestroy(GameEventGameObjectKey key) async {}

  Future<void> _beforeStore(
    GameEventGameObjectEntity gameEventGameObject,
  ) async {}

  Future<void> _beforeUpdate(
    GameEventGameObjectKey originalKey,
    GameEventGameObjectEntity gameEventGameObject,
  ) async {}

  Map<String, Object?> activityKey(GameEventGameObjectKey key) => {
    'eventEntry': key.eventEntry,
    'guid': key.guid,
  };

  QueryBuilder _whereKey(QueryBuilder builder, GameEventGameObjectKey key) {
    var query = builder;
    query = query.where('`eventEntry`', key.eventEntry);
    query = query.where('`guid`', key.guid);
    return query;
  }
}
