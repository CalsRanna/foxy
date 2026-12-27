// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'area_trigger_repository.dart';

final class AreaTriggerFilter {
  final int entry;
  final String map;

  const AreaTriggerFilter({this.entry = 0, this.map = ''});

  AreaTriggerFilter copyWith({int? entry, String? map}) {
    return AreaTriggerFilter(entry: entry ?? this.entry, map: map ?? this.map);
  }

  Map<String, dynamic> toJson() {
    return {'entry': entry, 'map': map};
  }
}

mixin _AreaTriggerRepositoryMixin on RepositoryMixin {
  String get _table => 'areatrigger';

  Future<int> copyAreaTrigger(int key) async {
    final source = await getAreaTrigger(key);
    if (source == null) {
      throw RecordNotFoundException('areatrigger record not found');
    }
    final blank = await createAreaTrigger();
    final copied = source.copyWith(entry: blank.entry);
    return storeAreaTrigger(copied);
  }

  Future<int> countAreaTriggers({AreaTriggerFilter? filter}) async {
    return _applyFilter(laconic.table(_table), filter).count();
  }

  Future<AreaTriggerEntity> createAreaTrigger() async {
    return AreaTriggerEntity(entry: await nextMaxPlusOne(_table, '`entry`'));
  }

  Future<void> destroyAreaTrigger(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('areatrigger record not found');
    }
  }

  Future<AreaTriggerEntity?> getAreaTrigger(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return AreaTriggerEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefAreaTriggerEntity>> getBriefAreaTriggers({
    int page = 1,
    AreaTriggerFilter? filter,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select([
      '`entry`',
      '`map`',
      '`x`',
      '`y`',
      '`z`',
      '`radius`',
    ]);
    builder = _applyFilter(builder, filter);
    builder = builder.orderBy('`entry`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results
        .map((e) => BriefAreaTriggerEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<int> storeAreaTrigger(AreaTriggerEntity areaTrigger) async {
    _validatePrimaryKey(areaTrigger);
    await _beforeStore(areaTrigger);
    final json = prepareWriteJson(areaTrigger.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(areaTrigger.entry),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = areaTrigger.copyWith(
        entry: await nextMaxPlusOne(_table, '`entry`'),
      );
      try {
        await trackActivityWrite(
          _table,
          afterKey: activityKey(retried.entry),
          write: () => laconic.table(_table).insert([
            prepareWriteJson(retried.toJson()),
          ]),
        );
        return retried.entry;
      } catch (retryError) {
        if (MysqlErrorUtil.isDuplicateEntry(retryError)) {
          throw DuplicateKeyException('duplicate key in areatrigger');
        }
        rethrow;
      }
    }
    return areaTrigger.entry;
  }

  Future<void> updateAreaTrigger(
    int originalKey,
    AreaTriggerEntity areaTrigger,
  ) async {
    _validatePrimaryKey(areaTrigger);
    await _beforeUpdate(originalKey, areaTrigger);
    final values = areaTrigger.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(areaTrigger.entry),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in areatrigger');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('areatrigger record not found');
    }
  }

  QueryBuilder _applyFilter(QueryBuilder builder, AreaTriggerFilter? filter) {
    if (filter == null) return builder;
    if (filter.entry != 0) {
      builder = builder.where('`t`.`entry`', filter.entry);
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

  Future<void> _beforeStore(AreaTriggerEntity areaTrigger) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    AreaTriggerEntity areaTrigger,
  ) async {}

  void _validatePrimaryKey(AreaTriggerEntity areaTrigger) {
    if (areaTrigger.entry <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'entry': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`entry`', key);
  }
}
