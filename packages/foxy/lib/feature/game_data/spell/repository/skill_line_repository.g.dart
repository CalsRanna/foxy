// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'skill_line_repository.dart';

final class SkillLineFilter {
  final int id;
  final String name;

  const SkillLineFilter({this.id = 0, this.name = ''});

  factory SkillLineFilter.fromJson(Map<String, dynamic> json) {
    return SkillLineFilter(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['name']?.toString() ?? '',
    );
  }

  SkillLineFilter copyWith({int? id, String? name}) {
    return SkillLineFilter(id: id ?? this.id, name: name ?? this.name);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name};
  }
}

mixin _SkillLineRepositoryMixin on RepositoryMixin, DbcLocaleRepositoryMixin {
  String get _table => 'foxy.dbc_skill_line';

  Future<int> copySkillLine(int key) async {
    final source = await getSkillLine(key);
    if (source == null) {
      throw RecordNotFoundException('foxy.dbc_skill_line record not found');
    }
    final blank = await createSkillLine();
    final copied = source.copyWith(id: blank.id);
    return storeSkillLine(copied);
  }

  Future<int> countSkillLines({SkillLineFilter? filter}) async {
    return _applyFilter(laconic.table(_table), filter).count();
  }

  Future<SkillLineEntity> createSkillLine() async {
    return SkillLineEntity(id: await nextMaxPlusOne(_table, '`ID`'));
  }

  Future<void> destroySkillLine(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('foxy.dbc_skill_line record not found');
    }
  }

  Future<SkillLineEntity?> getSkillLine(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return SkillLineEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefSkillLineEntity>> getBriefSkillLines({
    int page = 1,
    SkillLineFilter? filter,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select(['`ID`', '`CategoryID`']);
    builder = _applyFilter(builder, filter);
    builder = builder.orderBy('`ID`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results
        .map((e) => BriefSkillLineEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<List<SkillLineEntity>> getSkillLines() async {
    var builder = laconic.table(_table).orderBy('`ID`');
    final results = await builder.get();
    return results.map((e) => SkillLineEntity.fromJson(e.toMap())).toList();
  }

  Future<List<DbcLocaleFieldValue>> getSkillLineLocales(
    int id,
    DbcLocaleFieldDefinition field,
  ) => loadDbcLocaleField(id, field);

  Future<int> storeSkillLine(SkillLineEntity skillLine) async {
    _validatePrimaryKey(skillLine);
    await _beforeStore(skillLine);
    final json = prepareWriteJson(skillLine.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(skillLine.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = skillLine.copyWith(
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
          throw DuplicateKeyException('duplicate key in foxy.dbc_skill_line');
        }
        rethrow;
      }
    }
    return skillLine.id;
  }

  Future<void> updateSkillLine(
    int originalKey,
    SkillLineEntity skillLine,
  ) async {
    _validatePrimaryKey(skillLine);
    await _beforeUpdate(originalKey, skillLine);
    final values = skillLine.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(skillLine.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in foxy.dbc_skill_line');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('foxy.dbc_skill_line record not found');
    }
  }

  Future<void> updateSkillLineLocales(
    int id,
    DbcLocaleFieldDefinition field,
    List<DbcLocaleFieldValue> locales,
  ) => updateDbcLocaleField(id, field, locales);

  QueryBuilder _applyFilter(QueryBuilder builder, SkillLineFilter? filter) {
    if (filter == null) return builder;
    if (filter.id != 0) {
      builder = builder.where('`ID`', filter.id);
    }
    if (filter.name.isNotEmpty) {
      builder = builder.where(
        '`DisplayName_lang_zhCN`',
        '%${ParseUtil.escapeLike(filter.name)}%',
        comparator: 'like',
      );
    }
    return builder;
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(SkillLineEntity skillLine) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    SkillLineEntity skillLine,
  ) async {}

  void _validatePrimaryKey(SkillLineEntity skillLine) {
    if (skillLine.id <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'ID': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`ID`', key);
  }
}
