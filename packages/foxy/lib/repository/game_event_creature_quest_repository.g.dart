// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_event_creature_quest_repository.dart';

mixin _GameEventCreatureQuestRepositoryMixin on RepositoryMixin {
  String get _table => 'game_event_creature_quest';

  Future<GameEventCreatureQuestKey> copyGameEventCreatureQuest(
    GameEventCreatureQuestKey key,
  ) async {
    final source = await getGameEventCreatureQuest(key);
    if (source == null) {
      throw RecordNotFoundException(
        'game_event_creature_quest record not found',
      );
    }
    final blank = await createGameEventCreatureQuest(source.eventEntry);
    final copied = source.copyWith(
      eventEntry: blank.eventEntry,
      id: blank.id,
      quest: blank.quest,
    );
    await storeGameEventCreatureQuest(copied);
    return GameEventCreatureQuestKey.fromEntity(copied);
  }

  Future<int> countGameEventCreatureQuests(int eventEntry) async {
    return laconic.table(_table).where('`eventEntry`', eventEntry).count();
  }

  Future<GameEventCreatureQuestEntity> createGameEventCreatureQuest(
    int eventEntry,
  ) async {
    return GameEventCreatureQuestEntity(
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

  Future<void> destroyGameEventCreatureQuest(
    GameEventCreatureQuestKey key,
  ) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException(
        'game_event_creature_quest record not found',
      );
    }
  }

  Future<GameEventCreatureQuestEntity?> getGameEventCreatureQuest(
    GameEventCreatureQuestKey key,
  ) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return GameEventCreatureQuestEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefGameEventCreatureQuestEntity>>
  getBriefGameEventCreatureQuests(int eventEntry, {int page = 1}) async {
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
        .map((e) => BriefGameEventCreatureQuestEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<void> storeGameEventCreatureQuest(
    GameEventCreatureQuestEntity gameEventCreatureQuest,
  ) async {
    await _beforeStore(gameEventCreatureQuest);
    final json = prepareWriteJson(gameEventCreatureQuest.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(
          GameEventCreatureQuestKey.fromEntity(gameEventCreatureQuest),
        ),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      throw DuplicateKeyException('duplicate key in game_event_creature_quest');
    }
  }

  Future<void> updateGameEventCreatureQuest(
    GameEventCreatureQuestKey originalKey,
    GameEventCreatureQuestEntity gameEventCreatureQuest,
  ) async {
    await _beforeUpdate(originalKey, gameEventCreatureQuest);
    final values = gameEventCreatureQuest.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(
          GameEventCreatureQuestKey.fromEntity(gameEventCreatureQuest),
        ),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException(
          'duplicate key in game_event_creature_quest',
        );
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException(
        'game_event_creature_quest record not found',
      );
    }
  }

  Future<void> _beforeDestroy(GameEventCreatureQuestKey key) async {}

  Future<void> _beforeStore(
    GameEventCreatureQuestEntity gameEventCreatureQuest,
  ) async {}

  Future<void> _beforeUpdate(
    GameEventCreatureQuestKey originalKey,
    GameEventCreatureQuestEntity gameEventCreatureQuest,
  ) async {}

  Map<String, Object?> activityKey(GameEventCreatureQuestKey key) => {
    'eventEntry': key.eventEntry,
    'id': key.id,
    'quest': key.quest,
  };

  QueryBuilder _whereKey(QueryBuilder builder, GameEventCreatureQuestKey key) {
    var query = builder;
    query = query.where('`eventEntry`', key.eventEntry);
    query = query.where('`id`', key.id);
    query = query.where('`quest`', key.quest);
    return query;
  }
}
