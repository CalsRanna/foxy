// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'area_trigger_quest_repository.dart';

mixin _AreaTriggerQuestRepositoryMixin on RepositoryMixin {
  String get _table => 'areatrigger_involvedrelation';

  Future<void> destroyAreaTriggerQuest(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException(
        'areatrigger_involvedrelation record not found',
      );
    }
  }

  Future<AreaTriggerQuestEntity?> getAreaTriggerQuest(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return AreaTriggerQuestEntity.fromJson(results.first.toMap());
  }

  Future<int> storeAreaTriggerQuest(
    AreaTriggerQuestEntity areaTriggerQuest,
  ) async {
    _validatePrimaryKey(areaTriggerQuest);
    await _beforeStore(areaTriggerQuest);
    final json = prepareWriteJson(areaTriggerQuest.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(areaTriggerQuest.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      throw DuplicateKeyException(
        'duplicate key in areatrigger_involvedrelation',
      );
    }
    return areaTriggerQuest.id;
  }

  Future<void> updateAreaTriggerQuest(
    int originalKey,
    AreaTriggerQuestEntity areaTriggerQuest,
  ) async {
    _validatePrimaryKey(areaTriggerQuest);
    await _beforeUpdate(originalKey, areaTriggerQuest);
    final values = areaTriggerQuest.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(areaTriggerQuest.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException(
          'duplicate key in areatrigger_involvedrelation',
        );
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException(
        'areatrigger_involvedrelation record not found',
      );
    }
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(AreaTriggerQuestEntity areaTriggerQuest) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    AreaTriggerQuestEntity areaTriggerQuest,
  ) async {}

  void _validatePrimaryKey(AreaTriggerQuestEntity areaTriggerQuest) {
    if (areaTriggerQuest.id <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'id': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`id`', key);
  }
}
