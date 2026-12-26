// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'achievement_criteria_repository.dart';

mixin _AchievementCriteriaRepositoryMixin
    on RepositoryMixin, DbcLocaleRepositoryMixin {
  String get _table => 'foxy.dbc_achievement_criteria';

  Future<AchievementCriteriaKey> copyAchievementCriteria(
    AchievementCriteriaKey key,
  ) async {
    final source = await getAchievementCriteria(key);
    if (source == null) {
      throw RecordNotFoundException(
        'foxy.dbc_achievement_criteria record not found',
      );
    }
    final blank = await createAchievementCriteria(source.achievementId);
    final copied = source.copyWith(
      id: blank.id,
      achievementId: blank.achievementId,
    );
    return storeAchievementCriteria(copied);
  }

  Future<int> countAchievementCriterias(int achievementId) {
    return laconic
        .table(_table)
        .where('`Achievement_ID`', achievementId)
        .count();
  }

  Future<AchievementCriteriaEntity> createAchievementCriteria(
    int achievementId,
  ) async {
    return AchievementCriteriaEntity(
      achievementId: achievementId,
      id: await nextMaxPlusOne(
        _table,
        '`ID`',
        where: {'`Achievement_ID`': achievementId},
      ),
    );
  }

  Future<void> destroyAchievementCriteria(AchievementCriteriaKey key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException(
        'foxy.dbc_achievement_criteria record not found',
      );
    }
  }

  Future<AchievementCriteriaEntity?> getAchievementCriteria(
    AchievementCriteriaKey key,
  ) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return AchievementCriteriaEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefAchievementCriteriaEntity>> getBriefAchievementCriterias(
    int achievementId, {
    int page = 1,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select([
      '`ID`',
      '`Achievement_ID`',
      '`Type`',
      '`Asset_ID`',
      '`Quantity`',
      '`Description_lang_zhCN`',
      '`Ui_order`',
    ]);
    builder = builder.where('`Achievement_ID`', achievementId);
    builder = builder.orderBy('`ID`').orderBy('`Achievement_ID`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results
        .map((e) => BriefAchievementCriteriaEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<List<DbcLocaleFieldValue>> getAchievementCriteriaLocales(
    int id,
    DbcLocaleFieldDefinition field,
  ) => loadDbcLocaleField(id, field);

  Future<AchievementCriteriaKey> storeAchievementCriteria(
    AchievementCriteriaEntity achievementCriteria,
  ) async {
    await _beforeStore(achievementCriteria);
    final json = prepareWriteJson(achievementCriteria.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(
          AchievementCriteriaKey.fromEntity(achievementCriteria),
        ),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = achievementCriteria.copyWith(
        id: await _nextSequence(achievementCriteria),
      );
      await _beforeStore(retried);
      try {
        await trackActivityWrite(
          _table,
          afterKey: activityKey(AchievementCriteriaKey.fromEntity(retried)),
          write: () => laconic.table(_table).insert([
            prepareWriteJson(retried.toJson()),
          ]),
        );
        return AchievementCriteriaKey.fromEntity(retried);
      } catch (retryError) {
        if (MysqlErrorUtil.isDuplicateEntry(retryError)) {
          throw DuplicateKeyException(
            'duplicate key in foxy.dbc_achievement_criteria',
          );
        }
        rethrow;
      }
    }
    return AchievementCriteriaKey.fromEntity(achievementCriteria);
  }

  Future<void> updateAchievementCriteria(
    AchievementCriteriaKey originalKey,
    AchievementCriteriaEntity achievementCriteria,
  ) async {
    await _beforeUpdate(originalKey, achievementCriteria);
    final values = achievementCriteria.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(
          AchievementCriteriaKey.fromEntity(achievementCriteria),
        ),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException(
          'duplicate key in foxy.dbc_achievement_criteria',
        );
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException(
        'foxy.dbc_achievement_criteria record not found',
      );
    }
  }

  Future<void> updateAchievementCriteriaLocales(
    int id,
    DbcLocaleFieldDefinition field,
    List<DbcLocaleFieldValue> locales,
  ) => updateDbcLocaleField(id, field, locales);

  Future<void> _beforeDestroy(AchievementCriteriaKey key) async {}

  Future<void> _beforeStore(
    AchievementCriteriaEntity achievementCriteria,
  ) async {}

  Future<void> _beforeUpdate(
    AchievementCriteriaKey originalKey,
    AchievementCriteriaEntity achievementCriteria,
  ) async {}

  Future<int> _nextSequence(AchievementCriteriaEntity row) async {
    return (await createAchievementCriteria(row.achievementId)).id;
  }

  Map<String, Object?> activityKey(AchievementCriteriaKey key) => {
    'ID': key.id,
    'Achievement_ID': key.achievementId,
  };

  QueryBuilder _whereKey(QueryBuilder builder, AchievementCriteriaKey key) {
    var query = builder;
    query = query.where('`ID`', key.id);
    query = query.where('`Achievement_ID`', key.achievementId);
    return query;
  }
}
