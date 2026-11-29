// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'achievement_reward_locale_repository.dart';

mixin _AchievementRewardLocaleRepositoryMixin on RepositoryMixin {
  String get _table => 'achievement_reward_locale';

  Future<void> destroyAchievementRewardLocale(
    AchievementRewardLocaleKey key,
  ) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException(
        'achievement_reward_locale record not found',
      );
    }
  }

  Future<AchievementRewardLocaleEntity?> getAchievementRewardLocale(
    AchievementRewardLocaleKey key,
  ) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return AchievementRewardLocaleEntity.fromJson(results.first.toMap());
  }

  Future<void> storeAchievementRewardLocale(
    AchievementRewardLocaleEntity achievementRewardLocale,
  ) async {
    await _beforeStore(achievementRewardLocale);
    final json = prepareWriteJson(achievementRewardLocale.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(
          AchievementRewardLocaleKey.fromEntity(achievementRewardLocale),
        ),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = achievementRewardLocale.copyWith(
        id: await nextMaxPlusOne(_table, '`ID`'),
      );
      try {
        await trackActivityWrite(
          _table,
          afterKey: activityKey(AchievementRewardLocaleKey.fromEntity(retried)),
          write: () => laconic.table(_table).insert([
            prepareWriteJson(retried.toJson()),
          ]),
        );
        return;
      } catch (retryError) {
        if (MysqlErrorUtil.isDuplicateEntry(retryError)) {
          throw DuplicateKeyException(
            'duplicate key in achievement_reward_locale',
          );
        }
        rethrow;
      }
    }
  }

  Future<void> updateAchievementRewardLocale(
    AchievementRewardLocaleKey originalKey,
    AchievementRewardLocaleEntity achievementRewardLocale,
  ) async {
    await _beforeUpdate(originalKey, achievementRewardLocale);
    final values = achievementRewardLocale.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(
          AchievementRewardLocaleKey.fromEntity(achievementRewardLocale),
        ),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException(
          'duplicate key in achievement_reward_locale',
        );
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException(
        'achievement_reward_locale record not found',
      );
    }
  }

  Future<void> _beforeDestroy(AchievementRewardLocaleKey key) async {}

  Future<void> _beforeStore(
    AchievementRewardLocaleEntity achievementRewardLocale,
  ) async {}

  Future<void> _beforeUpdate(
    AchievementRewardLocaleKey originalKey,
    AchievementRewardLocaleEntity achievementRewardLocale,
  ) async {}

  Map<String, Object?> activityKey(AchievementRewardLocaleKey key) => {
    'ID': key.id,
    'Locale': key.locale,
  };

  QueryBuilder _whereKey(QueryBuilder builder, AchievementRewardLocaleKey key) {
    var query = builder;
    query = query.where('`ID`', key.id);
    query = query.where('`Locale`', key.locale);
    return query;
  }
}
