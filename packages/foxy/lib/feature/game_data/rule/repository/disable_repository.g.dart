// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'disable_repository.dart';

final class DisableFilter {
  final String sourceType;
  final String entry;
  final String comment;

  const DisableFilter({
    this.sourceType = '',
    this.entry = '',
    this.comment = '',
  });

  factory DisableFilter.fromJson(Map<String, dynamic> json) {
    return DisableFilter(
      sourceType: json['sourceType']?.toString() ?? '',
      entry: json['entry']?.toString() ?? '',
      comment: json['comment']?.toString() ?? '',
    );
  }

  DisableFilter copyWith({String? sourceType, String? entry, String? comment}) {
    return DisableFilter(
      sourceType: sourceType ?? this.sourceType,
      entry: entry ?? this.entry,
      comment: comment ?? this.comment,
    );
  }

  Map<String, dynamic> toJson() {
    return {'sourceType': sourceType, 'entry': entry, 'comment': comment};
  }
}

mixin _DisableRepositoryMixin on RepositoryMixin {
  String get _table => 'disables';

  Future<DisableKey> copyDisable(DisableKey key) async {
    final source = await getDisable(key);
    if (source == null) {
      throw RecordNotFoundException('disables record not found');
    }
    final blank = await createDisable();
    final copied = source.copyWith(
      sourceType: blank.sourceType,
      entry: blank.entry,
    );
    await storeDisable(copied);
    return DisableKey.fromEntity(copied);
  }

  Future<int> countDisables({DisableFilter? filter}) async {
    return _applyFilter(laconic.table(_table), filter).count();
  }

  Future<DisableEntity> createDisable() async {
    return DisableEntity(
      sourceType: await nextMaxPlusOne(_table, '`sourceType`'),
      entry: await nextMaxPlusOne(_table, '`entry`'),
    );
  }

  Future<void> destroyDisable(DisableKey key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('disables record not found');
    }
  }

  Future<DisableEntity?> getDisable(DisableKey key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return DisableEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefDisableEntity>> getBriefDisables({
    int page = 1,
    DisableFilter? filter,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select([
      '`sourceType`',
      '`entry`',
      '`flags`',
      '`params_0`',
      '`params_1`',
      '`comment`',
    ]);
    builder = _applyFilter(builder, filter);
    builder = builder.orderBy('`sourceType`').orderBy('`entry`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results.map((e) => BriefDisableEntity.fromJson(e.toMap())).toList();
  }

  Future<List<DisableEntity>> getDisables() async {
    var builder = laconic
        .table(_table)
        .orderBy('`sourceType`')
        .orderBy('`entry`');
    final results = await builder.get();
    return results.map((e) => DisableEntity.fromJson(e.toMap())).toList();
  }

  Future<void> storeDisable(DisableEntity disable) async {
    await _beforeStore(disable);
    final json = prepareWriteJson(disable.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(DisableKey.fromEntity(disable)),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = disable.copyWith(
        entry: await nextMaxPlusOne(
          _table,
          '`entry`',
          where: {'`sourceType`': disable.sourceType},
        ),
      );
      try {
        await trackActivityWrite(
          _table,
          afterKey: activityKey(DisableKey.fromEntity(retried)),
          write: () => laconic.table(_table).insert([
            prepareWriteJson(retried.toJson()),
          ]),
        );
        return;
      } catch (retryError) {
        if (MysqlErrorUtil.isDuplicateEntry(retryError)) {
          throw DuplicateKeyException('duplicate key in disables');
        }
        rethrow;
      }
    }
  }

  Future<void> updateDisable(
    DisableKey originalKey,
    DisableEntity disable,
  ) async {
    await _beforeUpdate(originalKey, disable);
    final values = disable.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(DisableKey.fromEntity(disable)),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in disables');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('disables record not found');
    }
  }

  QueryBuilder _applyFilter(QueryBuilder builder, DisableFilter? filter) {
    if (filter == null) return builder;
    if (filter.sourceType.isNotEmpty) {
      builder = builder.where(
        '`sourceType`',
        '%${ParseUtil.escapeLike(filter.sourceType)}%',
        comparator: 'like',
      );
    }
    if (filter.entry.isNotEmpty) {
      builder = builder.where(
        '`entry`',
        '%${ParseUtil.escapeLike(filter.entry)}%',
        comparator: 'like',
      );
    }
    if (filter.comment.isNotEmpty) {
      builder = builder.where(
        '`comment`',
        '%${ParseUtil.escapeLike(filter.comment)}%',
        comparator: 'like',
      );
    }
    return builder;
  }

  Future<void> _beforeDestroy(DisableKey key) async {}

  Future<void> _beforeStore(DisableEntity disable) async {}

  Future<void> _beforeUpdate(
    DisableKey originalKey,
    DisableEntity disable,
  ) async {}

  Map<String, Object?> activityKey(DisableKey key) => {
    'sourceType': key.sourceType,
    'entry': key.entry,
  };

  QueryBuilder _whereKey(QueryBuilder builder, DisableKey key) {
    var query = builder;
    query = query.where('`sourceType`', key.sourceType);
    query = query.where('`entry`', key.entry);
    return query;
  }
}
