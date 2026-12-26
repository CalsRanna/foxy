// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_random_suffix_repository.dart';

final class ItemRandomSuffixFilter {
  final int id;
  final String name;

  const ItemRandomSuffixFilter({this.id = 0, this.name = ''});

  factory ItemRandomSuffixFilter.fromJson(Map<String, dynamic> json) {
    return ItemRandomSuffixFilter(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['name']?.toString() ?? '',
    );
  }

  ItemRandomSuffixFilter copyWith({int? id, String? name}) {
    return ItemRandomSuffixFilter(id: id ?? this.id, name: name ?? this.name);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name};
  }
}

mixin _ItemRandomSuffixRepositoryMixin
    on RepositoryMixin, DbcLocaleRepositoryMixin {
  String get _table => 'foxy.dbc_item_random_suffix';

  Future<int> copyItemRandomSuffix(int key) async {
    final source = await getItemRandomSuffix(key);
    if (source == null) {
      throw RecordNotFoundException(
        'foxy.dbc_item_random_suffix record not found',
      );
    }
    final blank = await createItemRandomSuffix();
    final copied = source.copyWith(id: blank.id);
    return storeItemRandomSuffix(copied);
  }

  Future<int> countItemRandomSuffixs({ItemRandomSuffixFilter? filter}) async {
    return _applyFilter(laconic.table(_table), filter).count();
  }

  Future<ItemRandomSuffixEntity> createItemRandomSuffix() async {
    return ItemRandomSuffixEntity(id: await nextMaxPlusOne(_table, '`ID`'));
  }

  Future<void> destroyItemRandomSuffix(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException(
        'foxy.dbc_item_random_suffix record not found',
      );
    }
  }

  Future<ItemRandomSuffixEntity?> getItemRandomSuffix(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return ItemRandomSuffixEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefItemRandomSuffixEntity>> getBriefItemRandomSuffixs({
    int page = 1,
    ItemRandomSuffixFilter? filter,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select([
      '`ID`',
      '`Name_lang_zhCN`',
      '`InternalName`',
    ]);
    builder = _applyFilter(builder, filter);
    builder = builder.orderBy('`ID`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results
        .map((e) => BriefItemRandomSuffixEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<List<ItemRandomSuffixEntity>> getItemRandomSuffixs() async {
    var builder = laconic.table(_table).orderBy('`ID`');
    final results = await builder.get();
    return results
        .map((e) => ItemRandomSuffixEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<List<DbcLocaleFieldValue>> getItemRandomSuffixLocales(
    int id,
    DbcLocaleFieldDefinition field,
  ) => loadDbcLocaleField(id, field);

  Future<int> storeItemRandomSuffix(
    ItemRandomSuffixEntity itemRandomSuffix,
  ) async {
    _validatePrimaryKey(itemRandomSuffix);
    await _beforeStore(itemRandomSuffix);
    final json = prepareWriteJson(itemRandomSuffix.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(itemRandomSuffix.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = itemRandomSuffix.copyWith(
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
            'duplicate key in foxy.dbc_item_random_suffix',
          );
        }
        rethrow;
      }
    }
    return itemRandomSuffix.id;
  }

  Future<void> updateItemRandomSuffix(
    int originalKey,
    ItemRandomSuffixEntity itemRandomSuffix,
  ) async {
    _validatePrimaryKey(itemRandomSuffix);
    await _beforeUpdate(originalKey, itemRandomSuffix);
    final values = itemRandomSuffix.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(itemRandomSuffix.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException(
          'duplicate key in foxy.dbc_item_random_suffix',
        );
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException(
        'foxy.dbc_item_random_suffix record not found',
      );
    }
  }

  Future<void> updateItemRandomSuffixLocales(
    int id,
    DbcLocaleFieldDefinition field,
    List<DbcLocaleFieldValue> locales,
  ) => updateDbcLocaleField(id, field, locales);

  QueryBuilder _applyFilter(
    QueryBuilder builder,
    ItemRandomSuffixFilter? filter,
  ) {
    if (filter == null) return builder;
    if (filter.id != 0) {
      builder = builder.where('`ID`', filter.id);
    }
    if (filter.name.isNotEmpty) {
      builder = builder.where(
        '`Name_lang_zhCN`',
        '%${ParseUtil.escapeLike(filter.name)}%',
        comparator: 'like',
      );
    }
    return builder;
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(ItemRandomSuffixEntity itemRandomSuffix) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    ItemRandomSuffixEntity itemRandomSuffix,
  ) async {}

  void _validatePrimaryKey(ItemRandomSuffixEntity itemRandomSuffix) {
    if (itemRandomSuffix.id <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'ID': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`ID`', key);
  }
}
