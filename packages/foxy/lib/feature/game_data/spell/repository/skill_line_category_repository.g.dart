// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'skill_line_category_repository.dart';

final class SkillLineCategoryFilter {
  final int id;
  final String name;

  const SkillLineCategoryFilter({this.id = 0, this.name = ''});

  factory SkillLineCategoryFilter.fromJson(Map<String, dynamic> json) {
    return SkillLineCategoryFilter(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['name']?.toString() ?? '',
    );
  }

  SkillLineCategoryFilter copyWith({int? id, String? name}) {
    return SkillLineCategoryFilter(id: id ?? this.id, name: name ?? this.name);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name};
  }
}

mixin _SkillLineCategoryRepositoryMixin
    on RepositoryMixin, DbcLocaleRepositoryMixin {
  String get _table => 'foxy.dbc_skill_line_category';

  Future<void> destroySkillLineCategory(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException(
        'foxy.dbc_skill_line_category record not found',
      );
    }
  }

  Future<SkillLineCategoryEntity?> getSkillLineCategory(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return SkillLineCategoryEntity.fromJson(results.first.toMap());
  }

  Future<List<DbcLocaleFieldValue>> getSkillLineCategoryLocales(
    int id,
    DbcLocaleFieldDefinition field,
  ) => loadDbcLocaleField(id, field);

  Future<int> storeSkillLineCategory(
    SkillLineCategoryEntity skillLineCategory,
  ) async {
    _validatePrimaryKey(skillLineCategory);
    await _beforeStore(skillLineCategory);
    final json = prepareWriteJson(skillLineCategory.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(skillLineCategory.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = skillLineCategory.copyWith(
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
            'duplicate key in foxy.dbc_skill_line_category',
          );
        }
        rethrow;
      }
    }
    return skillLineCategory.id;
  }

  Future<void> updateSkillLineCategory(
    int originalKey,
    SkillLineCategoryEntity skillLineCategory,
  ) async {
    _validatePrimaryKey(skillLineCategory);
    await _beforeUpdate(originalKey, skillLineCategory);
    final values = skillLineCategory.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(skillLineCategory.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException(
          'duplicate key in foxy.dbc_skill_line_category',
        );
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException(
        'foxy.dbc_skill_line_category record not found',
      );
    }
  }

  Future<void> updateSkillLineCategoryLocales(
    int id,
    DbcLocaleFieldDefinition field,
    List<DbcLocaleFieldValue> locales,
  ) => updateDbcLocaleField(id, field, locales);

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(SkillLineCategoryEntity skillLineCategory) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    SkillLineCategoryEntity skillLineCategory,
  ) async {}

  void _validatePrimaryKey(SkillLineCategoryEntity skillLineCategory) {
    if (skillLineCategory.id <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'ID': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`ID`', key);
  }
}
