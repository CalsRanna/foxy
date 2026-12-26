// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'spell_duration_repository.dart';

final class SpellDurationFilter {
  final int id;

  const SpellDurationFilter({this.id = 0});

  factory SpellDurationFilter.fromJson(Map<String, dynamic> json) {
    return SpellDurationFilter(id: (json['id'] as num?)?.toInt() ?? 0);
  }

  SpellDurationFilter copyWith({int? id}) {
    return SpellDurationFilter(id: id ?? this.id);
  }

  Map<String, dynamic> toJson() {
    return {'id': id};
  }
}

mixin _SpellDurationRepositoryMixin on RepositoryMixin {
  String get _table => 'foxy.dbc_spell_duration';

  Future<void> destroySpellDuration(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('foxy.dbc_spell_duration record not found');
    }
  }

  Future<SpellDurationEntity?> getSpellDuration(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return SpellDurationEntity.fromJson(results.first.toMap());
  }

  Future<int> storeSpellDuration(SpellDurationEntity spellDuration) async {
    _validatePrimaryKey(spellDuration);
    await _beforeStore(spellDuration);
    final json = prepareWriteJson(spellDuration.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(spellDuration.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = spellDuration.copyWith(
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
            'duplicate key in foxy.dbc_spell_duration',
          );
        }
        rethrow;
      }
    }
    return spellDuration.id;
  }

  Future<void> updateSpellDuration(
    int originalKey,
    SpellDurationEntity spellDuration,
  ) async {
    _validatePrimaryKey(spellDuration);
    await _beforeUpdate(originalKey, spellDuration);
    final values = spellDuration.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(spellDuration.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in foxy.dbc_spell_duration');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('foxy.dbc_spell_duration record not found');
    }
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(SpellDurationEntity spellDuration) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    SpellDurationEntity spellDuration,
  ) async {}

  void _validatePrimaryKey(SpellDurationEntity spellDuration) {
    if (spellDuration.id <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'ID': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`ID`', key);
  }
}
