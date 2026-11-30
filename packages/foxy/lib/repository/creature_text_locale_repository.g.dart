// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'creature_text_locale_repository.dart';

mixin _CreatureTextLocaleRepositoryMixin on RepositoryMixin {
  String get _table => 'creature_text_locale';

  Future<void> destroyCreatureTextLocale(CreatureTextLocaleKey key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('creature_text_locale record not found');
    }
  }

  Future<CreatureTextLocaleEntity?> getCreatureTextLocale(
    CreatureTextLocaleKey key,
  ) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return CreatureTextLocaleEntity.fromJson(results.first.toMap());
  }

  Future<void> storeCreatureTextLocale(
    CreatureTextLocaleEntity creatureTextLocale,
  ) async {
    await _beforeStore(creatureTextLocale);
    final json = prepareWriteJson(creatureTextLocale.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(
          CreatureTextLocaleKey.fromEntity(creatureTextLocale),
        ),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      throw DuplicateKeyException('duplicate key in creature_text_locale');
    }
  }

  Future<void> updateCreatureTextLocale(
    CreatureTextLocaleKey originalKey,
    CreatureTextLocaleEntity creatureTextLocale,
  ) async {
    await _beforeUpdate(originalKey, creatureTextLocale);
    final values = creatureTextLocale.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(
          CreatureTextLocaleKey.fromEntity(creatureTextLocale),
        ),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in creature_text_locale');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('creature_text_locale record not found');
    }
  }

  Future<void> _beforeDestroy(CreatureTextLocaleKey key) async {}

  Future<void> _beforeStore(
    CreatureTextLocaleEntity creatureTextLocale,
  ) async {}

  Future<void> _beforeUpdate(
    CreatureTextLocaleKey originalKey,
    CreatureTextLocaleEntity creatureTextLocale,
  ) async {}

  Map<String, Object?> activityKey(CreatureTextLocaleKey key) => {
    'CreatureID': key.creatureId,
    'GroupID': key.groupId,
    'ID': key.id,
    'Locale': key.locale,
  };

  QueryBuilder _whereKey(QueryBuilder builder, CreatureTextLocaleKey key) {
    var query = builder;
    query = query.where('`CreatureID`', key.creatureId);
    query = query.where('`GroupID`', key.groupId);
    query = query.where('`ID`', key.id);
    query = query.where('`Locale`', key.locale);
    return query;
  }
}
