// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'skill_race_class_info_repository.dart';

mixin _SkillRaceClassInfoRepositoryMixin on RepositoryMixin {
  String get _table => 'foxy.dbc_skill_race_class_info';

  Future<SkillRaceClassInfoKey> copySkillRaceClassInfo(
    SkillRaceClassInfoKey key,
  ) async {
    final source = await getSkillRaceClassInfo(key);
    if (source == null) {
      throw RecordNotFoundException(
        'foxy.dbc_skill_race_class_info record not found',
      );
    }
    final blank = await createSkillRaceClassInfo(source.skillId);
    final copied = source.copyWith(id: blank.id, skillId: blank.skillId);
    return storeSkillRaceClassInfo(copied);
  }

  Future<int> countSkillRaceClassInfos(int skillId) {
    return laconic.table(_table).where('`SkillID`', skillId).count();
  }

  Future<SkillRaceClassInfoEntity> createSkillRaceClassInfo(int skillId) async {
    return SkillRaceClassInfoEntity(
      skillId: skillId,
      id: await nextMaxPlusOne(_table, '`ID`', where: {'`SkillID`': skillId}),
    );
  }

  Future<void> destroySkillRaceClassInfo(SkillRaceClassInfoKey key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException(
        'foxy.dbc_skill_race_class_info record not found',
      );
    }
  }

  Future<SkillRaceClassInfoEntity?> getSkillRaceClassInfo(
    SkillRaceClassInfoKey key,
  ) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return SkillRaceClassInfoEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefSkillRaceClassInfoEntity>> getBriefSkillRaceClassInfos(
    int skillId, {
    int page = 1,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select([
      '`ID`',
      '`SkillID`',
      '`RaceMask`',
      '`ClassMask`',
      '`Flags`',
      '`MinLevel`',
      '`SkillTierID`',
      '`SkillCostIndex`',
    ]);
    builder = builder.where('`SkillID`', skillId);
    builder = builder.orderBy('`ID`').orderBy('`SkillID`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results
        .map((e) => BriefSkillRaceClassInfoEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<SkillRaceClassInfoKey> storeSkillRaceClassInfo(
    SkillRaceClassInfoEntity skillRaceClassInfo,
  ) async {
    await _beforeStore(skillRaceClassInfo);
    final json = prepareWriteJson(skillRaceClassInfo.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(
          SkillRaceClassInfoKey.fromEntity(skillRaceClassInfo),
        ),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = skillRaceClassInfo.copyWith(
        id: await _nextSequence(skillRaceClassInfo),
      );
      await _beforeStore(retried);
      try {
        await trackActivityWrite(
          _table,
          afterKey: activityKey(SkillRaceClassInfoKey.fromEntity(retried)),
          write: () => laconic.table(_table).insert([
            prepareWriteJson(retried.toJson()),
          ]),
        );
        return SkillRaceClassInfoKey.fromEntity(retried);
      } catch (retryError) {
        if (MysqlErrorUtil.isDuplicateEntry(retryError)) {
          throw DuplicateKeyException(
            'duplicate key in foxy.dbc_skill_race_class_info',
          );
        }
        rethrow;
      }
    }
    return SkillRaceClassInfoKey.fromEntity(skillRaceClassInfo);
  }

  Future<void> updateSkillRaceClassInfo(
    SkillRaceClassInfoKey originalKey,
    SkillRaceClassInfoEntity skillRaceClassInfo,
  ) async {
    await _beforeUpdate(originalKey, skillRaceClassInfo);
    final values = skillRaceClassInfo.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(
          SkillRaceClassInfoKey.fromEntity(skillRaceClassInfo),
        ),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException(
          'duplicate key in foxy.dbc_skill_race_class_info',
        );
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException(
        'foxy.dbc_skill_race_class_info record not found',
      );
    }
  }

  Future<void> _beforeDestroy(SkillRaceClassInfoKey key) async {}

  Future<void> _beforeStore(
    SkillRaceClassInfoEntity skillRaceClassInfo,
  ) async {}

  Future<void> _beforeUpdate(
    SkillRaceClassInfoKey originalKey,
    SkillRaceClassInfoEntity skillRaceClassInfo,
  ) async {}

  Future<int> _nextSequence(SkillRaceClassInfoEntity row) async {
    return (await createSkillRaceClassInfo(row.skillId)).id;
  }

  Map<String, Object?> activityKey(SkillRaceClassInfoKey key) => {
    'ID': key.id,
    'SkillID': key.skillId,
  };

  QueryBuilder _whereKey(QueryBuilder builder, SkillRaceClassInfoKey key) {
    var query = builder;
    query = query.where('`ID`', key.id);
    query = query.where('`SkillID`', key.skillId);
    return query;
  }
}
