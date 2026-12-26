// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'achievement_reward_repository.dart';

mixin _AchievementRewardRepositoryMixin on RepositoryMixin {
  String get _table => 'achievement_reward';

  Future<void> destroyAchievementReward(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('achievement_reward record not found');
    }
  }

  Future<AchievementRewardEntity?> getAchievementReward(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return AchievementRewardEntity.fromJson(results.first.toMap());
  }

  Future<int> storeAchievementReward(
    AchievementRewardEntity achievementReward,
  ) async {
    _validatePrimaryKey(achievementReward);
    await _beforeStore(achievementReward);
    final json = prepareWriteJson(achievementReward.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(achievementReward.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      throw DuplicateKeyException('duplicate key in achievement_reward');
    }
    return achievementReward.id;
  }

  Future<void> updateAchievementReward(
    int originalKey,
    AchievementRewardEntity achievementReward,
  ) async {
    _validatePrimaryKey(achievementReward);
    await _beforeUpdate(originalKey, achievementReward);
    final values = achievementReward.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(achievementReward.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in achievement_reward');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('achievement_reward record not found');
    }
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(AchievementRewardEntity achievementReward) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    AchievementRewardEntity achievementReward,
  ) async {}

  void _validatePrimaryKey(AchievementRewardEntity achievementReward) {
    if (achievementReward.id <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'ID': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`ID`', key);
  }
}
