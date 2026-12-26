// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dbc_item_repository.dart';

final class DbcItemFilter {
  final int id;
  final String name;
  final bool handEquippableOnly;

  const DbcItemFilter({
    this.id = 0,
    this.name = '',
    this.handEquippableOnly = false,
  });

  factory DbcItemFilter.fromJson(Map<String, dynamic> json) {
    return DbcItemFilter(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['name']?.toString() ?? '',
      handEquippableOnly: json['handEquippableOnly'] as bool? ?? false,
    );
  }

  DbcItemFilter copyWith({int? id, String? name, bool? handEquippableOnly}) {
    return DbcItemFilter(
      id: id ?? this.id,
      name: name ?? this.name,
      handEquippableOnly: handEquippableOnly ?? this.handEquippableOnly,
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'handEquippableOnly': handEquippableOnly};
  }
}

mixin _DbcItemRepositoryMixin on RepositoryMixin {
  String get _table => 'foxy.dbc_item';

  Future<void> destroyDbcItem(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('foxy.dbc_item record not found');
    }
  }

  Future<DbcItemEntity?> getDbcItem(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return DbcItemEntity.fromJson(results.first.toMap());
  }

  Future<int> storeDbcItem(DbcItemEntity dbcItem) async {
    _validatePrimaryKey(dbcItem);
    await _beforeStore(dbcItem);
    final json = prepareWriteJson(dbcItem.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(dbcItem.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      throw DuplicateKeyException('duplicate key in foxy.dbc_item');
    }
    return dbcItem.id;
  }

  Future<void> updateDbcItem(int originalKey, DbcItemEntity dbcItem) async {
    _validatePrimaryKey(dbcItem);
    await _beforeUpdate(originalKey, dbcItem);
    final values = dbcItem.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(dbcItem.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in foxy.dbc_item');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('foxy.dbc_item record not found');
    }
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(DbcItemEntity dbcItem) async {}

  Future<void> _beforeUpdate(int originalKey, DbcItemEntity dbcItem) async {}

  void _validatePrimaryKey(DbcItemEntity dbcItem) {
    if (dbcItem.id <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'ID': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`ID`', key);
  }
}
