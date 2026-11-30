// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_event_prerequisite_repository.dart';

mixin _GameEventPrerequisiteRepositoryMixin on RepositoryMixin {
  String get _table => 'game_event_prerequisite';

  Future<GameEventPrerequisiteKey> copyGameEventPrerequisite(
    GameEventPrerequisiteKey key,
  ) async {
    final source = await getGameEventPrerequisite(key);
    if (source == null) {
      throw RecordNotFoundException('game_event_prerequisite record not found');
    }
    final blank = await createGameEventPrerequisite(source.eventEntry);
    final copied = source.copyWith(
      eventEntry: blank.eventEntry,
      prerequisiteEvent: blank.prerequisiteEvent,
    );
    await storeGameEventPrerequisite(copied);
    return GameEventPrerequisiteKey.fromEntity(copied);
  }

  Future<int> countGameEventPrerequisites(int eventEntry) async {
    return laconic.table(_table).where('`eventEntry`', eventEntry).count();
  }

  Future<GameEventPrerequisiteEntity> createGameEventPrerequisite(
    int eventEntry,
  ) async {
    return GameEventPrerequisiteEntity(
      eventEntry: eventEntry,
      prerequisiteEvent: await nextMaxPlusOne(
        _table,
        '`prerequisite_event`',
        where: {'`eventEntry`': eventEntry},
      ),
    );
  }

  Future<void> destroyGameEventPrerequisite(
    GameEventPrerequisiteKey key,
  ) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('game_event_prerequisite record not found');
    }
  }

  Future<GameEventPrerequisiteEntity?> getGameEventPrerequisite(
    GameEventPrerequisiteKey key,
  ) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return GameEventPrerequisiteEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefGameEventPrerequisiteEntity>> getBriefGameEventPrerequisites(
    int eventEntry, {
    int page = 1,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select([
      '`eventEntry`',
      '`prerequisite_event`',
    ]);
    builder = builder.where('`eventEntry`', eventEntry);
    builder = builder.orderBy('`eventEntry`').orderBy('`prerequisite_event`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results
        .map((e) => BriefGameEventPrerequisiteEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<void> storeGameEventPrerequisite(
    GameEventPrerequisiteEntity gameEventPrerequisite,
  ) async {
    await _beforeStore(gameEventPrerequisite);
    final json = prepareWriteJson(gameEventPrerequisite.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(
          GameEventPrerequisiteKey.fromEntity(gameEventPrerequisite),
        ),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = gameEventPrerequisite.copyWith(
        prerequisiteEvent: await nextMaxPlusOne(
          _table,
          '`prerequisite_event`',
          where: {'`eventEntry`': gameEventPrerequisite.eventEntry},
        ),
      );
      try {
        await trackActivityWrite(
          _table,
          afterKey: activityKey(GameEventPrerequisiteKey.fromEntity(retried)),
          write: () => laconic.table(_table).insert([
            prepareWriteJson(retried.toJson()),
          ]),
        );
        return;
      } catch (retryError) {
        if (MysqlErrorUtil.isDuplicateEntry(retryError)) {
          throw DuplicateKeyException(
            'duplicate key in game_event_prerequisite',
          );
        }
        rethrow;
      }
    }
  }

  Future<void> updateGameEventPrerequisite(
    GameEventPrerequisiteKey originalKey,
    GameEventPrerequisiteEntity gameEventPrerequisite,
  ) async {
    await _beforeUpdate(originalKey, gameEventPrerequisite);
    final values = gameEventPrerequisite.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(
          GameEventPrerequisiteKey.fromEntity(gameEventPrerequisite),
        ),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in game_event_prerequisite');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('game_event_prerequisite record not found');
    }
  }

  Future<void> _beforeDestroy(GameEventPrerequisiteKey key) async {}

  Future<void> _beforeStore(
    GameEventPrerequisiteEntity gameEventPrerequisite,
  ) async {}

  Future<void> _beforeUpdate(
    GameEventPrerequisiteKey originalKey,
    GameEventPrerequisiteEntity gameEventPrerequisite,
  ) async {}

  Map<String, Object?> activityKey(GameEventPrerequisiteKey key) => {
    'eventEntry': key.eventEntry,
    'prerequisite_event': key.prerequisiteEvent,
  };

  QueryBuilder _whereKey(QueryBuilder builder, GameEventPrerequisiteKey key) {
    var query = builder;
    query = query.where('`eventEntry`', key.eventEntry);
    query = query.where('`prerequisite_event`', key.prerequisiteEvent);
    return query;
  }
}
