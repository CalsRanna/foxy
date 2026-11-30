// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_event_seasonal_quest_relation_repository.dart';

mixin _GameEventSeasonalQuestRelationRepositoryMixin on RepositoryMixin {
  String get _table => 'game_event_seasonal_questrelation';

  Future<GameEventSeasonalQuestRelationKey> copyGameEventSeasonalQuestRelation(
    GameEventSeasonalQuestRelationKey key,
  ) async {
    final source = await getGameEventSeasonalQuestRelation(key);
    if (source == null) {
      throw RecordNotFoundException(
        'game_event_seasonal_questrelation record not found',
      );
    }
    final blank = await createGameEventSeasonalQuestRelation(source.eventEntry);
    final copied = source.copyWith(
      questId: blank.questId,
      eventEntry: blank.eventEntry,
    );
    await storeGameEventSeasonalQuestRelation(copied);
    return GameEventSeasonalQuestRelationKey.fromEntity(copied);
  }

  Future<int> countGameEventSeasonalQuestRelations(int eventEntry) async {
    return laconic.table(_table).where('`eventEntry`', eventEntry).count();
  }

  Future<GameEventSeasonalQuestRelationEntity>
  createGameEventSeasonalQuestRelation(int eventEntry) async {
    return GameEventSeasonalQuestRelationEntity(
      eventEntry: eventEntry,
      questId: await nextMaxPlusOne(
        _table,
        '`questId`',
        where: {'`eventEntry`': eventEntry},
      ),
    );
  }

  Future<void> destroyGameEventSeasonalQuestRelation(
    GameEventSeasonalQuestRelationKey key,
  ) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException(
        'game_event_seasonal_questrelation record not found',
      );
    }
  }

  Future<GameEventSeasonalQuestRelationEntity?>
  getGameEventSeasonalQuestRelation(
    GameEventSeasonalQuestRelationKey key,
  ) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return GameEventSeasonalQuestRelationEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefGameEventSeasonalQuestRelationEntity>>
  getBriefGameEventSeasonalQuestRelations(
    int eventEntry, {
    int page = 1,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select(['`questId`', '`eventEntry`']);
    builder = builder.where('`eventEntry`', eventEntry);
    builder = builder.orderBy('`questId`').orderBy('`eventEntry`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results
        .map(
          (e) => BriefGameEventSeasonalQuestRelationEntity.fromJson(e.toMap()),
        )
        .toList();
  }

  Future<void> storeGameEventSeasonalQuestRelation(
    GameEventSeasonalQuestRelationEntity gameEventSeasonalQuestRelation,
  ) async {
    await _beforeStore(gameEventSeasonalQuestRelation);
    final json = prepareWriteJson(gameEventSeasonalQuestRelation.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(
          GameEventSeasonalQuestRelationKey.fromEntity(
            gameEventSeasonalQuestRelation,
          ),
        ),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = gameEventSeasonalQuestRelation.copyWith(
        questId: await nextMaxPlusOne(
          _table,
          '`questId`',
          where: {'`eventEntry`': gameEventSeasonalQuestRelation.eventEntry},
        ),
      );
      try {
        await trackActivityWrite(
          _table,
          afterKey: activityKey(
            GameEventSeasonalQuestRelationKey.fromEntity(retried),
          ),
          write: () => laconic.table(_table).insert([
            prepareWriteJson(retried.toJson()),
          ]),
        );
        return;
      } catch (retryError) {
        if (MysqlErrorUtil.isDuplicateEntry(retryError)) {
          throw DuplicateKeyException(
            'duplicate key in game_event_seasonal_questrelation',
          );
        }
        rethrow;
      }
    }
  }

  Future<void> updateGameEventSeasonalQuestRelation(
    GameEventSeasonalQuestRelationKey originalKey,
    GameEventSeasonalQuestRelationEntity gameEventSeasonalQuestRelation,
  ) async {
    await _beforeUpdate(originalKey, gameEventSeasonalQuestRelation);
    final values = gameEventSeasonalQuestRelation.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(
          GameEventSeasonalQuestRelationKey.fromEntity(
            gameEventSeasonalQuestRelation,
          ),
        ),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException(
          'duplicate key in game_event_seasonal_questrelation',
        );
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException(
        'game_event_seasonal_questrelation record not found',
      );
    }
  }

  Future<void> _beforeDestroy(GameEventSeasonalQuestRelationKey key) async {}

  Future<void> _beforeStore(
    GameEventSeasonalQuestRelationEntity gameEventSeasonalQuestRelation,
  ) async {}

  Future<void> _beforeUpdate(
    GameEventSeasonalQuestRelationKey originalKey,
    GameEventSeasonalQuestRelationEntity gameEventSeasonalQuestRelation,
  ) async {}

  Map<String, Object?> activityKey(GameEventSeasonalQuestRelationKey key) => {
    'questId': key.questId,
    'eventEntry': key.eventEntry,
  };

  QueryBuilder _whereKey(
    QueryBuilder builder,
    GameEventSeasonalQuestRelationKey key,
  ) {
    var query = builder;
    query = query.where('`questId`', key.questId);
    query = query.where('`eventEntry`', key.eventEntry);
    return query;
  }
}
