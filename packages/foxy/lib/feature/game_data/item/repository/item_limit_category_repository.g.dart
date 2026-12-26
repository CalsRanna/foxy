// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_limit_category_repository.dart';

final class ItemLimitCategoryFilter {
  final int id;
  final String name;

  const ItemLimitCategoryFilter({this.id = 0, this.name = ''});

  factory ItemLimitCategoryFilter.fromJson(Map<String, dynamic> json) {
    return ItemLimitCategoryFilter(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['name']?.toString() ?? '',
    );
  }

  ItemLimitCategoryFilter copyWith({int? id, String? name}) {
    return ItemLimitCategoryFilter(id: id ?? this.id, name: name ?? this.name);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name};
  }
}

mixin _ItemLimitCategoryRepositoryMixin
    on RepositoryMixin, DbcLocaleRepositoryMixin {
  String get _table => 'foxy.dbc_item_limit_category';

  Future<void> destroyItemLimitCategory(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException(
        'foxy.dbc_item_limit_category record not found',
      );
    }
  }

  Future<ItemLimitCategoryEntity?> getItemLimitCategory(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return ItemLimitCategoryEntity.fromJson(results.first.toMap());
  }

  Future<List<DbcLocaleFieldValue>> getItemLimitCategoryLocales(
    int id,
    DbcLocaleFieldDefinition field,
  ) => loadDbcLocaleField(id, field);

  Future<int> storeItemLimitCategory(
    ItemLimitCategoryEntity itemLimitCategory,
  ) async {
    _validatePrimaryKey(itemLimitCategory);
    await _beforeStore(itemLimitCategory);
    final json = prepareWriteJson(itemLimitCategory.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(itemLimitCategory.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = itemLimitCategory.copyWith(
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
            'duplicate key in foxy.dbc_item_limit_category',
          );
        }
        rethrow;
      }
    }
    return itemLimitCategory.id;
  }

  Future<void> updateItemLimitCategory(
    int originalKey,
    ItemLimitCategoryEntity itemLimitCategory,
  ) async {
    _validatePrimaryKey(itemLimitCategory);
    await _beforeUpdate(originalKey, itemLimitCategory);
    final values = itemLimitCategory.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(itemLimitCategory.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException(
          'duplicate key in foxy.dbc_item_limit_category',
        );
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException(
        'foxy.dbc_item_limit_category record not found',
      );
    }
  }

  Future<void> updateItemLimitCategoryLocales(
    int id,
    DbcLocaleFieldDefinition field,
    List<DbcLocaleFieldValue> locales,
  ) => updateDbcLocaleField(id, field, locales);

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(ItemLimitCategoryEntity itemLimitCategory) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    ItemLimitCategoryEntity itemLimitCategory,
  ) async {}

  void _validatePrimaryKey(ItemLimitCategoryEntity itemLimitCategory) {
    if (itemLimitCategory.id <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'ID': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`ID`', key);
  }
}
