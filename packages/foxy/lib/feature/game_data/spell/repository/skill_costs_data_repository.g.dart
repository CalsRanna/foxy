// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'skill_costs_data_repository.dart';

final class SkillCostsDataFilter {
  final int id;

  const SkillCostsDataFilter({this.id = 0});

  factory SkillCostsDataFilter.fromJson(Map<String, dynamic> json) {
    return SkillCostsDataFilter(id: (json['id'] as num?)?.toInt() ?? 0);
  }

  SkillCostsDataFilter copyWith({int? id}) {
    return SkillCostsDataFilter(id: id ?? this.id);
  }

  Map<String, dynamic> toJson() {
    return {'id': id};
  }
}

mixin _SkillCostsDataRepositoryMixin on RepositoryMixin {
  String get _table => 'foxy.dbc_skill_costs_data';

  Future<void> destroySkillCostsData(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException(
        'foxy.dbc_skill_costs_data record not found',
      );
    }
  }

  Future<SkillCostsDataEntity?> getSkillCostsData(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return SkillCostsDataEntity.fromJson(results.first.toMap());
  }

  Future<int> storeSkillCostsData(SkillCostsDataEntity skillCostsData) async {
    _validatePrimaryKey(skillCostsData);
    await _beforeStore(skillCostsData);
    final json = prepareWriteJson(skillCostsData.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(skillCostsData.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = skillCostsData.copyWith(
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
            'duplicate key in foxy.dbc_skill_costs_data',
          );
        }
        rethrow;
      }
    }
    return skillCostsData.id;
  }

  Future<void> updateSkillCostsData(
    int originalKey,
    SkillCostsDataEntity skillCostsData,
  ) async {
    _validatePrimaryKey(skillCostsData);
    await _beforeUpdate(originalKey, skillCostsData);
    final values = skillCostsData.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(skillCostsData.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException(
          'duplicate key in foxy.dbc_skill_costs_data',
        );
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException(
        'foxy.dbc_skill_costs_data record not found',
      );
    }
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(SkillCostsDataEntity skillCostsData) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    SkillCostsDataEntity skillCostsData,
  ) async {}

  void _validatePrimaryKey(SkillCostsDataEntity skillCostsData) {
    if (skillCostsData.id <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'ID': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`ID`', key);
  }
}
