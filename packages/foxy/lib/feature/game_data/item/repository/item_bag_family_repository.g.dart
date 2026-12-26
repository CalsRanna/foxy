// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_bag_family_repository.dart';

mixin _ItemBagFamilyRepositoryMixin
    on RepositoryMixin, DbcLocaleRepositoryMixin {
  String get _table => 'foxy.dbc_item_bag_family';

  Future<void> destroyItemBagFamily(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException(
        'foxy.dbc_item_bag_family record not found',
      );
    }
  }

  Future<ItemBagFamilyEntity?> getItemBagFamily(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return ItemBagFamilyEntity.fromJson(results.first.toMap());
  }

  Future<List<DbcLocaleFieldValue>> getItemBagFamilyLocales(
    int id,
    DbcLocaleFieldDefinition field,
  ) => loadDbcLocaleField(id, field);

  Future<int> storeItemBagFamily(ItemBagFamilyEntity itemBagFamily) async {
    _validatePrimaryKey(itemBagFamily);
    await _beforeStore(itemBagFamily);
    final json = prepareWriteJson(itemBagFamily.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(itemBagFamily.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = itemBagFamily.copyWith(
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
            'duplicate key in foxy.dbc_item_bag_family',
          );
        }
        rethrow;
      }
    }
    return itemBagFamily.id;
  }

  Future<void> updateItemBagFamily(
    int originalKey,
    ItemBagFamilyEntity itemBagFamily,
  ) async {
    _validatePrimaryKey(itemBagFamily);
    await _beforeUpdate(originalKey, itemBagFamily);
    final values = itemBagFamily.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(itemBagFamily.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException(
          'duplicate key in foxy.dbc_item_bag_family',
        );
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException(
        'foxy.dbc_item_bag_family record not found',
      );
    }
  }

  Future<void> updateItemBagFamilyLocales(
    int id,
    DbcLocaleFieldDefinition field,
    List<DbcLocaleFieldValue> locales,
  ) => updateDbcLocaleField(id, field, locales);

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(ItemBagFamilyEntity itemBagFamily) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    ItemBagFamilyEntity itemBagFamily,
  ) async {}

  void _validatePrimaryKey(ItemBagFamilyEntity itemBagFamily) {
    if (itemBagFamily.id <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'ID': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`ID`', key);
  }
}
