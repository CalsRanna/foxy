// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'skill_tiers_repository.dart';

final class SkillTiersFilter {
  final int id;

  const SkillTiersFilter({this.id = 0});

  factory SkillTiersFilter.fromJson(Map<String, dynamic> json) {
    return SkillTiersFilter(id: (json['id'] as num?)?.toInt() ?? 0);
  }

  SkillTiersFilter copyWith({int? id}) {
    return SkillTiersFilter(id: id ?? this.id);
  }

  Map<String, dynamic> toJson() {
    return {'id': id};
  }
}

mixin _SkillTiersRepositoryMixin on RepositoryMixin {
  String get _table => 'foxy.dbc_skill_tiers';

  Future<void> destroySkillTiers(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('foxy.dbc_skill_tiers record not found');
    }
  }

  Future<SkillTiersEntity?> getSkillTiers(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return SkillTiersEntity.fromJson(results.first.toMap());
  }

  Future<int> storeSkillTiers(SkillTiersEntity skillTiers) async {
    _validatePrimaryKey(skillTiers);
    await _beforeStore(skillTiers);
    final json = prepareWriteJson(skillTiers.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(skillTiers.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = skillTiers.copyWith(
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
          throw DuplicateKeyException('duplicate key in foxy.dbc_skill_tiers');
        }
        rethrow;
      }
    }
    return skillTiers.id;
  }

  Future<void> updateSkillTiers(
    int originalKey,
    SkillTiersEntity skillTiers,
  ) async {
    _validatePrimaryKey(skillTiers);
    await _beforeUpdate(originalKey, skillTiers);
    final values = skillTiers.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(skillTiers.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in foxy.dbc_skill_tiers');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('foxy.dbc_skill_tiers record not found');
    }
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(SkillTiersEntity skillTiers) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    SkillTiersEntity skillTiers,
  ) async {}

  void _validatePrimaryKey(SkillTiersEntity skillTiers) {
    if (skillTiers.id <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'ID': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`ID`', key);
  }
}
