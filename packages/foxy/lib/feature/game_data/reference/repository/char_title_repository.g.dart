// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'char_title_repository.dart';

final class CharTitleFilter {
  final int id;
  final String name;

  const CharTitleFilter({this.id = 0, this.name = ''});

  factory CharTitleFilter.fromJson(Map<String, dynamic> json) {
    return CharTitleFilter(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['name']?.toString() ?? '',
    );
  }

  CharTitleFilter copyWith({int? id, String? name}) {
    return CharTitleFilter(id: id ?? this.id, name: name ?? this.name);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name};
  }
}

mixin _CharTitleRepositoryMixin on RepositoryMixin, DbcLocaleRepositoryMixin {
  String get _table => 'foxy.dbc_char_titles';

  Future<void> destroyCharTitle(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('foxy.dbc_char_titles record not found');
    }
  }

  Future<CharTitleEntity?> getCharTitle(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return CharTitleEntity.fromJson(results.first.toMap());
  }

  Future<List<DbcLocaleFieldValue>> getCharTitleLocales(
    int id,
    DbcLocaleFieldDefinition field,
  ) => loadDbcLocaleField(id, field);

  Future<int> storeCharTitle(CharTitleEntity charTitle) async {
    _validatePrimaryKey(charTitle);
    await _beforeStore(charTitle);
    final json = prepareWriteJson(charTitle.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(charTitle.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = charTitle.copyWith(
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
          throw DuplicateKeyException('duplicate key in foxy.dbc_char_titles');
        }
        rethrow;
      }
    }
    return charTitle.id;
  }

  Future<void> updateCharTitle(
    int originalKey,
    CharTitleEntity charTitle,
  ) async {
    _validatePrimaryKey(charTitle);
    await _beforeUpdate(originalKey, charTitle);
    final values = charTitle.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(charTitle.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in foxy.dbc_char_titles');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('foxy.dbc_char_titles record not found');
    }
  }

  Future<void> updateCharTitleLocales(
    int id,
    DbcLocaleFieldDefinition field,
    List<DbcLocaleFieldValue> locales,
  ) => updateDbcLocaleField(id, field, locales);

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(CharTitleEntity charTitle) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    CharTitleEntity charTitle,
  ) async {}

  void _validatePrimaryKey(CharTitleEntity charTitle) {
    if (charTitle.id <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'ID': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`ID`', key);
  }
}
