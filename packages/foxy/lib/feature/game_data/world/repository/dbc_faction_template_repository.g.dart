// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dbc_faction_template_repository.dart';

final class DbcFactionTemplateFilter {
  final String id;
  final String faction;
  final String name;

  const DbcFactionTemplateFilter({
    this.id = '',
    this.faction = '',
    this.name = '',
  });

  factory DbcFactionTemplateFilter.fromJson(Map<String, dynamic> json) {
    return DbcFactionTemplateFilter(
      id: json['id']?.toString() ?? '',
      faction: json['faction']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
    );
  }

  DbcFactionTemplateFilter copyWith({
    String? id,
    String? faction,
    String? name,
  }) {
    return DbcFactionTemplateFilter(
      id: id ?? this.id,
      faction: faction ?? this.faction,
      name: name ?? this.name,
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'faction': faction, 'name': name};
  }
}

mixin _DbcFactionTemplateRepositoryMixin on RepositoryMixin {
  String get _table => 'foxy.dbc_faction_template';

  Future<int> copyDbcFactionTemplate(int key) async {
    final source = await getDbcFactionTemplate(key);
    if (source == null) {
      throw RecordNotFoundException(
        'foxy.dbc_faction_template record not found',
      );
    }
    final blank = await createDbcFactionTemplate();
    final copied = source.copyWith(id: blank.id);
    return storeDbcFactionTemplate(copied);
  }

  Future<int> countDbcFactionTemplates({
    DbcFactionTemplateFilter? filter,
  }) async {
    return _applyFilter(laconic.table(_table), filter).count();
  }

  Future<DbcFactionTemplateEntity> createDbcFactionTemplate() async {
    return DbcFactionTemplateEntity(id: await nextMaxPlusOne(_table, '`ID`'));
  }

  Future<void> destroyDbcFactionTemplate(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException(
        'foxy.dbc_faction_template record not found',
      );
    }
  }

  Future<DbcFactionTemplateEntity?> getDbcFactionTemplate(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return DbcFactionTemplateEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefDbcFactionTemplateEntity>> getBriefDbcFactionTemplates({
    int page = 1,
    DbcFactionTemplateFilter? filter,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select([
      '`ID`',
      '`Faction`',
      '`Flags`',
      '`FactionGroup`',
      '`FriendGroup`',
      '`EnemyGroup`',
    ]);
    builder = _applyFilter(builder, filter);
    builder = builder.orderBy('`ID`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results
        .map((e) => BriefDbcFactionTemplateEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<List<DbcFactionTemplateEntity>> getDbcFactionTemplates() async {
    var builder = laconic.table(_table).orderBy('`ID`');
    final results = await builder.get();
    return results
        .map((e) => DbcFactionTemplateEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<int> storeDbcFactionTemplate(
    DbcFactionTemplateEntity dbcFactionTemplate,
  ) async {
    if (dbcFactionTemplate.id <= 0) {
      throw InvalidPrimaryKeyException(
        'primary key must be assigned before store',
      );
    }
    await _beforeStore(dbcFactionTemplate);
    final json = prepareWriteJson(dbcFactionTemplate.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(dbcFactionTemplate.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = dbcFactionTemplate.copyWith(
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
            'duplicate key in foxy.dbc_faction_template',
          );
        }
        rethrow;
      }
    }
    return dbcFactionTemplate.id;
  }

  Future<void> updateDbcFactionTemplate(
    int originalKey,
    DbcFactionTemplateEntity dbcFactionTemplate,
  ) async {
    await _beforeUpdate(originalKey, dbcFactionTemplate);
    final values = dbcFactionTemplate.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(dbcFactionTemplate.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException(
          'duplicate key in foxy.dbc_faction_template',
        );
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException(
        'foxy.dbc_faction_template record not found',
      );
    }
  }

  QueryBuilder _applyFilter(
    QueryBuilder builder,
    DbcFactionTemplateFilter? filter,
  ) {
    if (filter == null) return builder;
    if (filter.id.isNotEmpty) {
      builder = builder.where(
        '`ID`',
        '%${ParseUtil.escapeLike(filter.id)}%',
        comparator: 'like',
      );
    }
    if (filter.faction.isNotEmpty) {
      builder = builder.where(
        '`Faction`',
        '%${ParseUtil.escapeLike(filter.faction)}%',
        comparator: 'like',
      );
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

  Future<void> _beforeStore(
    DbcFactionTemplateEntity dbcFactionTemplate,
  ) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    DbcFactionTemplateEntity dbcFactionTemplate,
  ) async {}

  Map<String, Object?> activityKey(int key) => {'ID': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`ID`', key);
  }
}
