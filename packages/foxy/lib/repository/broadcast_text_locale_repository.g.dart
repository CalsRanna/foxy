// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'broadcast_text_locale_repository.dart';

mixin _BroadcastTextLocaleRepositoryMixin on RepositoryMixin {
  String get _table => 'broadcast_text_locale';

  Future<void> destroyBroadcastTextLocale(BroadcastTextLocaleKey key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('broadcast_text_locale record not found');
    }
  }

  Future<BroadcastTextLocaleEntity?> getBroadcastTextLocale(
    BroadcastTextLocaleKey key,
  ) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return BroadcastTextLocaleEntity.fromJson(results.first.toMap());
  }

  Future<void> storeBroadcastTextLocale(
    BroadcastTextLocaleEntity broadcastTextLocale,
  ) async {
    await _beforeStore(broadcastTextLocale);
    final json = prepareWriteJson(broadcastTextLocale.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(
          BroadcastTextLocaleKey.fromEntity(broadcastTextLocale),
        ),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = broadcastTextLocale.copyWith(
        id: await nextMaxPlusOne(_table, '`ID`'),
      );
      try {
        await trackActivityWrite(
          _table,
          afterKey: activityKey(BroadcastTextLocaleKey.fromEntity(retried)),
          write: () => laconic.table(_table).insert([
            prepareWriteJson(retried.toJson()),
          ]),
        );
        return;
      } catch (retryError) {
        if (MysqlErrorUtil.isDuplicateEntry(retryError)) {
          throw DuplicateKeyException('duplicate key in broadcast_text_locale');
        }
        rethrow;
      }
    }
  }

  Future<void> updateBroadcastTextLocale(
    BroadcastTextLocaleKey originalKey,
    BroadcastTextLocaleEntity broadcastTextLocale,
  ) async {
    await _beforeUpdate(originalKey, broadcastTextLocale);
    final values = broadcastTextLocale.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(
          BroadcastTextLocaleKey.fromEntity(broadcastTextLocale),
        ),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in broadcast_text_locale');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('broadcast_text_locale record not found');
    }
  }

  Future<void> _beforeDestroy(BroadcastTextLocaleKey key) async {}

  Future<void> _beforeStore(
    BroadcastTextLocaleEntity broadcastTextLocale,
  ) async {}

  Future<void> _beforeUpdate(
    BroadcastTextLocaleKey originalKey,
    BroadcastTextLocaleEntity broadcastTextLocale,
  ) async {}

  Map<String, Object?> activityKey(BroadcastTextLocaleKey key) => {
    'ID': key.id,
    'locale': key.locale,
  };

  QueryBuilder _whereKey(QueryBuilder builder, BroadcastTextLocaleKey key) {
    var query = builder;
    query = query.where('`ID`', key.id);
    query = query.where('`locale`', key.locale);
    return query;
  }
}
