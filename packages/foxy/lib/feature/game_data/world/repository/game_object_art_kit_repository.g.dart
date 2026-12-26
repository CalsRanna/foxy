// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_object_art_kit_repository.dart';

final class GameObjectArtKitFilter {
  final int id;
  final String path;

  const GameObjectArtKitFilter({this.id = 0, this.path = ''});

  factory GameObjectArtKitFilter.fromJson(Map<String, dynamic> json) {
    return GameObjectArtKitFilter(
      id: (json['id'] as num?)?.toInt() ?? 0,
      path: json['path']?.toString() ?? '',
    );
  }

  GameObjectArtKitFilter copyWith({int? id, String? path}) {
    return GameObjectArtKitFilter(id: id ?? this.id, path: path ?? this.path);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'path': path};
  }
}

mixin _GameObjectArtKitRepositoryMixin on RepositoryMixin {
  String get _table => 'foxy.dbc_game_object_art_kit';

  Future<void> destroyGameObjectArtKit(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException(
        'foxy.dbc_game_object_art_kit record not found',
      );
    }
  }

  Future<GameObjectArtKitEntity?> getGameObjectArtKit(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return GameObjectArtKitEntity.fromJson(results.first.toMap());
  }

  Future<int> storeGameObjectArtKit(
    GameObjectArtKitEntity gameObjectArtKit,
  ) async {
    _validatePrimaryKey(gameObjectArtKit);
    await _beforeStore(gameObjectArtKit);
    final json = prepareWriteJson(gameObjectArtKit.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(gameObjectArtKit.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = gameObjectArtKit.copyWith(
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
            'duplicate key in foxy.dbc_game_object_art_kit',
          );
        }
        rethrow;
      }
    }
    return gameObjectArtKit.id;
  }

  Future<void> updateGameObjectArtKit(
    int originalKey,
    GameObjectArtKitEntity gameObjectArtKit,
  ) async {
    _validatePrimaryKey(gameObjectArtKit);
    await _beforeUpdate(originalKey, gameObjectArtKit);
    final values = gameObjectArtKit.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(gameObjectArtKit.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException(
          'duplicate key in foxy.dbc_game_object_art_kit',
        );
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException(
        'foxy.dbc_game_object_art_kit record not found',
      );
    }
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(GameObjectArtKitEntity gameObjectArtKit) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    GameObjectArtKitEntity gameObjectArtKit,
  ) async {}

  void _validatePrimaryKey(GameObjectArtKitEntity gameObjectArtKit) {
    if (gameObjectArtKit.id <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'ID': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`ID`', key);
  }
}
