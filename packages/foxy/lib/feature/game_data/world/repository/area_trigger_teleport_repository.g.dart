// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'area_trigger_teleport_repository.dart';

mixin _AreaTriggerTeleportRepositoryMixin on RepositoryMixin {
  String get _table => 'areatrigger_teleport';

  Future<void> destroyAreaTriggerTeleport(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('areatrigger_teleport record not found');
    }
  }

  Future<AreaTriggerTeleportEntity?> getAreaTriggerTeleport(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return AreaTriggerTeleportEntity.fromJson(results.first.toMap());
  }

  Future<int> storeAreaTriggerTeleport(
    AreaTriggerTeleportEntity areaTriggerTeleport,
  ) async {
    _validatePrimaryKey(areaTriggerTeleport);
    await _beforeStore(areaTriggerTeleport);
    final json = prepareWriteJson(areaTriggerTeleport.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(areaTriggerTeleport.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      throw DuplicateKeyException('duplicate key in areatrigger_teleport');
    }
    return areaTriggerTeleport.id;
  }

  Future<void> updateAreaTriggerTeleport(
    int originalKey,
    AreaTriggerTeleportEntity areaTriggerTeleport,
  ) async {
    _validatePrimaryKey(areaTriggerTeleport);
    await _beforeUpdate(originalKey, areaTriggerTeleport);
    final values = areaTriggerTeleport.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(areaTriggerTeleport.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in areatrigger_teleport');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('areatrigger_teleport record not found');
    }
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(
    AreaTriggerTeleportEntity areaTriggerTeleport,
  ) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    AreaTriggerTeleportEntity areaTriggerTeleport,
  ) async {}

  void _validatePrimaryKey(AreaTriggerTeleportEntity areaTriggerTeleport) {
    if (areaTriggerTeleport.id <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'ID': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`ID`', key);
  }
}
