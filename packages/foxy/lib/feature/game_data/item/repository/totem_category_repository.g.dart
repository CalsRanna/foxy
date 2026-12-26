// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'totem_category_repository.dart';

final class TotemCategoryFilter {
  final int id;
  final String name;

  const TotemCategoryFilter({this.id = 0, this.name = ''});

  factory TotemCategoryFilter.fromJson(Map<String, dynamic> json) {
    return TotemCategoryFilter(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['name']?.toString() ?? '',
    );
  }

  TotemCategoryFilter copyWith({int? id, String? name}) {
    return TotemCategoryFilter(id: id ?? this.id, name: name ?? this.name);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name};
  }
}

mixin _TotemCategoryRepositoryMixin
    on RepositoryMixin, DbcLocaleRepositoryMixin {
  String get _table => 'foxy.dbc_totem_category';

  Future<void> destroyTotemCategory(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('foxy.dbc_totem_category record not found');
    }
  }

  Future<TotemCategoryEntity?> getTotemCategory(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return TotemCategoryEntity.fromJson(results.first.toMap());
  }

  Future<List<DbcLocaleFieldValue>> getTotemCategoryLocales(
    int id,
    DbcLocaleFieldDefinition field,
  ) => loadDbcLocaleField(id, field);

  Future<int> storeTotemCategory(TotemCategoryEntity totemCategory) async {
    _validatePrimaryKey(totemCategory);
    await _beforeStore(totemCategory);
    final json = prepareWriteJson(totemCategory.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(totemCategory.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = totemCategory.copyWith(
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
            'duplicate key in foxy.dbc_totem_category',
          );
        }
        rethrow;
      }
    }
    return totemCategory.id;
  }

  Future<void> updateTotemCategory(
    int originalKey,
    TotemCategoryEntity totemCategory,
  ) async {
    _validatePrimaryKey(totemCategory);
    await _beforeUpdate(originalKey, totemCategory);
    final values = totemCategory.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(totemCategory.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in foxy.dbc_totem_category');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('foxy.dbc_totem_category record not found');
    }
  }

  Future<void> updateTotemCategoryLocales(
    int id,
    DbcLocaleFieldDefinition field,
    List<DbcLocaleFieldValue> locales,
  ) => updateDbcLocaleField(id, field, locales);

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(TotemCategoryEntity totemCategory) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    TotemCategoryEntity totemCategory,
  ) async {}

  void _validatePrimaryKey(TotemCategoryEntity totemCategory) {
    if (totemCategory.id <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'ID': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`ID`', key);
  }
}
