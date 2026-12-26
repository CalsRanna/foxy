// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quest_offer_reward_repository.dart';

mixin _QuestOfferRewardRepositoryMixin on RepositoryMixin {
  String get _table => 'quest_offer_reward';

  Future<void> destroyQuestOfferReward(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('quest_offer_reward record not found');
    }
  }

  Future<QuestOfferRewardEntity?> getQuestOfferReward(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return QuestOfferRewardEntity.fromJson(results.first.toMap());
  }

  Future<int> storeQuestOfferReward(
    QuestOfferRewardEntity questOfferReward,
  ) async {
    _validatePrimaryKey(questOfferReward);
    await _beforeStore(questOfferReward);
    final json = prepareWriteJson(questOfferReward.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(questOfferReward.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      throw DuplicateKeyException('duplicate key in quest_offer_reward');
    }
    return questOfferReward.id;
  }

  Future<void> updateQuestOfferReward(
    int originalKey,
    QuestOfferRewardEntity questOfferReward,
  ) async {
    _validatePrimaryKey(questOfferReward);
    await _beforeUpdate(originalKey, questOfferReward);
    final values = questOfferReward.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(questOfferReward.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in quest_offer_reward');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('quest_offer_reward record not found');
    }
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(QuestOfferRewardEntity questOfferReward) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    QuestOfferRewardEntity questOfferReward,
  ) async {}

  void _validatePrimaryKey(QuestOfferRewardEntity questOfferReward) {
    if (questOfferReward.id <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'ID': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`ID`', key);
  }
}
