// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'spell_icon_repository.dart';

final class SpellIconFilter {
  final int id;
  final String name;

  const SpellIconFilter({this.id = 0, this.name = ''});

  factory SpellIconFilter.fromJson(Map<String, dynamic> json) {
    return SpellIconFilter(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['name']?.toString() ?? '',
    );
  }

  SpellIconFilter copyWith({int? id, String? name}) {
    return SpellIconFilter(id: id ?? this.id, name: name ?? this.name);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name};
  }
}

mixin _SpellIconRepositoryMixin on RepositoryMixin {
  String get _table => 'foxy.dbc_spell_icon';

  Future<void> destroySpellIcon(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('foxy.dbc_spell_icon record not found');
    }
  }

  Future<SpellIconEntity?> getSpellIcon(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return SpellIconEntity.fromJson(results.first.toMap());
  }

  Future<int> storeSpellIcon(SpellIconEntity spellIcon) async {
    _validatePrimaryKey(spellIcon);
    await _beforeStore(spellIcon);
    final json = prepareWriteJson(spellIcon.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(spellIcon.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = spellIcon.copyWith(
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
          throw DuplicateKeyException('duplicate key in foxy.dbc_spell_icon');
        }
        rethrow;
      }
    }
    return spellIcon.id;
  }

  Future<void> updateSpellIcon(
    int originalKey,
    SpellIconEntity spellIcon,
  ) async {
    _validatePrimaryKey(spellIcon);
    await _beforeUpdate(originalKey, spellIcon);
    final values = spellIcon.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(spellIcon.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in foxy.dbc_spell_icon');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('foxy.dbc_spell_icon record not found');
    }
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(SpellIconEntity spellIcon) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    SpellIconEntity spellIcon,
  ) async {}

  void _validatePrimaryKey(SpellIconEntity spellIcon) {
    if (spellIcon.id <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'ID': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`ID`', key);
  }
}
