// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'spell_range_repository.dart';

final class SpellRangeFilter {
  final int id;
  final String name;

  const SpellRangeFilter({this.id = 0, this.name = ''});

  factory SpellRangeFilter.fromJson(Map<String, dynamic> json) {
    return SpellRangeFilter(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['name']?.toString() ?? '',
    );
  }

  SpellRangeFilter copyWith({int? id, String? name}) {
    return SpellRangeFilter(id: id ?? this.id, name: name ?? this.name);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name};
  }
}

mixin _SpellRangeRepositoryMixin on RepositoryMixin, DbcLocaleRepositoryMixin {
  String get _table => 'foxy.dbc_spell_range';

  Future<void> destroySpellRange(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('foxy.dbc_spell_range record not found');
    }
  }

  Future<SpellRangeEntity?> getSpellRange(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return SpellRangeEntity.fromJson(results.first.toMap());
  }

  Future<List<DbcLocaleFieldValue>> getSpellRangeLocales(
    int id,
    DbcLocaleFieldDefinition field,
  ) => loadDbcLocaleField(id, field);

  Future<int> storeSpellRange(SpellRangeEntity spellRange) async {
    _validatePrimaryKey(spellRange);
    await _beforeStore(spellRange);
    final json = prepareWriteJson(spellRange.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(spellRange.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = spellRange.copyWith(
        id: await nextMaxPlusOne(_table, '`ID`'),
      );
      try {
        await trackActivityWrite(
          _table,
          afterKey: activityKey(retried.id),
          write: () => laconic.table(_table).insert([
            prepareWriteJson(retried.toJson()),
          ]),
        );
        return retried.id;
      } catch (retryError) {
        if (MysqlErrorUtil.isDuplicateEntry(retryError)) {
          throw DuplicateKeyException('duplicate key in foxy.dbc_spell_range');
        }
        rethrow;
      }
    }
    return spellRange.id;
  }

  Future<void> updateSpellRange(
    int originalKey,
    SpellRangeEntity spellRange,
  ) async {
    _validatePrimaryKey(spellRange);
    await _beforeUpdate(originalKey, spellRange);
    final values = spellRange.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(spellRange.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in foxy.dbc_spell_range');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('foxy.dbc_spell_range record not found');
    }
  }

  Future<void> updateSpellRangeLocales(
    int id,
    DbcLocaleFieldDefinition field,
    List<DbcLocaleFieldValue> locales,
  ) => updateDbcLocaleField(id, field, locales);

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(SpellRangeEntity spellRange) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    SpellRangeEntity spellRange,
  ) async {}

  void _validatePrimaryKey(SpellRangeEntity spellRange) {
    if (spellRange.id <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'ID': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`ID`', key);
  }
}
