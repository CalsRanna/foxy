// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'spell_proc_repository.dart';

mixin _SpellProcRepositoryMixin on RepositoryMixin {
  String get _table => 'spell_proc';

  Future<void> destroySpellProc(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('spell_proc record not found');
    }
  }

  Future<SpellProcEntity?> getSpellProc(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return SpellProcEntity.fromJson(results.first.toMap());
  }

  Future<int> storeSpellProc(SpellProcEntity spellProc) async {
    if (spellProc.spellId <= 0) {
      throw InvalidPrimaryKeyException(
        'primary key must be assigned before store',
      );
    }
    await _beforeStore(spellProc);
    final json = prepareWriteJson(spellProc.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(spellProc.spellId),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = spellProc.copyWith(
        spellId: await nextMaxPlusOne(_table, '`SpellId`'),
      );
      try {
        await trackActivityWrite(
          _table,
          afterKey: activityKey(retried.spellId),
          write: () => laconic.table(_table).insert([
            prepareWriteJson(retried.toJson()),
          ]),
        );
        return retried.spellId;
      } catch (retryError) {
        if (MysqlErrorUtil.isDuplicateEntry(retryError)) {
          throw DuplicateKeyException('duplicate key in spell_proc');
        }
        rethrow;
      }
    }
    return spellProc.spellId;
  }

  Future<void> updateSpellProc(
    int originalKey,
    SpellProcEntity spellProc,
  ) async {
    await _beforeUpdate(originalKey, spellProc);
    final values = spellProc.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(spellProc.spellId),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in spell_proc');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('spell_proc record not found');
    }
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(SpellProcEntity spellProc) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    SpellProcEntity spellProc,
  ) async {}

  Map<String, Object?> activityKey(int key) => {'SpellId': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`SpellId`', key);
  }
}
