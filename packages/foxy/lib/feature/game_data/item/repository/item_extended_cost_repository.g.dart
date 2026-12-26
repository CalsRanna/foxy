// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_extended_cost_repository.dart';

final class ItemExtendedCostFilter {
  final int id;
  final String itemName;

  const ItemExtendedCostFilter({this.id = 0, this.itemName = ''});

  factory ItemExtendedCostFilter.fromJson(Map<String, dynamic> json) {
    return ItemExtendedCostFilter(
      id: (json['id'] as num?)?.toInt() ?? 0,
      itemName: json['itemName']?.toString() ?? '',
    );
  }

  ItemExtendedCostFilter copyWith({int? id, String? itemName}) {
    return ItemExtendedCostFilter(
      id: id ?? this.id,
      itemName: itemName ?? this.itemName,
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'itemName': itemName};
  }
}

mixin _ItemExtendedCostRepositoryMixin on RepositoryMixin {
  String get _table => 'foxy.dbc_item_extended_cost';

  Future<int> copyItemExtendedCost(int key) async {
    final source = await getItemExtendedCost(key);
    if (source == null) {
      throw RecordNotFoundException(
        'foxy.dbc_item_extended_cost record not found',
      );
    }
    final blank = await createItemExtendedCost();
    final copied = source.copyWith(id: blank.id);
    return storeItemExtendedCost(copied);
  }

  Future<int> countItemExtendedCosts({ItemExtendedCostFilter? filter}) async {
    return _applyFilter(laconic.table(_table), filter).count();
  }

  Future<ItemExtendedCostEntity> createItemExtendedCost() async {
    return ItemExtendedCostEntity(id: await nextMaxPlusOne(_table, '`ID`'));
  }

  Future<void> destroyItemExtendedCost(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException(
        'foxy.dbc_item_extended_cost record not found',
      );
    }
  }

  Future<ItemExtendedCostEntity?> getItemExtendedCost(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return ItemExtendedCostEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefItemExtendedCostEntity>> getBriefItemExtendedCosts({
    int page = 1,
    ItemExtendedCostFilter? filter,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select([
      '`ID`',
      '`HonorPoints`',
      '`ArenaPoints`',
      '`ArenaBracket`',
      '`ItemID0`',
      '`ItemID1`',
      '`ItemID2`',
      '`ItemID3`',
      '`ItemID4`',
      '`ItemCount0`',
      '`ItemCount1`',
      '`ItemCount2`',
      '`ItemCount3`',
      '`ItemCount4`',
    ]);
    builder = _applyFilter(builder, filter);
    builder = builder.orderBy('`ID`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results
        .map((e) => BriefItemExtendedCostEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<List<ItemExtendedCostEntity>> getItemExtendedCosts() async {
    var builder = laconic.table(_table).orderBy('`ID`');
    final results = await builder.get();
    return results
        .map((e) => ItemExtendedCostEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<int> storeItemExtendedCost(
    ItemExtendedCostEntity itemExtendedCost,
  ) async {
    _validatePrimaryKey(itemExtendedCost);
    await _beforeStore(itemExtendedCost);
    final json = prepareWriteJson(itemExtendedCost.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(itemExtendedCost.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = itemExtendedCost.copyWith(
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
            'duplicate key in foxy.dbc_item_extended_cost',
          );
        }
        rethrow;
      }
    }
    return itemExtendedCost.id;
  }

  Future<void> updateItemExtendedCost(
    int originalKey,
    ItemExtendedCostEntity itemExtendedCost,
  ) async {
    _validatePrimaryKey(itemExtendedCost);
    await _beforeUpdate(originalKey, itemExtendedCost);
    final values = itemExtendedCost.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(itemExtendedCost.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException(
          'duplicate key in foxy.dbc_item_extended_cost',
        );
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException(
        'foxy.dbc_item_extended_cost record not found',
      );
    }
  }

  QueryBuilder _applyFilter(
    QueryBuilder builder,
    ItemExtendedCostFilter? filter,
  ) {
    if (filter == null) return builder;
    if (filter.id != 0) {
      builder = builder.where('`ID`', filter.id);
    }
    if (filter.itemName.isNotEmpty) {
      builder = builder.where(
        '`it`.`name`',
        '%${ParseUtil.escapeLike(filter.itemName)}%',
        comparator: 'like',
      );
    }
    return builder;
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(ItemExtendedCostEntity itemExtendedCost) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    ItemExtendedCostEntity itemExtendedCost,
  ) async {}

  void _validatePrimaryKey(ItemExtendedCostEntity itemExtendedCost) {
    if (itemExtendedCost.id <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'ID': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`ID`', key);
  }
}
