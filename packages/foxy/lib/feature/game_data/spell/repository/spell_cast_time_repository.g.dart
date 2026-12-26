// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'spell_cast_time_repository.dart';

final class SpellCastTimeFilter {
  final int id;

  const SpellCastTimeFilter({this.id = 0});

  factory SpellCastTimeFilter.fromJson(Map<String, dynamic> json) {
    return SpellCastTimeFilter(id: (json['id'] as num?)?.toInt() ?? 0);
  }

  SpellCastTimeFilter copyWith({int? id}) {
    return SpellCastTimeFilter(id: id ?? this.id);
  }

  Map<String, dynamic> toJson() {
    return {'id': id};
  }
}

mixin _SpellCastTimeRepositoryMixin on RepositoryMixin {
  String get _table => 'foxy.dbc_spell_cast_times';

  Future<void> destroySpellCastTime(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException(
        'foxy.dbc_spell_cast_times record not found',
      );
    }
  }

  Future<SpellCastTimeEntity?> getSpellCastTime(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return SpellCastTimeEntity.fromJson(results.first.toMap());
  }

  Future<int> storeSpellCastTime(SpellCastTimeEntity spellCastTime) async {
    _validatePrimaryKey(spellCastTime);
    await _beforeStore(spellCastTime);
    final json = prepareWriteJson(spellCastTime.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(spellCastTime.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = spellCastTime.copyWith(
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
          throw DuplicateKeyException(
            'duplicate key in foxy.dbc_spell_cast_times',
          );
        }
        rethrow;
      }
    }
    return spellCastTime.id;
  }

  Future<void> updateSpellCastTime(
    int originalKey,
    SpellCastTimeEntity spellCastTime,
  ) async {
    _validatePrimaryKey(spellCastTime);
    await _beforeUpdate(originalKey, spellCastTime);
    final values = spellCastTime.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(spellCastTime.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException(
          'duplicate key in foxy.dbc_spell_cast_times',
        );
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException(
        'foxy.dbc_spell_cast_times record not found',
      );
    }
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(SpellCastTimeEntity spellCastTime) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    SpellCastTimeEntity spellCastTime,
  ) async {}

  void _validatePrimaryKey(SpellCastTimeEntity spellCastTime) {
    if (spellCastTime.id <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'ID': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`ID`', key);
  }
}
