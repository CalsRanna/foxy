// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'creature_text_repository.dart';

final class CreatureTextFilter {
  final String creatureId;
  final String text;
  final String comment;

  const CreatureTextFilter({
    this.creatureId = '',
    this.text = '',
    this.comment = '',
  });

  factory CreatureTextFilter.fromJson(Map<String, dynamic> json) {
    return CreatureTextFilter(
      creatureId: json['creatureId']?.toString() ?? '',
      text: json['text']?.toString() ?? '',
      comment: json['comment']?.toString() ?? '',
    );
  }

  CreatureTextFilter copyWith({
    String? creatureId,
    String? text,
    String? comment,
  }) {
    return CreatureTextFilter(
      creatureId: creatureId ?? this.creatureId,
      text: text ?? this.text,
      comment: comment ?? this.comment,
    );
  }

  Map<String, dynamic> toJson() {
    return {'creatureId': creatureId, 'text': text, 'comment': comment};
  }
}

mixin _CreatureTextRepositoryMixin on RepositoryMixin {
  String get _table => 'creature_text';

  Future<CreatureTextKey> copyCreatureText(CreatureTextKey key) async {
    final source = await getCreatureText(key);
    if (source == null) {
      throw RecordNotFoundException('creature_text record not found');
    }
    final blank = await createCreatureText();
    final copied = source.copyWith(
      creatureId: blank.creatureId,
      groupId: blank.groupId,
      id: blank.id,
    );
    await storeCreatureText(copied);
    return CreatureTextKey.fromEntity(copied);
  }

  Future<int> countCreatureTexts({CreatureTextFilter? filter}) async {
    return _applyFilter(laconic.table(_table), filter).count();
  }

  Future<CreatureTextEntity> createCreatureText() async {
    return CreatureTextEntity(
      creatureId: await nextMaxPlusOne(_table, '`CreatureID`'),
      groupId: await nextMaxPlusOne(_table, '`GroupID`'),
      id: await nextMaxPlusOne(_table, '`ID`'),
    );
  }

  Future<void> destroyCreatureText(CreatureTextKey key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('creature_text record not found');
    }
  }

  Future<CreatureTextEntity?> getCreatureText(CreatureTextKey key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return CreatureTextEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefCreatureTextEntity>> getBriefCreatureTexts({
    int page = 1,
    CreatureTextFilter? filter,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select([
      '`CreatureID`',
      '`GroupID`',
      '`ID`',
      '`Text`',
      '`Type`',
      '`Language`',
      '`Probability`',
      '`BroadcastTextId`',
      '`comment`',
    ]);
    builder = _applyFilter(builder, filter);
    builder = builder
        .orderBy('`CreatureID`')
        .orderBy('`GroupID`')
        .orderBy('`ID`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results
        .map((e) => BriefCreatureTextEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<List<CreatureTextEntity>> getCreatureTexts() async {
    var builder = laconic
        .table(_table)
        .orderBy('`CreatureID`')
        .orderBy('`GroupID`')
        .orderBy('`ID`');
    final results = await builder.get();
    return results.map((e) => CreatureTextEntity.fromJson(e.toMap())).toList();
  }

  Future<void> storeCreatureText(CreatureTextEntity creatureText) async {
    await _beforeStore(creatureText);
    final json = prepareWriteJson(creatureText.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(CreatureTextKey.fromEntity(creatureText)),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = creatureText.copyWith(
        id: await nextMaxPlusOne(
          _table,
          '`ID`',
          where: {
            '`CreatureID`': creatureText.creatureId,
            '`GroupID`': creatureText.groupId,
          },
        ),
      );
      try {
        await trackActivityWrite(
          _table,
          afterKey: activityKey(CreatureTextKey.fromEntity(retried)),
          write: () => laconic.table(_table).insert([
            prepareWriteJson(retried.toJson()),
          ]),
        );
        return;
      } catch (retryError) {
        if (MysqlErrorUtil.isDuplicateEntry(retryError)) {
          throw DuplicateKeyException('duplicate key in creature_text');
        }
        rethrow;
      }
    }
  }

  Future<void> updateCreatureText(
    CreatureTextKey originalKey,
    CreatureTextEntity creatureText,
  ) async {
    await _beforeUpdate(originalKey, creatureText);
    final values = creatureText.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(CreatureTextKey.fromEntity(creatureText)),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in creature_text');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('creature_text record not found');
    }
  }

  QueryBuilder _applyFilter(QueryBuilder builder, CreatureTextFilter? filter) {
    if (filter == null) return builder;
    if (filter.creatureId.isNotEmpty) {
      builder = builder.where(
        '`ct`.`CreatureID`',
        '%${ParseUtil.escapeLike(filter.creatureId)}%',
        comparator: 'like',
      );
    }
    if (filter.text.isNotEmpty) {
      builder = builder.where(
        '`ct`.`Text`',
        '%${ParseUtil.escapeLike(filter.text)}%',
        comparator: 'like',
      );
    }
    if (filter.comment.isNotEmpty) {
      builder = builder.where(
        '`ct`.`comment`',
        '%${ParseUtil.escapeLike(filter.comment)}%',
        comparator: 'like',
      );
    }
    return builder;
  }

  Future<void> _beforeDestroy(CreatureTextKey key) async {}

  Future<void> _beforeStore(CreatureTextEntity creatureText) async {}

  Future<void> _beforeUpdate(
    CreatureTextKey originalKey,
    CreatureTextEntity creatureText,
  ) async {}

  Map<String, Object?> activityKey(CreatureTextKey key) => {
    'CreatureID': key.creatureId,
    'GroupID': key.groupId,
    'ID': key.id,
  };

  QueryBuilder _whereKey(QueryBuilder builder, CreatureTextKey key) {
    var query = builder;
    query = query.where('`CreatureID`', key.creatureId);
    query = query.where('`GroupID`', key.groupId);
    query = query.where('`ID`', key.id);
    return query;
  }
}
