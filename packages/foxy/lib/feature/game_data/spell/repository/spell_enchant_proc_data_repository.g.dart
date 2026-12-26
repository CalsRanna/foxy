// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'spell_enchant_proc_data_repository.dart';

mixin _SpellEnchantProcDataRepositoryMixin on RepositoryMixin {
  String get _table => 'spell_enchant_proc_data';

  Future<void> destroySpellEnchantProcData(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('spell_enchant_proc_data record not found');
    }
  }

  Future<SpellEnchantProcDataEntity?> getSpellEnchantProcData(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return SpellEnchantProcDataEntity.fromJson(results.first.toMap());
  }

  Future<int> storeSpellEnchantProcData(
    SpellEnchantProcDataEntity spellEnchantProcData,
  ) async {
    _validatePrimaryKey(spellEnchantProcData);
    await _beforeStore(spellEnchantProcData);
    final json = prepareWriteJson(spellEnchantProcData.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(spellEnchantProcData.entry),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      throw DuplicateKeyException('duplicate key in spell_enchant_proc_data');
    }
    return spellEnchantProcData.entry;
  }

  Future<void> updateSpellEnchantProcData(
    int originalKey,
    SpellEnchantProcDataEntity spellEnchantProcData,
  ) async {
    _validatePrimaryKey(spellEnchantProcData);
    await _beforeUpdate(originalKey, spellEnchantProcData);
    final values = spellEnchantProcData.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(spellEnchantProcData.entry),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in spell_enchant_proc_data');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('spell_enchant_proc_data record not found');
    }
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(
    SpellEnchantProcDataEntity spellEnchantProcData,
  ) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    SpellEnchantProcDataEntity spellEnchantProcData,
  ) async {}

  void _validatePrimaryKey(SpellEnchantProcDataEntity spellEnchantProcData) {
    if (spellEnchantProcData.entry <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'entry': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`entry`', key);
  }
}
