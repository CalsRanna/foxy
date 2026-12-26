// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quest_faction_reward_repository.dart';

final class QuestFactionRewardFilter {
  final int id;

  const QuestFactionRewardFilter({this.id = 0});

  factory QuestFactionRewardFilter.fromJson(Map<String, dynamic> json) {
    return QuestFactionRewardFilter(id: (json['id'] as num?)?.toInt() ?? 0);
  }

  QuestFactionRewardFilter copyWith({int? id}) {
    return QuestFactionRewardFilter(id: id ?? this.id);
  }

  Map<String, dynamic> toJson() {
    return {'id': id};
  }
}

mixin _QuestFactionRewardRepositoryMixin on RepositoryMixin {
  String get _table => 'foxy.dbc_quest_faction_reward';

  Future<int> copyQuestFactionReward(int key) async {
    final source = await getQuestFactionReward(key);
    if (source == null) {
      throw RecordNotFoundException(
        'foxy.dbc_quest_faction_reward record not found',
      );
    }
    final blank = await createQuestFactionReward();
    final copied = source.copyWith(id: blank.id);
    return storeQuestFactionReward(copied);
  }

  Future<int> countQuestFactionRewards({
    QuestFactionRewardFilter? filter,
  }) async {
    return _applyFilter(laconic.table(_table), filter).count();
  }

  Future<QuestFactionRewardEntity> createQuestFactionReward() async {
    return QuestFactionRewardEntity(id: await nextMaxPlusOne(_table, '`ID`'));
  }

  Future<void> destroyQuestFactionReward(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException(
        'foxy.dbc_quest_faction_reward record not found',
      );
    }
  }

  Future<QuestFactionRewardEntity?> getQuestFactionReward(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return QuestFactionRewardEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefQuestFactionRewardEntity>> getBriefQuestFactionRewards({
    int page = 1,
    QuestFactionRewardFilter? filter,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select([
      '`ID`',
      '`Difficulty0`',
      '`Difficulty1`',
      '`Difficulty2`',
      '`Difficulty3`',
      '`Difficulty4`',
      '`Difficulty5`',
      '`Difficulty6`',
      '`Difficulty7`',
      '`Difficulty8`',
      '`Difficulty9`',
    ]);
    builder = _applyFilter(builder, filter);
    builder = builder.orderBy('`ID`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results
        .map((e) => BriefQuestFactionRewardEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<List<QuestFactionRewardEntity>> getQuestFactionRewards() async {
    var builder = laconic.table(_table).orderBy('`ID`');
    final results = await builder.get();
    return results
        .map((e) => QuestFactionRewardEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<int> storeQuestFactionReward(
    QuestFactionRewardEntity questFactionReward,
  ) async {
    _validatePrimaryKey(questFactionReward);
    await _beforeStore(questFactionReward);
    final json = prepareWriteJson(questFactionReward.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(questFactionReward.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = questFactionReward.copyWith(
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
            'duplicate key in foxy.dbc_quest_faction_reward',
          );
        }
        rethrow;
      }
    }
    return questFactionReward.id;
  }

  Future<void> updateQuestFactionReward(
    int originalKey,
    QuestFactionRewardEntity questFactionReward,
  ) async {
    _validatePrimaryKey(questFactionReward);
    await _beforeUpdate(originalKey, questFactionReward);
    final values = questFactionReward.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(questFactionReward.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException(
          'duplicate key in foxy.dbc_quest_faction_reward',
        );
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException(
        'foxy.dbc_quest_faction_reward record not found',
      );
    }
  }

  QueryBuilder _applyFilter(
    QueryBuilder builder,
    QuestFactionRewardFilter? filter,
  ) {
    if (filter == null) return builder;
    if (filter.id != 0) {
      builder = builder.where('`ID`', filter.id);
    }
    return builder;
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(
    QuestFactionRewardEntity questFactionReward,
  ) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    QuestFactionRewardEntity questFactionReward,
  ) async {}

  void _validatePrimaryKey(QuestFactionRewardEntity questFactionReward) {
    if (questFactionReward.id <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'ID': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`ID`', key);
  }
}
