// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'area_trigger_tavern_repository.dart';

mixin _AreaTriggerTavernRepositoryMixin on RepositoryMixin {
  String get _table => 'areatrigger_tavern';

  Future<void> destroyAreaTriggerTavern(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('areatrigger_tavern record not found');
    }
  }

  Future<AreaTriggerTavernEntity?> getAreaTriggerTavern(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return AreaTriggerTavernEntity.fromJson(results.first.toMap());
  }

  Future<int> storeAreaTriggerTavern(
    AreaTriggerTavernEntity areaTriggerTavern,
  ) async {
    _validatePrimaryKey(areaTriggerTavern);
    await _beforeStore(areaTriggerTavern);
    final json = prepareWriteJson(areaTriggerTavern.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(areaTriggerTavern.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      throw DuplicateKeyException('duplicate key in areatrigger_tavern');
    }
    return areaTriggerTavern.id;
  }

  Future<void> updateAreaTriggerTavern(
    int originalKey,
    AreaTriggerTavernEntity areaTriggerTavern,
  ) async {
    _validatePrimaryKey(areaTriggerTavern);
    await _beforeUpdate(originalKey, areaTriggerTavern);
    final values = areaTriggerTavern.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(areaTriggerTavern.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in areatrigger_tavern');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('areatrigger_tavern record not found');
    }
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(AreaTriggerTavernEntity areaTriggerTavern) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    AreaTriggerTavernEntity areaTriggerTavern,
  ) async {}

  void _validatePrimaryKey(AreaTriggerTavernEntity areaTriggerTavern) {
    if (areaTriggerTavern.id <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'id': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`id`', key);
  }
}
