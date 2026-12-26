// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_object_display_info_repository.dart';

final class GameObjectDisplayInfoFilter {
  final int id;
  final String modelName;

  const GameObjectDisplayInfoFilter({this.id = 0, this.modelName = ''});

  factory GameObjectDisplayInfoFilter.fromJson(Map<String, dynamic> json) {
    return GameObjectDisplayInfoFilter(
      id: (json['id'] as num?)?.toInt() ?? 0,
      modelName: json['modelName']?.toString() ?? '',
    );
  }

  GameObjectDisplayInfoFilter copyWith({int? id, String? modelName}) {
    return GameObjectDisplayInfoFilter(
      id: id ?? this.id,
      modelName: modelName ?? this.modelName,
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'modelName': modelName};
  }
}

mixin _GameObjectDisplayInfoRepositoryMixin on RepositoryMixin {
  String get _table => 'foxy.dbc_game_object_display_info';

  Future<void> destroyGameObjectDisplayInfo(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException(
        'foxy.dbc_game_object_display_info record not found',
      );
    }
  }

  Future<GameObjectDisplayInfoEntity?> getGameObjectDisplayInfo(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return GameObjectDisplayInfoEntity.fromJson(results.first.toMap());
  }

  Future<int> storeGameObjectDisplayInfo(
    GameObjectDisplayInfoEntity gameObjectDisplayInfo,
  ) async {
    _validatePrimaryKey(gameObjectDisplayInfo);
    await _beforeStore(gameObjectDisplayInfo);
    final json = prepareWriteJson(gameObjectDisplayInfo.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(gameObjectDisplayInfo.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = gameObjectDisplayInfo.copyWith(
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
            'duplicate key in foxy.dbc_game_object_display_info',
          );
        }
        rethrow;
      }
    }
    return gameObjectDisplayInfo.id;
  }

  Future<void> updateGameObjectDisplayInfo(
    int originalKey,
    GameObjectDisplayInfoEntity gameObjectDisplayInfo,
  ) async {
    _validatePrimaryKey(gameObjectDisplayInfo);
    await _beforeUpdate(originalKey, gameObjectDisplayInfo);
    final values = gameObjectDisplayInfo.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(gameObjectDisplayInfo.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException(
          'duplicate key in foxy.dbc_game_object_display_info',
        );
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException(
        'foxy.dbc_game_object_display_info record not found',
      );
    }
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(
    GameObjectDisplayInfoEntity gameObjectDisplayInfo,
  ) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    GameObjectDisplayInfoEntity gameObjectDisplayInfo,
  ) async {}

  void _validatePrimaryKey(GameObjectDisplayInfoEntity gameObjectDisplayInfo) {
    if (gameObjectDisplayInfo.id <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'ID': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`ID`', key);
  }
}
