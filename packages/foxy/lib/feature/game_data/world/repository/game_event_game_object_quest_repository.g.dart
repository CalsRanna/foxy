// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_event_game_object_quest_repository.dart';

mixin _GameEventGameObjectQuestRepositoryMixin on RepositoryMixin {
  String get _table => 'game_event_gameobject_quest';

  Future<GameEventGameObjectQuestKey> copyGameEventGameObjectQuest(
    GameEventGameObjectQuestKey key,
  ) async {
    final source = await getGameEventGameObjectQuest(key);
    if (source == null) {
      throw RecordNotFoundException(
        'game_event_gameobject_quest record not found',
      );
    }
    final blank = await createGameEventGameObjectQuest(source.eventEntry);
    final copied = source.copyWith(
      eventEntry: blank.eventEntry,
      id: blank.id,
      quest: blank.quest,
    );
    await storeGameEventGameObjectQuest(copied);
    return GameEventGameObjectQuestKey.fromEntity(copied);
  }

  Future<int> countGameEventGameObjectQuests(int eventEntry) async {
    return laconic.table(_table).where('`eventEntry`', eventEntry).count();
  }

  Future<GameEventGameObjectQuestEntity> createGameEventGameObjectQuest(
    int eventEntry,
  ) async {
    return GameEventGameObjectQuestEntity(
      eventEntry: eventEntry,
      id: await nextMaxPlusOne(
        _table,
        '`id`',
        where: {'`eventEntry`': eventEntry},
      ),
      quest: await nextMaxPlusOne(
        _table,
        '`quest`',
        where: {'`eventEntry`': eventEntry},
      ),
    );
  }

  Future<void> destroyGameEventGameObjectQuest(
    GameEventGameObjectQuestKey key,
  ) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException(
        'game_event_gameobject_quest record not found',
      );
    }
  }

  Future<GameEventGameObjectQuestEntity?> getGameEventGameObjectQuest(
    GameEventGameObjectQuestKey key,
  ) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return GameEventGameObjectQuestEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefGameEventGameObjectQuestEntity>>
  getBriefGameEventGameObjectQuests(int eventEntry, {int page = 1}) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select([
      '`eventEntry`',
      '`id`',
      '`quest`',
    ]);
    builder = builder.where('`eventEntry`', eventEntry);
    builder = builder
        .orderBy('`eventEntry`')
        .orderBy('`id`')
        .orderBy('`quest`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results
        .map((e) => BriefGameEventGameObjectQuestEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<void> storeGameEventGameObjectQuest(
    GameEventGameObjectQuestEntity gameEventGameObjectQuest,
  ) async {
    await _beforeStore(gameEventGameObjectQuest);
    final json = prepareWriteJson(gameEventGameObjectQuest.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(
          GameEventGameObjectQuestKey.fromEntity(gameEventGameObjectQuest),
        ),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      throw DuplicateKeyException(
        'duplicate key in game_event_gameobject_quest',
      );
    }
  }

  Future<void> updateGameEventGameObjectQuest(
    GameEventGameObjectQuestKey originalKey,
    GameEventGameObjectQuestEntity gameEventGameObjectQuest,
  ) async {
    await _beforeUpdate(originalKey, gameEventGameObjectQuest);
    final values = gameEventGameObjectQuest.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(
          GameEventGameObjectQuestKey.fromEntity(gameEventGameObjectQuest),
        ),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException(
          'duplicate key in game_event_gameobject_quest',
        );
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException(
        'game_event_gameobject_quest record not found',
      );
    }
  }

  Future<void> _beforeDestroy(GameEventGameObjectQuestKey key) async {}

  Future<void> _beforeStore(
    GameEventGameObjectQuestEntity gameEventGameObjectQuest,
  ) async {}

  Future<void> _beforeUpdate(
    GameEventGameObjectQuestKey originalKey,
    GameEventGameObjectQuestEntity gameEventGameObjectQuest,
  ) async {}

  Map<String, Object?> activityKey(GameEventGameObjectQuestKey key) => {
    'eventEntry': key.eventEntry,
    'id': key.id,
    'quest': key.quest,
  };

  QueryBuilder _whereKey(
    QueryBuilder builder,
    GameEventGameObjectQuestKey key,
  ) {
    var query = builder;
    query = query.where('`eventEntry`', key.eventEntry);
    query = query.where('`id`', key.id);
    query = query.where('`quest`', key.quest);
    return query;
  }
}
