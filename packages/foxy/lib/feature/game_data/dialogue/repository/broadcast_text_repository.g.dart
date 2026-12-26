// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'broadcast_text_repository.dart';

final class BroadcastTextFilter {
  final int id;
  final String text;

  const BroadcastTextFilter({this.id = 0, this.text = ''});

  factory BroadcastTextFilter.fromJson(Map<String, dynamic> json) {
    return BroadcastTextFilter(
      id: (json['id'] as num?)?.toInt() ?? 0,
      text: json['text']?.toString() ?? '',
    );
  }

  BroadcastTextFilter copyWith({int? id, String? text}) {
    return BroadcastTextFilter(id: id ?? this.id, text: text ?? this.text);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'text': text};
  }
}

mixin _BroadcastTextRepositoryMixin on RepositoryMixin {
  String get _table => 'broadcast_text';

  Future<int> copyBroadcastText(int key) async {
    final source = await getBroadcastText(key);
    if (source == null) {
      throw RecordNotFoundException('broadcast_text record not found');
    }
    final blank = await createBroadcastText();
    final copied = source.copyWith(id: blank.id);
    return storeBroadcastText(copied);
  }

  Future<int> countBroadcastTexts({BroadcastTextFilter? filter}) async {
    return _applyFilter(laconic.table(_table), filter).count();
  }

  Future<BroadcastTextEntity> createBroadcastText() async {
    return BroadcastTextEntity(id: await nextMaxPlusOne(_table, '`ID`'));
  }

  Future<void> destroyBroadcastText(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('broadcast_text record not found');
    }
  }

  Future<BroadcastTextEntity?> getBroadcastText(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return BroadcastTextEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefBroadcastTextEntity>> getBriefBroadcastTexts({
    int page = 1,
    BroadcastTextFilter? filter,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select([
      '`ID`',
      '`LanguageID`',
      '`MaleText`',
      '`FemaleText`',
    ]);
    builder = _applyFilter(builder, filter);
    builder = builder.orderBy('`ID`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results
        .map((e) => BriefBroadcastTextEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<List<BroadcastTextEntity>> getBroadcastTexts() async {
    var builder = laconic.table(_table).orderBy('`ID`');
    final results = await builder.get();
    return results.map((e) => BroadcastTextEntity.fromJson(e.toMap())).toList();
  }

  Future<int> storeBroadcastText(BroadcastTextEntity broadcastText) async {
    _validatePrimaryKey(broadcastText);
    await _beforeStore(broadcastText);
    final json = prepareWriteJson(broadcastText.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(broadcastText.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = broadcastText.copyWith(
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
          throw DuplicateKeyException('duplicate key in broadcast_text');
        }
        rethrow;
      }
    }
    return broadcastText.id;
  }

  Future<void> updateBroadcastText(
    int originalKey,
    BroadcastTextEntity broadcastText,
  ) async {
    _validatePrimaryKey(broadcastText);
    await _beforeUpdate(originalKey, broadcastText);
    final values = broadcastText.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(broadcastText.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in broadcast_text');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('broadcast_text record not found');
    }
  }

  QueryBuilder _applyFilter(QueryBuilder builder, BroadcastTextFilter? filter) {
    if (filter == null) return builder;
    if (filter.id != 0) {
      builder = builder.where('`bt`.`ID`', filter.id);
    }
    if (filter.text.isNotEmpty) {
      builder = builder.where(
        '`bt`.`MaleText`',
        '%${ParseUtil.escapeLike(filter.text)}%',
        comparator: 'like',
      );
    }
    return builder;
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(BroadcastTextEntity broadcastText) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    BroadcastTextEntity broadcastText,
  ) async {}

  void _validatePrimaryKey(BroadcastTextEntity broadcastText) {
    if (broadcastText.id <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'ID': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`ID`', key);
  }
}
