// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'skill_line_ability_repository.dart';

mixin _SkillLineAbilityRepositoryMixin on RepositoryMixin {
  String get _table => 'foxy.dbc_skill_line_ability';

  Future<SkillLineAbilityKey> copySkillLineAbility(
    SkillLineAbilityKey key,
  ) async {
    final source = await getSkillLineAbility(key);
    if (source == null) {
      throw RecordNotFoundException(
        'foxy.dbc_skill_line_ability record not found',
      );
    }
    final blank = await createSkillLineAbility(source.skillLine);
    final copied = source.copyWith(id: blank.id, skillLine: blank.skillLine);
    return storeSkillLineAbility(copied);
  }

  Future<int> countSkillLineAbilities(int skillLine) {
    return laconic.table(_table).where('`SkillLine`', skillLine).count();
  }

  Future<SkillLineAbilityEntity> createSkillLineAbility(int skillLine) async {
    return SkillLineAbilityEntity(
      skillLine: skillLine,
      id: await nextMaxPlusOne(
        _table,
        '`ID`',
        where: {'`SkillLine`': skillLine},
      ),
    );
  }

  Future<void> destroySkillLineAbility(SkillLineAbilityKey key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException(
        'foxy.dbc_skill_line_ability record not found',
      );
    }
  }

  Future<SkillLineAbilityEntity?> getSkillLineAbility(
    SkillLineAbilityKey key,
  ) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return SkillLineAbilityEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefSkillLineAbilityEntity>> getBriefSkillLineAbilities(
    int skillLine, {
    int page = 1,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select([
      '`ID`',
      '`SkillLine`',
      '`Spell`',
      '`MinSkillLineRank`',
      '`AcquireMethod`',
    ]);
    builder = builder.where('`SkillLine`', skillLine);
    builder = builder.orderBy('`ID`').orderBy('`SkillLine`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results
        .map((e) => BriefSkillLineAbilityEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<SkillLineAbilityKey> storeSkillLineAbility(
    SkillLineAbilityEntity skillLineAbility,
  ) async {
    await _beforeStore(skillLineAbility);
    final json = prepareWriteJson(skillLineAbility.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(SkillLineAbilityKey.fromEntity(skillLineAbility)),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = skillLineAbility.copyWith(
        id: await _nextSequence(skillLineAbility),
      );
      await _beforeStore(retried);
      try {
        await trackActivityWrite(
          _table,
          afterKey: activityKey(SkillLineAbilityKey.fromEntity(retried)),
          write: () => laconic.table(_table).insert([
            prepareWriteJson(retried.toJson()),
          ]),
        );
        return SkillLineAbilityKey.fromEntity(retried);
      } catch (retryError) {
        if (MysqlErrorUtil.isDuplicateEntry(retryError)) {
          throw DuplicateKeyException(
            'duplicate key in foxy.dbc_skill_line_ability',
          );
        }
        rethrow;
      }
    }
    return SkillLineAbilityKey.fromEntity(skillLineAbility);
  }

  Future<void> updateSkillLineAbility(
    SkillLineAbilityKey originalKey,
    SkillLineAbilityEntity skillLineAbility,
  ) async {
    await _beforeUpdate(originalKey, skillLineAbility);
    final values = skillLineAbility.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(SkillLineAbilityKey.fromEntity(skillLineAbility)),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException(
          'duplicate key in foxy.dbc_skill_line_ability',
        );
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException(
        'foxy.dbc_skill_line_ability record not found',
      );
    }
  }

  Future<void> _beforeDestroy(SkillLineAbilityKey key) async {}

  Future<void> _beforeStore(SkillLineAbilityEntity skillLineAbility) async {}

  Future<void> _beforeUpdate(
    SkillLineAbilityKey originalKey,
    SkillLineAbilityEntity skillLineAbility,
  ) async {}

  Future<int> _nextSequence(SkillLineAbilityEntity row) async {
    return (await createSkillLineAbility(row.skillLine)).id;
  }

  Map<String, Object?> activityKey(SkillLineAbilityKey key) => {
    'ID': key.id,
    'SkillLine': key.skillLine,
  };

  QueryBuilder _whereKey(QueryBuilder builder, SkillLineAbilityKey key) {
    var query = builder;
    query = query.where('`ID`', key.id);
    query = query.where('`SkillLine`', key.skillLine);
    return query;
  }
}
