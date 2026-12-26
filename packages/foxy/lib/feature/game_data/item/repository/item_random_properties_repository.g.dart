// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_random_properties_repository.dart';

final class ItemRandomPropertiesFilter {
  final int id;
  final String name;

  const ItemRandomPropertiesFilter({this.id = 0, this.name = ''});

  factory ItemRandomPropertiesFilter.fromJson(Map<String, dynamic> json) {
    return ItemRandomPropertiesFilter(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['name']?.toString() ?? '',
    );
  }

  ItemRandomPropertiesFilter copyWith({int? id, String? name}) {
    return ItemRandomPropertiesFilter(
      id: id ?? this.id,
      name: name ?? this.name,
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name};
  }
}

mixin _ItemRandomPropertiesRepositoryMixin
    on RepositoryMixin, DbcLocaleRepositoryMixin {
  String get _table => 'foxy.dbc_item_random_properties';

  Future<int> copyItemRandomProperties(int key) async {
    final source = await getItemRandomProperties(key);
    if (source == null) {
      throw RecordNotFoundException(
        'foxy.dbc_item_random_properties record not found',
      );
    }
    final blank = await createItemRandomProperties();
    final copied = source.copyWith(id: blank.id);
    return storeItemRandomProperties(copied);
  }

  Future<int> countItemRandomPropertiess({
    ItemRandomPropertiesFilter? filter,
  }) async {
    return _applyFilter(laconic.table(_table), filter).count();
  }

  Future<ItemRandomPropertiesEntity> createItemRandomProperties() async {
    return ItemRandomPropertiesEntity(id: await nextMaxPlusOne(_table, '`ID`'));
  }

  Future<void> destroyItemRandomProperties(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException(
        'foxy.dbc_item_random_properties record not found',
      );
    }
  }

  Future<ItemRandomPropertiesEntity?> getItemRandomProperties(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return ItemRandomPropertiesEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefItemRandomPropertiesEntity>> getBriefItemRandomPropertiess({
    int page = 1,
    ItemRandomPropertiesFilter? filter,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select([
      '`ID`',
      '`Name`',
      '`Name_lang_zhCN`',
    ]);
    builder = _applyFilter(builder, filter);
    builder = builder.orderBy('`ID`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results
        .map((e) => BriefItemRandomPropertiesEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<List<ItemRandomPropertiesEntity>> getItemRandomPropertiess() async {
    var builder = laconic.table(_table).orderBy('`ID`');
    final results = await builder.get();
    return results
        .map((e) => ItemRandomPropertiesEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<List<DbcLocaleFieldValue>> getItemRandomPropertiesLocales(
    int id,
    DbcLocaleFieldDefinition field,
  ) => loadDbcLocaleField(id, field);

  Future<int> storeItemRandomProperties(
    ItemRandomPropertiesEntity itemRandomProperties,
  ) async {
    _validatePrimaryKey(itemRandomProperties);
    await _beforeStore(itemRandomProperties);
    final json = prepareWriteJson(itemRandomProperties.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(itemRandomProperties.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = itemRandomProperties.copyWith(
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
            'duplicate key in foxy.dbc_item_random_properties',
          );
        }
        rethrow;
      }
    }
    return itemRandomProperties.id;
  }

  Future<void> updateItemRandomProperties(
    int originalKey,
    ItemRandomPropertiesEntity itemRandomProperties,
  ) async {
    _validatePrimaryKey(itemRandomProperties);
    await _beforeUpdate(originalKey, itemRandomProperties);
    final values = itemRandomProperties.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(itemRandomProperties.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException(
          'duplicate key in foxy.dbc_item_random_properties',
        );
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException(
        'foxy.dbc_item_random_properties record not found',
      );
    }
  }

  Future<void> updateItemRandomPropertiesLocales(
    int id,
    DbcLocaleFieldDefinition field,
    List<DbcLocaleFieldValue> locales,
  ) => updateDbcLocaleField(id, field, locales);

  QueryBuilder _applyFilter(
    QueryBuilder builder,
    ItemRandomPropertiesFilter? filter,
  ) {
    if (filter == null) return builder;
    if (filter.id != 0) {
      builder = builder.where('`ID`', filter.id);
    }
    if (filter.name.isNotEmpty) {
      builder = builder.where(
        '`Name`',
        '%${ParseUtil.escapeLike(filter.name)}%',
        comparator: 'like',
      );
    }
    return builder;
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(
    ItemRandomPropertiesEntity itemRandomProperties,
  ) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    ItemRandomPropertiesEntity itemRandomProperties,
  ) async {}

  void _validatePrimaryKey(ItemRandomPropertiesEntity itemRandomProperties) {
    if (itemRandomProperties.id <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'ID': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`ID`', key);
  }
}
