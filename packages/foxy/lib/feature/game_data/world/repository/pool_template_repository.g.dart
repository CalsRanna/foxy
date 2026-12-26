// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pool_template_repository.dart';

final class PoolTemplateFilter {
  final int entry;
  final String description;

  const PoolTemplateFilter({this.entry = 0, this.description = ''});

  factory PoolTemplateFilter.fromJson(Map<String, dynamic> json) {
    return PoolTemplateFilter(
      entry: (json['entry'] as num?)?.toInt() ?? 0,
      description: json['description']?.toString() ?? '',
    );
  }

  PoolTemplateFilter copyWith({int? entry, String? description}) {
    return PoolTemplateFilter(
      entry: entry ?? this.entry,
      description: description ?? this.description,
    );
  }

  Map<String, dynamic> toJson() {
    return {'entry': entry, 'description': description};
  }
}

mixin _PoolTemplateRepositoryMixin on RepositoryMixin {
  String get _table => 'pool_template';

  Future<int> copyPoolTemplate(int key) async {
    final source = await getPoolTemplate(key);
    if (source == null) {
      throw RecordNotFoundException('pool_template record not found');
    }
    final blank = await createPoolTemplate();
    final copied = source.copyWith(entry: blank.entry);
    return storePoolTemplate(copied);
  }

  Future<int> countPoolTemplates({PoolTemplateFilter? filter}) async {
    return _applyFilter(laconic.table(_table), filter).count();
  }

  Future<PoolTemplateEntity> createPoolTemplate() async {
    return PoolTemplateEntity(entry: await nextMaxPlusOne(_table, '`entry`'));
  }

  Future<void> destroyPoolTemplate(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('pool_template record not found');
    }
  }

  Future<PoolTemplateEntity?> getPoolTemplate(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return PoolTemplateEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefPoolTemplateEntity>> getBriefPoolTemplates({
    int page = 1,
    PoolTemplateFilter? filter,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select([
      '`entry`',
      '`max_limit`',
      '`description`',
    ]);
    builder = _applyFilter(builder, filter);
    builder = builder.orderBy('`entry`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results
        .map((e) => BriefPoolTemplateEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<List<PoolTemplateEntity>> getPoolTemplates() async {
    var builder = laconic.table(_table).orderBy('`entry`');
    final results = await builder.get();
    return results.map((e) => PoolTemplateEntity.fromJson(e.toMap())).toList();
  }

  Future<int> storePoolTemplate(PoolTemplateEntity poolTemplate) async {
    _validatePrimaryKey(poolTemplate);
    await _beforeStore(poolTemplate);
    final json = prepareWriteJson(poolTemplate.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(poolTemplate.entry),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = poolTemplate.copyWith(
        entry: await nextMaxPlusOne(_table, '`entry`'),
      );
      try {
        await trackActivityWrite(
          _table,
          afterKey: activityKey(retried.entry),
          write: () => laconic.table(_table).insert([
            prepareWriteJson(retried.toJson()),
          ]),
        );
        return retried.entry;
      } catch (retryError) {
        if (MysqlErrorUtil.isDuplicateEntry(retryError)) {
          throw DuplicateKeyException('duplicate key in pool_template');
        }
        rethrow;
      }
    }
    return poolTemplate.entry;
  }

  Future<void> updatePoolTemplate(
    int originalKey,
    PoolTemplateEntity poolTemplate,
  ) async {
    _validatePrimaryKey(poolTemplate);
    await _beforeUpdate(originalKey, poolTemplate);
    final values = poolTemplate.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(poolTemplate.entry),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in pool_template');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('pool_template record not found');
    }
  }

  QueryBuilder _applyFilter(QueryBuilder builder, PoolTemplateFilter? filter) {
    if (filter == null) return builder;
    if (filter.entry != 0) {
      builder = builder.where('`entry`', filter.entry);
    }
    if (filter.description.isNotEmpty) {
      builder = builder.where(
        '`description`',
        '%${ParseUtil.escapeLike(filter.description)}%',
        comparator: 'like',
      );
    }
    return builder;
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(PoolTemplateEntity poolTemplate) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    PoolTemplateEntity poolTemplate,
  ) async {}

  void _validatePrimaryKey(PoolTemplateEntity poolTemplate) {
    if (poolTemplate.entry <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'entry': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`entry`', key);
  }
}
