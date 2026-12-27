// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'instance_template_repository.dart';

final class InstanceTemplateFilter {
  final String map;
  final String script;

  const InstanceTemplateFilter({this.map = '', this.script = ''});

  InstanceTemplateFilter copyWith({String? map, String? script}) {
    return InstanceTemplateFilter(
      map: map ?? this.map,
      script: script ?? this.script,
    );
  }

  Map<String, dynamic> toJson() {
    return {'map': map, 'script': script};
  }
}

mixin _InstanceTemplateRepositoryMixin on RepositoryMixin {
  String get _table => 'instance_template';

  Future<int> copyInstanceTemplate(int key) async {
    final source = await getInstanceTemplate(key);
    if (source == null) {
      throw RecordNotFoundException('instance_template record not found');
    }
    final blank = await createInstanceTemplate();
    final copied = source.copyWith(map: blank.map);
    return storeInstanceTemplate(copied);
  }

  Future<int> countInstanceTemplates({InstanceTemplateFilter? filter}) async {
    return _applyFilter(laconic.table(_table), filter).count();
  }

  Future<InstanceTemplateEntity> createInstanceTemplate() async {
    return InstanceTemplateEntity(map: await nextMaxPlusOne(_table, '`map`'));
  }

  Future<void> destroyInstanceTemplate(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('instance_template record not found');
    }
  }

  Future<InstanceTemplateEntity?> getInstanceTemplate(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return InstanceTemplateEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefInstanceTemplateEntity>> getBriefInstanceTemplates({
    int page = 1,
    InstanceTemplateFilter? filter,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select([
      '`map`',
      '`parent`',
      '`script`',
      '`allowMount`',
    ]);
    builder = _applyFilter(builder, filter);
    builder = builder.orderBy('`map`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results
        .map((e) => BriefInstanceTemplateEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<int> storeInstanceTemplate(
    InstanceTemplateEntity instanceTemplate,
  ) async {
    _validatePrimaryKey(instanceTemplate);
    await _beforeStore(instanceTemplate);
    final json = prepareWriteJson(instanceTemplate.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(instanceTemplate.map),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      throw DuplicateKeyException('duplicate key in instance_template');
    }
    return instanceTemplate.map;
  }

  Future<void> updateInstanceTemplate(
    int originalKey,
    InstanceTemplateEntity instanceTemplate,
  ) async {
    _validatePrimaryKey(instanceTemplate);
    await _beforeUpdate(originalKey, instanceTemplate);
    final values = instanceTemplate.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(instanceTemplate.map),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in instance_template');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('instance_template record not found');
    }
  }

  QueryBuilder _applyFilter(
    QueryBuilder builder,
    InstanceTemplateFilter? filter,
  ) {
    if (filter == null) return builder;
    if (filter.map.isNotEmpty) {
      builder = builder.where(
        '`m`.`MapName_lang_zhCN`',
        '%${ParseUtil.escapeLike(filter.map)}%',
        comparator: 'like',
      );
    }
    if (filter.script.isNotEmpty) {
      builder = builder.where(
        '`t`.`script`',
        '%${ParseUtil.escapeLike(filter.script)}%',
        comparator: 'like',
      );
    }
    return builder;
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(InstanceTemplateEntity instanceTemplate) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    InstanceTemplateEntity instanceTemplate,
  ) async {}

  void _validatePrimaryKey(InstanceTemplateEntity instanceTemplate) {
    if (instanceTemplate.map <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'map': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`map`', key);
  }
}
