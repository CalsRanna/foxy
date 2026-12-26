// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_visuals_repository.dart';

final class ItemVisualsFilter {
  final int id;

  const ItemVisualsFilter({this.id = 0});

  factory ItemVisualsFilter.fromJson(Map<String, dynamic> json) {
    return ItemVisualsFilter(id: (json['id'] as num?)?.toInt() ?? 0);
  }

  ItemVisualsFilter copyWith({int? id}) {
    return ItemVisualsFilter(id: id ?? this.id);
  }

  Map<String, dynamic> toJson() {
    return {'id': id};
  }
}

mixin _ItemVisualsRepositoryMixin on RepositoryMixin {
  String get _table => 'foxy.dbc_item_visuals';

  Future<void> destroyItemVisuals(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('foxy.dbc_item_visuals record not found');
    }
  }

  Future<ItemVisualsEntity?> getItemVisuals(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return ItemVisualsEntity.fromJson(results.first.toMap());
  }

  Future<int> storeItemVisuals(ItemVisualsEntity itemVisuals) async {
    _validatePrimaryKey(itemVisuals);
    await _beforeStore(itemVisuals);
    final json = prepareWriteJson(itemVisuals.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(itemVisuals.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = itemVisuals.copyWith(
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
          throw DuplicateKeyException('duplicate key in foxy.dbc_item_visuals');
        }
        rethrow;
      }
    }
    return itemVisuals.id;
  }

  Future<void> updateItemVisuals(
    int originalKey,
    ItemVisualsEntity itemVisuals,
  ) async {
    _validatePrimaryKey(itemVisuals);
    await _beforeUpdate(originalKey, itemVisuals);
    final values = itemVisuals.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(itemVisuals.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in foxy.dbc_item_visuals');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('foxy.dbc_item_visuals record not found');
    }
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(ItemVisualsEntity itemVisuals) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    ItemVisualsEntity itemVisuals,
  ) async {}

  void _validatePrimaryKey(ItemVisualsEntity itemVisuals) {
    if (itemVisuals.id <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'ID': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`ID`', key);
  }
}
