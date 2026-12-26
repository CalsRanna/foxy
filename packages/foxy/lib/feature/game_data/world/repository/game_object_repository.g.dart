// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_object_repository.dart';

final class GameObjectFilter {
  final int guid;
  final int id;
  final String templateName;

  const GameObjectFilter({this.guid = 0, this.id = 0, this.templateName = ''});

  factory GameObjectFilter.fromJson(Map<String, dynamic> json) {
    return GameObjectFilter(
      guid: (json['guid'] as num?)?.toInt() ?? 0,
      id: (json['id'] as num?)?.toInt() ?? 0,
      templateName: json['templateName']?.toString() ?? '',
    );
  }

  GameObjectFilter copyWith({int? guid, int? id, String? templateName}) {
    return GameObjectFilter(
      guid: guid ?? this.guid,
      id: id ?? this.id,
      templateName: templateName ?? this.templateName,
    );
  }

  Map<String, dynamic> toJson() {
    return {'guid': guid, 'id': id, 'templateName': templateName};
  }
}

mixin _GameObjectRepositoryMixin on RepositoryMixin {
  String get _table => 'gameobject';

  Future<int> copyGameObject(int key) async {
    final source = await getGameObject(key);
    if (source == null) {
      throw RecordNotFoundException('gameobject record not found');
    }
    final blank = await createGameObject();
    final copied = source.copyWith(guid: blank.guid);
    return storeGameObject(copied);
  }

  Future<int> countGameObjects({GameObjectFilter? filter}) async {
    return _applyFilter(laconic.table(_table), filter).count();
  }

  Future<GameObjectEntity> createGameObject() async {
    return GameObjectEntity(guid: await nextMaxPlusOne(_table, '`guid`'));
  }

  Future<void> destroyGameObject(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('gameobject record not found');
    }
  }

  Future<GameObjectEntity?> getGameObject(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return GameObjectEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefGameObjectEntity>> getBriefGameObjects({
    int page = 1,
    GameObjectFilter? filter,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select([
      '`guid`',
      '`id`',
      '`map`',
      '`zoneId`',
      '`areaId`',
      '`position_x`',
      '`position_y`',
      '`position_z`',
      '`spawntimesecs`',
    ]);
    builder = _applyFilter(builder, filter);
    builder = builder.orderBy('`guid`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results
        .map((e) => BriefGameObjectEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<List<GameObjectEntity>> getGameObjects() async {
    var builder = laconic.table(_table).orderBy('`guid`');
    final results = await builder.get();
    return results.map((e) => GameObjectEntity.fromJson(e.toMap())).toList();
  }

  Future<int> storeGameObject(GameObjectEntity gameObject) async {
    _validatePrimaryKey(gameObject);
    await _beforeStore(gameObject);
    final json = prepareWriteJson(gameObject.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(gameObject.guid),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = gameObject.copyWith(
        guid: await nextMaxPlusOne(_table, '`guid`'),
      );
      try {
        await trackActivityWrite(
          _table,
          afterKey: activityKey(retried.guid),
          write: () => laconic.table(_table).insert([
            prepareWriteJson(retried.toJson()),
          ]),
        );
        return retried.guid;
      } catch (retryError) {
        if (MysqlErrorUtil.isDuplicateEntry(retryError)) {
          throw DuplicateKeyException('duplicate key in gameobject');
        }
        rethrow;
      }
    }
    return gameObject.guid;
  }

  Future<void> updateGameObject(
    int originalKey,
    GameObjectEntity gameObject,
  ) async {
    _validatePrimaryKey(gameObject);
    await _beforeUpdate(originalKey, gameObject);
    final values = gameObject.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(gameObject.guid),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in gameobject');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('gameobject record not found');
    }
  }

  QueryBuilder _applyFilter(QueryBuilder builder, GameObjectFilter? filter) {
    if (filter == null) return builder;
    if (filter.guid != 0) {
      builder = builder.where('`guid`', filter.guid);
    }
    if (filter.id != 0) {
      builder = builder.where('`id`', filter.id);
    }
    if (filter.templateName.isNotEmpty) {
      builder = builder.where(
        '`t`.`name`',
        '%${ParseUtil.escapeLike(filter.templateName)}%',
        comparator: 'like',
      );
    }
    return builder;
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(GameObjectEntity gameObject) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    GameObjectEntity gameObject,
  ) async {}

  void _validatePrimaryKey(GameObjectEntity gameObject) {
    if (gameObject.guid <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'guid': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`guid`', key);
  }
}
