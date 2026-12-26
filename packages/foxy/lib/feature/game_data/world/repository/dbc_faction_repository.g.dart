// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dbc_faction_repository.dart';

final class DbcFactionFilter {
  final int id;
  final String name;

  const DbcFactionFilter({this.id = 0, this.name = ''});

  factory DbcFactionFilter.fromJson(Map<String, dynamic> json) {
    return DbcFactionFilter(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['name']?.toString() ?? '',
    );
  }

  DbcFactionFilter copyWith({int? id, String? name}) {
    return DbcFactionFilter(id: id ?? this.id, name: name ?? this.name);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name};
  }
}

mixin _DbcFactionRepositoryMixin on RepositoryMixin, DbcLocaleRepositoryMixin {
  String get _table => 'foxy.dbc_faction';

  Future<int> copyDbcFaction(int key) async {
    final source = await getDbcFaction(key);
    if (source == null) {
      throw RecordNotFoundException('foxy.dbc_faction record not found');
    }
    final blank = await createDbcFaction();
    final copied = source.copyWith(id: blank.id);
    return storeDbcFaction(copied);
  }

  Future<int> countDbcFactions({DbcFactionFilter? filter}) async {
    return _applyFilter(laconic.table(_table), filter).count();
  }

  Future<DbcFactionEntity> createDbcFaction() async {
    return DbcFactionEntity(id: await nextMaxPlusOne(_table, '`ID`'));
  }

  Future<void> destroyDbcFaction(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('foxy.dbc_faction record not found');
    }
  }

  Future<DbcFactionEntity?> getDbcFaction(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return DbcFactionEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefDbcFactionEntity>> getBriefDbcFactions({
    int page = 1,
    DbcFactionFilter? filter,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select([
      '`ID`',
      '`Name_lang_zhCN`',
      '`Description_lang_zhCN`',
    ]);
    builder = _applyFilter(builder, filter);
    builder = builder.orderBy('`ID`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results
        .map((e) => BriefDbcFactionEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<List<DbcFactionEntity>> getDbcFactions() async {
    var builder = laconic.table(_table).orderBy('`ID`');
    final results = await builder.get();
    return results.map((e) => DbcFactionEntity.fromJson(e.toMap())).toList();
  }

  Future<List<DbcLocaleFieldValue>> getDbcFactionLocales(
    int id,
    DbcLocaleFieldDefinition field,
  ) => loadDbcLocaleField(id, field);

  Future<int> storeDbcFaction(DbcFactionEntity dbcFaction) async {
    _validatePrimaryKey(dbcFaction);
    await _beforeStore(dbcFaction);
    final json = prepareWriteJson(dbcFaction.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(dbcFaction.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = dbcFaction.copyWith(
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
          throw DuplicateKeyException('duplicate key in foxy.dbc_faction');
        }
        rethrow;
      }
    }
    return dbcFaction.id;
  }

  Future<void> updateDbcFaction(
    int originalKey,
    DbcFactionEntity dbcFaction,
  ) async {
    _validatePrimaryKey(dbcFaction);
    await _beforeUpdate(originalKey, dbcFaction);
    final values = dbcFaction.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(dbcFaction.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in foxy.dbc_faction');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('foxy.dbc_faction record not found');
    }
  }

  Future<void> updateDbcFactionLocales(
    int id,
    DbcLocaleFieldDefinition field,
    List<DbcLocaleFieldValue> locales,
  ) => updateDbcLocaleField(id, field, locales);

  QueryBuilder _applyFilter(QueryBuilder builder, DbcFactionFilter? filter) {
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

  Future<void> _beforeStore(DbcFactionEntity dbcFaction) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    DbcFactionEntity dbcFaction,
  ) async {}

  void _validatePrimaryKey(DbcFactionEntity dbcFaction) {
    if (dbcFaction.id <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'ID': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`ID`', key);
  }
}
