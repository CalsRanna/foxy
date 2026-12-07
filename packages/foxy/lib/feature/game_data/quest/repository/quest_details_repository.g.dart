// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quest_details_repository.dart';

mixin _QuestDetailsRepositoryMixin on RepositoryMixin {
  String get _table => 'quest_details';

  Future<void> destroyQuestDetails(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('quest_details record not found');
    }
  }

  Future<QuestDetailsEntity?> getQuestDetails(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return QuestDetailsEntity.fromJson(results.first.toMap());
  }

  Future<int> storeQuestDetails(QuestDetailsEntity questDetails) async {
    if (questDetails.id <= 0) {
      throw InvalidPrimaryKeyException(
        'primary key must be assigned before store',
      );
    }
    await _beforeStore(questDetails);
    final json = prepareWriteJson(questDetails.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(questDetails.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = questDetails.copyWith(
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
          throw DuplicateKeyException('duplicate key in quest_details');
        }
        rethrow;
      }
    }
    return questDetails.id;
  }

  Future<void> updateQuestDetails(
    int originalKey,
    QuestDetailsEntity questDetails,
  ) async {
    await _beforeUpdate(originalKey, questDetails);
    final values = questDetails.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(questDetails.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in quest_details');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('quest_details record not found');
    }
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(QuestDetailsEntity questDetails) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    QuestDetailsEntity questDetails,
  ) async {}

  Map<String, Object?> activityKey(int key) => {'ID': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`ID`', key);
  }
}
