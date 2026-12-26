// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_object_addon_repository.dart';

mixin _GameObjectAddonRepositoryMixin on RepositoryMixin {
  String get _table => 'gameobject_addon';

  Future<void> destroyGameObjectAddon(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('gameobject_addon record not found');
    }
  }

  Future<GameObjectAddonEntity?> getGameObjectAddon(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return GameObjectAddonEntity.fromJson(results.first.toMap());
  }

  Future<int> storeGameObjectAddon(
    GameObjectAddonEntity gameObjectAddon,
  ) async {
    _validatePrimaryKey(gameObjectAddon);
    await _beforeStore(gameObjectAddon);
    final json = prepareWriteJson(gameObjectAddon.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(gameObjectAddon.guid),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      throw DuplicateKeyException('duplicate key in gameobject_addon');
    }
    return gameObjectAddon.guid;
  }

  Future<void> updateGameObjectAddon(
    int originalKey,
    GameObjectAddonEntity gameObjectAddon,
  ) async {
    _validatePrimaryKey(gameObjectAddon);
    await _beforeUpdate(originalKey, gameObjectAddon);
    final values = gameObjectAddon.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(gameObjectAddon.guid),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in gameobject_addon');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('gameobject_addon record not found');
    }
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(GameObjectAddonEntity gameObjectAddon) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    GameObjectAddonEntity gameObjectAddon,
  ) async {}

  void _validatePrimaryKey(GameObjectAddonEntity gameObjectAddon) {
    if (gameObjectAddon.guid <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'guid': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`guid`', key);
  }
}
