// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_purchase_group_repository.dart';

final class ItemPurchaseGroupFilter {
  final int id;
  final String name;

  const ItemPurchaseGroupFilter({this.id = 0, this.name = ''});

  factory ItemPurchaseGroupFilter.fromJson(Map<String, dynamic> json) {
    return ItemPurchaseGroupFilter(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['name']?.toString() ?? '',
    );
  }

  ItemPurchaseGroupFilter copyWith({int? id, String? name}) {
    return ItemPurchaseGroupFilter(id: id ?? this.id, name: name ?? this.name);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name};
  }
}

mixin _ItemPurchaseGroupRepositoryMixin
    on RepositoryMixin, DbcLocaleRepositoryMixin {
  String get _table => 'foxy.dbc_item_purchase_group';

  Future<void> destroyItemPurchaseGroup(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException(
        'foxy.dbc_item_purchase_group record not found',
      );
    }
  }

  Future<ItemPurchaseGroupEntity?> getItemPurchaseGroup(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return ItemPurchaseGroupEntity.fromJson(results.first.toMap());
  }

  Future<List<DbcLocaleFieldValue>> getItemPurchaseGroupLocales(
    int id,
    DbcLocaleFieldDefinition field,
  ) => loadDbcLocaleField(id, field);

  Future<int> storeItemPurchaseGroup(
    ItemPurchaseGroupEntity itemPurchaseGroup,
  ) async {
    _validatePrimaryKey(itemPurchaseGroup);
    await _beforeStore(itemPurchaseGroup);
    final json = prepareWriteJson(itemPurchaseGroup.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(itemPurchaseGroup.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = itemPurchaseGroup.copyWith(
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
            'duplicate key in foxy.dbc_item_purchase_group',
          );
        }
        rethrow;
      }
    }
    return itemPurchaseGroup.id;
  }

  Future<void> updateItemPurchaseGroup(
    int originalKey,
    ItemPurchaseGroupEntity itemPurchaseGroup,
  ) async {
    _validatePrimaryKey(itemPurchaseGroup);
    await _beforeUpdate(originalKey, itemPurchaseGroup);
    final values = itemPurchaseGroup.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(itemPurchaseGroup.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException(
          'duplicate key in foxy.dbc_item_purchase_group',
        );
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException(
        'foxy.dbc_item_purchase_group record not found',
      );
    }
  }

  Future<void> updateItemPurchaseGroupLocales(
    int id,
    DbcLocaleFieldDefinition field,
    List<DbcLocaleFieldValue> locales,
  ) => updateDbcLocaleField(id, field, locales);

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(ItemPurchaseGroupEntity itemPurchaseGroup) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    ItemPurchaseGroupEntity itemPurchaseGroup,
  ) async {}

  void _validatePrimaryKey(ItemPurchaseGroupEntity itemPurchaseGroup) {
    if (itemPurchaseGroup.id <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'ID': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`ID`', key);
  }
}
