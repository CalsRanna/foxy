// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'creature_addon_repository.dart';

mixin _CreatureAddonRepositoryMixin on RepositoryMixin {
  String get _table => 'creature_addon';

  Future<void> destroyCreatureAddon(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('creature_addon record not found');
    }
  }

  Future<CreatureAddonEntity?> getCreatureAddon(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return CreatureAddonEntity.fromJson(results.first.toMap());
  }

  Future<int> storeCreatureAddon(CreatureAddonEntity creatureAddon) async {
    _validatePrimaryKey(creatureAddon);
    await _beforeStore(creatureAddon);
    final json = prepareWriteJson(creatureAddon.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(creatureAddon.guid),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      throw DuplicateKeyException('duplicate key in creature_addon');
    }
    return creatureAddon.guid;
  }

  Future<void> updateCreatureAddon(
    int originalKey,
    CreatureAddonEntity creatureAddon,
  ) async {
    _validatePrimaryKey(creatureAddon);
    await _beforeUpdate(originalKey, creatureAddon);
    final values = creatureAddon.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(creatureAddon.guid),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in creature_addon');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('creature_addon record not found');
    }
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(CreatureAddonEntity creatureAddon) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    CreatureAddonEntity creatureAddon,
  ) async {}

  void _validatePrimaryKey(CreatureAddonEntity creatureAddon) {
    if (creatureAddon.guid <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'guid': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`guid`', key);
  }
}
