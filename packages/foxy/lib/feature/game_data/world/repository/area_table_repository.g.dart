// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'area_table_repository.dart';

final class AreaTableFilter {
  final int id;
  final String name;

  const AreaTableFilter({this.id = 0, this.name = ''});

  factory AreaTableFilter.fromJson(Map<String, dynamic> json) {
    return AreaTableFilter(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['name']?.toString() ?? '',
    );
  }

  AreaTableFilter copyWith({int? id, String? name}) {
    return AreaTableFilter(id: id ?? this.id, name: name ?? this.name);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name};
  }
}

mixin _AreaTableRepositoryMixin on RepositoryMixin, DbcLocaleRepositoryMixin {
  String get _table => 'foxy.dbc_area_table';

  Future<int> copyAreaTable(int key) async {
    final source = await getAreaTable(key);
    if (source == null) {
      throw RecordNotFoundException('foxy.dbc_area_table record not found');
    }
    final blank = await createAreaTable();
    final copied = source.copyWith(id: blank.id);
    return storeAreaTable(copied);
  }

  Future<int> countAreaTables({AreaTableFilter? filter}) async {
    return _applyFilter(laconic.table(_table), filter).count();
  }

  Future<AreaTableEntity> createAreaTable() async {
    return AreaTableEntity(id: await nextMaxPlusOne(_table, '`ID`'));
  }

  Future<void> destroyAreaTable(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('foxy.dbc_area_table record not found');
    }
  }

  Future<AreaTableEntity?> getAreaTable(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return AreaTableEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefAreaTableEntity>> getBriefAreaTables({
    int page = 1,
    AreaTableFilter? filter,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select([
      '`ID`',
      '`ContinentID`',
      '`ZoneMusic`',
      '`ExplorationLevel`',
      '`AreaName_lang_zhCN`',
      '`MinElevation`',
    ]);
    builder = _applyFilter(builder, filter);
    builder = builder.orderBy('`ID`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results
        .map((e) => BriefAreaTableEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<List<AreaTableEntity>> getAreaTables() async {
    var builder = laconic.table(_table).orderBy('`ID`');
    final results = await builder.get();
    return results.map((e) => AreaTableEntity.fromJson(e.toMap())).toList();
  }

  Future<List<DbcLocaleFieldValue>> getAreaTableLocales(
    int id,
    DbcLocaleFieldDefinition field,
  ) => loadDbcLocaleField(id, field);

  Future<int> storeAreaTable(AreaTableEntity areaTable) async {
    _validatePrimaryKey(areaTable);
    await _beforeStore(areaTable);
    final json = prepareWriteJson(areaTable.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(areaTable.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = areaTable.copyWith(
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
          throw DuplicateKeyException('duplicate key in foxy.dbc_area_table');
        }
        rethrow;
      }
    }
    return areaTable.id;
  }

  Future<void> updateAreaTable(
    int originalKey,
    AreaTableEntity areaTable,
  ) async {
    _validatePrimaryKey(areaTable);
    await _beforeUpdate(originalKey, areaTable);
    final values = areaTable.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(areaTable.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in foxy.dbc_area_table');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('foxy.dbc_area_table record not found');
    }
  }

  Future<void> updateAreaTableLocales(
    int id,
    DbcLocaleFieldDefinition field,
    List<DbcLocaleFieldValue> locales,
  ) => updateDbcLocaleField(id, field, locales);

  QueryBuilder _applyFilter(QueryBuilder builder, AreaTableFilter? filter) {
    if (filter == null) return builder;
    if (filter.id != 0) {
      builder = builder.where('`a`.`ID`', filter.id);
    }
    if (filter.name.isNotEmpty) {
      builder = builder.where(
        '`a`.`AreaName_lang_zhCN`',
        '%${ParseUtil.escapeLike(filter.name)}%',
        comparator: 'like',
      );
    }
    return builder;
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(AreaTableEntity areaTable) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    AreaTableEntity areaTable,
  ) async {}

  void _validatePrimaryKey(AreaTableEntity areaTable) {
    if (areaTable.id <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'ID': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`ID`', key);
  }
}
