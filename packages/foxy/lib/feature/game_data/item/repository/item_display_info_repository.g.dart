// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_display_info_repository.dart';

final class ItemDisplayInfoFilter {
  final int id;
  final String name;

  const ItemDisplayInfoFilter({this.id = 0, this.name = ''});

  factory ItemDisplayInfoFilter.fromJson(Map<String, dynamic> json) {
    return ItemDisplayInfoFilter(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['name']?.toString() ?? '',
    );
  }

  ItemDisplayInfoFilter copyWith({int? id, String? name}) {
    return ItemDisplayInfoFilter(id: id ?? this.id, name: name ?? this.name);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name};
  }
}

mixin _ItemDisplayInfoRepositoryMixin on RepositoryMixin {
  String get _table => 'foxy.dbc_item_display_info';

  Future<int> copyItemDisplayInfo(int key) async {
    final source = await getItemDisplayInfo(key);
    if (source == null) {
      throw RecordNotFoundException(
        'foxy.dbc_item_display_info record not found',
      );
    }
    final blank = await createItemDisplayInfo();
    final copied = source.copyWith(id: blank.id);
    return storeItemDisplayInfo(copied);
  }

  Future<int> countItemDisplayInfos({ItemDisplayInfoFilter? filter}) async {
    return _applyFilter(laconic.table(_table), filter).count();
  }

  Future<ItemDisplayInfoEntity> createItemDisplayInfo() async {
    return ItemDisplayInfoEntity(id: await nextMaxPlusOne(_table, '`ID`'));
  }

  Future<void> destroyItemDisplayInfo(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException(
        'foxy.dbc_item_display_info record not found',
      );
    }
  }

  Future<ItemDisplayInfoEntity?> getItemDisplayInfo(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return ItemDisplayInfoEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefItemDisplayInfoEntity>> getBriefItemDisplayInfos({
    int page = 1,
    ItemDisplayInfoFilter? filter,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select([
      '`ID`',
      '`ModelName0`',
      '`InventoryIcon0`',
    ]);
    builder = _applyFilter(builder, filter);
    builder = builder.orderBy('`ID`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results
        .map((e) => BriefItemDisplayInfoEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<List<ItemDisplayInfoEntity>> getItemDisplayInfos() async {
    var builder = laconic.table(_table).orderBy('`ID`');
    final results = await builder.get();
    return results
        .map((e) => ItemDisplayInfoEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<int> storeItemDisplayInfo(
    ItemDisplayInfoEntity itemDisplayInfo,
  ) async {
    _validatePrimaryKey(itemDisplayInfo);
    await _beforeStore(itemDisplayInfo);
    final json = prepareWriteJson(itemDisplayInfo.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(itemDisplayInfo.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = itemDisplayInfo.copyWith(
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
            'duplicate key in foxy.dbc_item_display_info',
          );
        }
        rethrow;
      }
    }
    return itemDisplayInfo.id;
  }

  Future<void> updateItemDisplayInfo(
    int originalKey,
    ItemDisplayInfoEntity itemDisplayInfo,
  ) async {
    _validatePrimaryKey(itemDisplayInfo);
    await _beforeUpdate(originalKey, itemDisplayInfo);
    final values = itemDisplayInfo.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(itemDisplayInfo.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException(
          'duplicate key in foxy.dbc_item_display_info',
        );
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException(
        'foxy.dbc_item_display_info record not found',
      );
    }
  }

  QueryBuilder _applyFilter(
    QueryBuilder builder,
    ItemDisplayInfoFilter? filter,
  ) {
    if (filter == null) return builder;
    if (filter.id != 0) {
      builder = builder.where('`ID`', filter.id);
    }
    if (filter.name.isNotEmpty) {
      builder = builder.where(
        '`ModelName0`',
        '%${ParseUtil.escapeLike(filter.name)}%',
        comparator: 'like',
      );
    }
    return builder;
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(ItemDisplayInfoEntity itemDisplayInfo) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    ItemDisplayInfoEntity itemDisplayInfo,
  ) async {}

  void _validatePrimaryKey(ItemDisplayInfoEntity itemDisplayInfo) {
    if (itemDisplayInfo.id <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'ID': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`ID`', key);
  }
}
