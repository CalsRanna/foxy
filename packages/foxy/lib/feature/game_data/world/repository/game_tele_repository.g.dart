// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_tele_repository.dart';

final class GameTeleFilter {
  final int id;
  final String name;
  final String map;

  const GameTeleFilter({this.id = 0, this.name = '', this.map = ''});

  factory GameTeleFilter.fromJson(Map<String, dynamic> json) {
    return GameTeleFilter(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['name']?.toString() ?? '',
      map: json['map']?.toString() ?? '',
    );
  }

  GameTeleFilter copyWith({int? id, String? name, String? map}) {
    return GameTeleFilter(
      id: id ?? this.id,
      name: name ?? this.name,
      map: map ?? this.map,
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'map': map};
  }
}

mixin _GameTeleRepositoryMixin on RepositoryMixin {
  String get _table => 'game_tele';

  Future<int> copyGameTele(int key) async {
    final source = await getGameTele(key);
    if (source == null) {
      throw RecordNotFoundException('game_tele record not found');
    }
    final blank = await createGameTele();
    final copied = source.copyWith(id: blank.id);
    return storeGameTele(copied);
  }

  Future<int> countGameTeles({GameTeleFilter? filter}) async {
    return _applyFilter(laconic.table(_table), filter).count();
  }

  Future<GameTeleEntity> createGameTele() async {
    return GameTeleEntity(id: await nextMaxPlusOne(_table, '`id`'));
  }

  Future<void> destroyGameTele(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('game_tele record not found');
    }
  }

  Future<GameTeleEntity?> getGameTele(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return GameTeleEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefGameTeleEntity>> getBriefGameTeles({
    int page = 1,
    GameTeleFilter? filter,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select([
      '`id`',
      '`position_x`',
      '`position_y`',
      '`position_z`',
      '`orientation`',
      '`map`',
      '`name`',
    ]);
    builder = _applyFilter(builder, filter);
    builder = builder.orderBy('`id`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results.map((e) => BriefGameTeleEntity.fromJson(e.toMap())).toList();
  }

  Future<List<GameTeleEntity>> getGameTeles() async {
    var builder = laconic.table(_table).orderBy('`id`');
    final results = await builder.get();
    return results.map((e) => GameTeleEntity.fromJson(e.toMap())).toList();
  }

  Future<int> storeGameTele(GameTeleEntity gameTele) async {
    _validatePrimaryKey(gameTele);
    await _beforeStore(gameTele);
    final json = prepareWriteJson(gameTele.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(gameTele.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = gameTele.copyWith(
        id: await nextMaxPlusOne(_table, '`id`'),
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
          throw DuplicateKeyException('duplicate key in game_tele');
        }
        rethrow;
      }
    }
    return gameTele.id;
  }

  Future<void> updateGameTele(int originalKey, GameTeleEntity gameTele) async {
    _validatePrimaryKey(gameTele);
    await _beforeUpdate(originalKey, gameTele);
    final values = gameTele.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(gameTele.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in game_tele');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('game_tele record not found');
    }
  }

  QueryBuilder _applyFilter(QueryBuilder builder, GameTeleFilter? filter) {
    if (filter == null) return builder;
    if (filter.id != 0) {
      builder = builder.where('`gt`.`id`', filter.id);
    }
    if (filter.name.isNotEmpty) {
      builder = builder.where(
        '`gt`.`name`',
        '%${ParseUtil.escapeLike(filter.name)}%',
        comparator: 'like',
      );
    }
    if (filter.map.isNotEmpty) {
      builder = builder.where(
        '`m`.`MapName_lang_zhCN`',
        '%${ParseUtil.escapeLike(filter.map)}%',
        comparator: 'like',
      );
    }
    return builder;
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(GameTeleEntity gameTele) async {}

  Future<void> _beforeUpdate(int originalKey, GameTeleEntity gameTele) async {}

  void _validatePrimaryKey(GameTeleEntity gameTele) {
    if (gameTele.id <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'id': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`id`', key);
  }
}
