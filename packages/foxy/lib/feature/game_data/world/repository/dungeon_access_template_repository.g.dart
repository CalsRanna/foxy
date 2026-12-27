// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dungeon_access_template_repository.dart';

final class DungeonAccessTemplateFilter {
  final int id;
  final String map;
  final String comment;

  const DungeonAccessTemplateFilter({
    this.id = 0,
    this.map = '',
    this.comment = '',
  });

  DungeonAccessTemplateFilter copyWith({
    int? id,
    String? map,
    String? comment,
  }) {
    return DungeonAccessTemplateFilter(
      id: id ?? this.id,
      map: map ?? this.map,
      comment: comment ?? this.comment,
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'map': map, 'comment': comment};
  }
}

mixin _DungeonAccessTemplateRepositoryMixin on RepositoryMixin {
  String get _table => 'dungeon_access_template';

  Future<int> copyDungeonAccessTemplate(int key) async {
    final source = await getDungeonAccessTemplate(key);
    if (source == null) {
      throw RecordNotFoundException('dungeon_access_template record not found');
    }
    final blank = await createDungeonAccessTemplate();
    final copied = source.copyWith(id: blank.id);
    return storeDungeonAccessTemplate(copied);
  }

  Future<int> countDungeonAccessTemplates({
    DungeonAccessTemplateFilter? filter,
  }) async {
    return _applyFilter(laconic.table(_table), filter).count();
  }

  Future<DungeonAccessTemplateEntity> createDungeonAccessTemplate() async {
    return DungeonAccessTemplateEntity(
      id: await nextMaxPlusOne(_table, '`id`'),
    );
  }

  Future<void> destroyDungeonAccessTemplate(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('dungeon_access_template record not found');
    }
  }

  Future<DungeonAccessTemplateEntity?> getDungeonAccessTemplate(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return DungeonAccessTemplateEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefDungeonAccessTemplateEntity>>
  getBriefDungeonAccessTemplates({
    int page = 1,
    DungeonAccessTemplateFilter? filter,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select([
      '`id`',
      '`map_id`',
      '`difficulty`',
      '`min_level`',
      '`max_level`',
      '`min_avg_item_level`',
      '`comment`',
    ]);
    builder = _applyFilter(builder, filter);
    builder = builder.orderBy('`id`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results
        .map((e) => BriefDungeonAccessTemplateEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<int> storeDungeonAccessTemplate(
    DungeonAccessTemplateEntity dungeonAccessTemplate,
  ) async {
    _validatePrimaryKey(dungeonAccessTemplate);
    await _beforeStore(dungeonAccessTemplate);
    final json = prepareWriteJson(dungeonAccessTemplate.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(dungeonAccessTemplate.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = dungeonAccessTemplate.copyWith(
        id: await nextMaxPlusOne(_table, '`id`'),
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
            'duplicate key in dungeon_access_template',
          );
        }
        rethrow;
      }
    }
    return dungeonAccessTemplate.id;
  }

  Future<void> updateDungeonAccessTemplate(
    int originalKey,
    DungeonAccessTemplateEntity dungeonAccessTemplate,
  ) async {
    _validatePrimaryKey(dungeonAccessTemplate);
    await _beforeUpdate(originalKey, dungeonAccessTemplate);
    final values = dungeonAccessTemplate.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(dungeonAccessTemplate.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in dungeon_access_template');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('dungeon_access_template record not found');
    }
  }

  QueryBuilder _applyFilter(
    QueryBuilder builder,
    DungeonAccessTemplateFilter? filter,
  ) {
    if (filter == null) return builder;
    if (filter.id != 0) {
      builder = builder.where('`t`.`id`', filter.id);
    }
    if (filter.map.isNotEmpty) {
      builder = builder.where(
        '`m`.`MapName_lang_zhCN`',
        '%${ParseUtil.escapeLike(filter.map)}%',
        comparator: 'like',
      );
    }
    if (filter.comment.isNotEmpty) {
      builder = builder.where(
        '`t`.`comment`',
        '%${ParseUtil.escapeLike(filter.comment)}%',
        comparator: 'like',
      );
    }
    return builder;
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(
    DungeonAccessTemplateEntity dungeonAccessTemplate,
  ) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    DungeonAccessTemplateEntity dungeonAccessTemplate,
  ) async {}

  void _validatePrimaryKey(DungeonAccessTemplateEntity dungeonAccessTemplate) {
    if (dungeonAccessTemplate.id <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'id': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`id`', key);
  }
}
