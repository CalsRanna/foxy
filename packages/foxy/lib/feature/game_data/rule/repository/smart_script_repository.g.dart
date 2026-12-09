// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'smart_script_repository.dart';

final class SmartScriptFilter {
  final String entryOrGuid;
  final String sourceType;
  final String comment;

  const SmartScriptFilter({
    this.entryOrGuid = '',
    this.sourceType = '',
    this.comment = '',
  });

  factory SmartScriptFilter.fromJson(Map<String, dynamic> json) {
    return SmartScriptFilter(
      entryOrGuid: json['entryOrGuid']?.toString() ?? '',
      sourceType: json['sourceType']?.toString() ?? '',
      comment: json['comment']?.toString() ?? '',
    );
  }

  SmartScriptFilter copyWith({
    String? entryOrGuid,
    String? sourceType,
    String? comment,
  }) {
    return SmartScriptFilter(
      entryOrGuid: entryOrGuid ?? this.entryOrGuid,
      sourceType: sourceType ?? this.sourceType,
      comment: comment ?? this.comment,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'entryOrGuid': entryOrGuid,
      'sourceType': sourceType,
      'comment': comment,
    };
  }
}

mixin _SmartScriptRepositoryMixin on RepositoryMixin {
  String get _table => 'smart_scripts';

  Future<SmartScriptKey> copySmartScript(SmartScriptKey key) async {
    final source = await getSmartScript(key);
    if (source == null) {
      throw RecordNotFoundException('smart_scripts record not found');
    }
    final blank = await createSmartScript();
    final copied = source.copyWith(
      entryOrGuid: blank.entryOrGuid,
      sourceType: blank.sourceType,
      id: blank.id,
      link: blank.link,
    );
    await storeSmartScript(copied);
    return SmartScriptKey.fromEntity(copied);
  }

  Future<int> countSmartScripts({SmartScriptFilter? filter}) async {
    return _applyFilter(laconic.table(_table), filter).count();
  }

  Future<SmartScriptEntity> createSmartScript() async {
    return SmartScriptEntity(
      entryOrGuid: await nextMaxPlusOne(_table, '`entryorguid`'),
      sourceType: await nextMaxPlusOne(_table, '`source_type`'),
      id: await nextMaxPlusOne(_table, '`id`'),
      link: await nextMaxPlusOne(_table, '`link`'),
    );
  }

  Future<void> destroySmartScript(SmartScriptKey key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('smart_scripts record not found');
    }
  }

  Future<SmartScriptEntity?> getSmartScript(SmartScriptKey key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return SmartScriptEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefSmartScriptEntity>> getBriefSmartScripts({
    int page = 1,
    SmartScriptFilter? filter,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select([
      '`entryorguid`',
      '`source_type`',
      '`id`',
      '`link`',
      '`event_type`',
      '`action_type`',
      '`target_type`',
      '`comment`',
    ]);
    builder = _applyFilter(builder, filter);
    builder = builder
        .orderBy('`entryorguid`')
        .orderBy('`source_type`')
        .orderBy('`id`')
        .orderBy('`link`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results
        .map((e) => BriefSmartScriptEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<List<SmartScriptEntity>> getSmartScripts() async {
    var builder = laconic
        .table(_table)
        .orderBy('`entryorguid`')
        .orderBy('`source_type`')
        .orderBy('`id`')
        .orderBy('`link`');
    final results = await builder.get();
    return results.map((e) => SmartScriptEntity.fromJson(e.toMap())).toList();
  }

  Future<void> storeSmartScript(SmartScriptEntity smartScript) async {
    await _beforeStore(smartScript);
    final json = prepareWriteJson(smartScript.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(SmartScriptKey.fromEntity(smartScript)),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = smartScript.copyWith(
        id: await nextMaxPlusOne(
          _table,
          '`id`',
          where: {
            '`entryorguid`': smartScript.entryOrGuid,
            '`source_type`': smartScript.sourceType,
          },
        ),
      );
      try {
        await trackActivityWrite(
          _table,
          afterKey: activityKey(SmartScriptKey.fromEntity(retried)),
          write: () => laconic.table(_table).insert([
            prepareWriteJson(retried.toJson()),
          ]),
        );
        return;
      } catch (retryError) {
        if (MysqlErrorUtil.isDuplicateEntry(retryError)) {
          throw DuplicateKeyException('duplicate key in smart_scripts');
        }
        rethrow;
      }
    }
  }

  Future<void> updateSmartScript(
    SmartScriptKey originalKey,
    SmartScriptEntity smartScript,
  ) async {
    await _beforeUpdate(originalKey, smartScript);
    final values = smartScript.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(SmartScriptKey.fromEntity(smartScript)),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in smart_scripts');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('smart_scripts record not found');
    }
  }

  QueryBuilder _applyFilter(QueryBuilder builder, SmartScriptFilter? filter) {
    if (filter == null) return builder;
    if (filter.entryOrGuid.isNotEmpty) {
      builder = builder.where(
        '`entryorguid`',
        '%${ParseUtil.escapeLike(filter.entryOrGuid)}%',
        comparator: 'like',
      );
    }
    if (filter.sourceType.isNotEmpty) {
      builder = builder.where(
        '`source_type`',
        '%${ParseUtil.escapeLike(filter.sourceType)}%',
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

  Future<void> _beforeDestroy(SmartScriptKey key) async {}

  Future<void> _beforeStore(SmartScriptEntity smartScript) async {}

  Future<void> _beforeUpdate(
    SmartScriptKey originalKey,
    SmartScriptEntity smartScript,
  ) async {}

  Map<String, Object?> activityKey(SmartScriptKey key) => {
    'entryorguid': key.entryOrGuid,
    'source_type': key.sourceType,
    'id': key.id,
    'link': key.link,
  };

  QueryBuilder _whereKey(QueryBuilder builder, SmartScriptKey key) {
    var query = builder;
    query = query.where('`entryorguid`', key.entryOrGuid);
    query = query.where('`source_type`', key.sourceType);
    query = query.where('`id`', key.id);
    query = query.where('`link`', key.link);
    return query;
  }
}
