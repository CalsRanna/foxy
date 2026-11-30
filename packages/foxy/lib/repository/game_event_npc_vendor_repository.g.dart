// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_event_npc_vendor_repository.dart';

mixin _GameEventNpcVendorRepositoryMixin on RepositoryMixin {
  String get _table => 'game_event_npc_vendor';

  Future<GameEventNpcVendorKey> copyGameEventNpcVendor(
    GameEventNpcVendorKey key,
  ) async {
    final source = await getGameEventNpcVendor(key);
    if (source == null) {
      throw RecordNotFoundException('game_event_npc_vendor record not found');
    }
    final blank = await createGameEventNpcVendor(source.eventEntry);
    final copied = source.copyWith(
      eventEntry: blank.eventEntry,
      guid: blank.guid,
      item: blank.item,
    );
    await storeGameEventNpcVendor(copied);
    return GameEventNpcVendorKey.fromEntity(copied);
  }

  Future<int> countGameEventNpcVendors(int eventEntry) async {
    return laconic.table(_table).where('`eventEntry`', eventEntry).count();
  }

  Future<GameEventNpcVendorEntity> createGameEventNpcVendor(
    int eventEntry,
  ) async {
    return GameEventNpcVendorEntity(
      eventEntry: eventEntry,
      guid: await nextMaxPlusOne(
        _table,
        '`guid`',
        where: {'`eventEntry`': eventEntry},
      ),
      item: await nextMaxPlusOne(
        _table,
        '`item`',
        where: {'`eventEntry`': eventEntry},
      ),
    );
  }

  Future<void> destroyGameEventNpcVendor(GameEventNpcVendorKey key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('game_event_npc_vendor record not found');
    }
  }

  Future<GameEventNpcVendorEntity?> getGameEventNpcVendor(
    GameEventNpcVendorKey key,
  ) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return GameEventNpcVendorEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefGameEventNpcVendorEntity>> getBriefGameEventNpcVendors(
    int eventEntry, {
    int page = 1,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select([
      '`eventEntry`',
      '`guid`',
      '`slot`',
      '`item`',
      '`maxcount`',
      '`incrtime`',
      '`ExtendedCost`',
    ]);
    builder = builder.where('`eventEntry`', eventEntry);
    builder = builder
        .orderBy('`eventEntry`')
        .orderBy('`guid`')
        .orderBy('`item`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results
        .map((e) => BriefGameEventNpcVendorEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<void> storeGameEventNpcVendor(
    GameEventNpcVendorEntity gameEventNpcVendor,
  ) async {
    await _beforeStore(gameEventNpcVendor);
    final json = prepareWriteJson(gameEventNpcVendor.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(
          GameEventNpcVendorKey.fromEntity(gameEventNpcVendor),
        ),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      throw DuplicateKeyException('duplicate key in game_event_npc_vendor');
    }
  }

  Future<void> updateGameEventNpcVendor(
    GameEventNpcVendorKey originalKey,
    GameEventNpcVendorEntity gameEventNpcVendor,
  ) async {
    await _beforeUpdate(originalKey, gameEventNpcVendor);
    final values = gameEventNpcVendor.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(
          GameEventNpcVendorKey.fromEntity(gameEventNpcVendor),
        ),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in game_event_npc_vendor');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('game_event_npc_vendor record not found');
    }
  }

  Future<void> _beforeDestroy(GameEventNpcVendorKey key) async {}

  Future<void> _beforeStore(
    GameEventNpcVendorEntity gameEventNpcVendor,
  ) async {}

  Future<void> _beforeUpdate(
    GameEventNpcVendorKey originalKey,
    GameEventNpcVendorEntity gameEventNpcVendor,
  ) async {}

  Map<String, Object?> activityKey(GameEventNpcVendorKey key) => {
    'eventEntry': key.eventEntry,
    'guid': key.guid,
    'item': key.item,
  };

  QueryBuilder _whereKey(QueryBuilder builder, GameEventNpcVendorKey key) {
    var query = builder;
    query = query.where('`eventEntry`', key.eventEntry);
    query = query.where('`guid`', key.guid);
    query = query.where('`item`', key.item);
    return query;
  }
}
