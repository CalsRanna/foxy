// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_event_repository.dart';

final class GameEventFilter {
  final String eventEntry;
  final String description;
  final String holiday;

  const GameEventFilter({
    this.eventEntry = '',
    this.description = '',
    this.holiday = '',
  });

  factory GameEventFilter.fromJson(Map<String, dynamic> json) {
    return GameEventFilter(
      eventEntry: json['eventEntry']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      holiday: json['holiday']?.toString() ?? '',
    );
  }

  GameEventFilter copyWith({
    String? eventEntry,
    String? description,
    String? holiday,
  }) {
    return GameEventFilter(
      eventEntry: eventEntry ?? this.eventEntry,
      description: description ?? this.description,
      holiday: holiday ?? this.holiday,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'eventEntry': eventEntry,
      'description': description,
      'holiday': holiday,
    };
  }
}

mixin _GameEventRepositoryMixin on RepositoryMixin {
  String get _table => 'game_event';

  Future<int> copyGameEvent(int key) async {
    final source = await getGameEvent(key);
    if (source == null) {
      throw RecordNotFoundException('game_event record not found');
    }
    final blank = await createGameEvent();
    final copied = source.copyWith(eventEntry: blank.eventEntry);
    return storeGameEvent(copied);
  }

  Future<int> countGameEvents({GameEventFilter? filter}) async {
    return _applyFilter(laconic.table(_table), filter).count();
  }

  Future<GameEventEntity> createGameEvent() async {
    return GameEventEntity(
      eventEntry: await nextMaxPlusOne(_table, '`eventEntry`'),
    );
  }

  Future<void> destroyGameEvent(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('game_event record not found');
    }
  }

  Future<GameEventEntity?> getGameEvent(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return GameEventEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefGameEventEntity>> getBriefGameEvents({
    int page = 1,
    GameEventFilter? filter,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select([
      '`eventEntry`',
      '`start_time`',
      '`end_time`',
      '`occurence`',
      '`length`',
      '`holiday`',
      '`description`',
      '`world_event`',
    ]);
    builder = _applyFilter(builder, filter);
    builder = builder.orderBy('`eventEntry`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results
        .map((e) => BriefGameEventEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<List<GameEventEntity>> getGameEvents() async {
    var builder = laconic.table(_table).orderBy('`eventEntry`');
    final results = await builder.get();
    return results.map((e) => GameEventEntity.fromJson(e.toMap())).toList();
  }

  Future<int> storeGameEvent(GameEventEntity gameEvent) async {
    if (gameEvent.eventEntry <= 0) {
      throw InvalidPrimaryKeyException(
        'primary key must be assigned before store',
      );
    }
    await _beforeStore(gameEvent);
    final json = prepareWriteJson(gameEvent.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(gameEvent.eventEntry),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = gameEvent.copyWith(
        eventEntry: await nextMaxPlusOne(_table, '`eventEntry`'),
      );
      try {
        await trackActivityWrite(
          _table,
          afterKey: activityKey(retried.eventEntry),
          write: () => laconic.table(_table).insert([
            prepareWriteJson(retried.toJson()),
          ]),
        );
        return retried.eventEntry;
      } catch (retryError) {
        if (MysqlErrorUtil.isDuplicateEntry(retryError)) {
          throw DuplicateKeyException('duplicate key in game_event');
        }
        rethrow;
      }
    }
    return gameEvent.eventEntry;
  }

  Future<void> updateGameEvent(
    int originalKey,
    GameEventEntity gameEvent,
  ) async {
    await _beforeUpdate(originalKey, gameEvent);
    final values = gameEvent.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(gameEvent.eventEntry),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in game_event');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('game_event record not found');
    }
  }

  QueryBuilder _applyFilter(QueryBuilder builder, GameEventFilter? filter) {
    if (filter == null) return builder;
    if (filter.eventEntry.isNotEmpty) {
      builder = builder.where(
        '`eventEntry`',
        '%${ParseUtil.escapeLike(filter.eventEntry)}%',
        comparator: 'like',
      );
    }
    if (filter.description.isNotEmpty) {
      builder = builder.where(
        '`description`',
        '%${ParseUtil.escapeLike(filter.description)}%',
        comparator: 'like',
      );
    }
    if (filter.holiday.isNotEmpty) {
      builder = builder.where(
        '`holiday`',
        '%${ParseUtil.escapeLike(filter.holiday)}%',
        comparator: 'like',
      );
    }
    return builder;
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(GameEventEntity gameEvent) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    GameEventEntity gameEvent,
  ) async {}

  Map<String, Object?> activityKey(int key) => {'eventEntry': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`eventEntry`', key);
  }
}
