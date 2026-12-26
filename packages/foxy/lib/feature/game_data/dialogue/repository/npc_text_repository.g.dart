// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'npc_text_repository.dart';

final class NpcTextFilter {
  final int id;
  final String text;

  const NpcTextFilter({this.id = 0, this.text = ''});

  factory NpcTextFilter.fromJson(Map<String, dynamic> json) {
    return NpcTextFilter(
      id: (json['id'] as num?)?.toInt() ?? 0,
      text: json['text']?.toString() ?? '',
    );
  }

  NpcTextFilter copyWith({int? id, String? text}) {
    return NpcTextFilter(id: id ?? this.id, text: text ?? this.text);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'text': text};
  }
}

mixin _NpcTextRepositoryMixin on RepositoryMixin {
  String get _table => 'npc_text';

  Future<int> copyNpcText(int key) async {
    final source = await getNpcText(key);
    if (source == null) {
      throw RecordNotFoundException('npc_text record not found');
    }
    final blank = await createNpcText();
    final copied = source.copyWith(id: blank.id);
    return storeNpcText(copied);
  }

  Future<int> countNpcTexts({NpcTextFilter? filter}) async {
    return _applyFilter(laconic.table(_table), filter).count();
  }

  Future<NpcTextEntity> createNpcText() async {
    return NpcTextEntity(id: await nextMaxPlusOne(_table, '`ID`'));
  }

  Future<void> destroyNpcText(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('npc_text record not found');
    }
  }

  Future<NpcTextEntity?> getNpcText(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return NpcTextEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefNpcTextEntity>> getBriefNpcTexts({
    int page = 1,
    NpcTextFilter? filter,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select(['`ID`']);
    builder = _applyFilter(builder, filter);
    builder = builder.orderBy('`ID`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results.map((e) => BriefNpcTextEntity.fromJson(e.toMap())).toList();
  }

  Future<List<NpcTextEntity>> getNpcTexts() async {
    var builder = laconic.table(_table).orderBy('`ID`');
    final results = await builder.get();
    return results.map((e) => NpcTextEntity.fromJson(e.toMap())).toList();
  }

  Future<int> storeNpcText(NpcTextEntity npcText) async {
    _validatePrimaryKey(npcText);
    await _beforeStore(npcText);
    final json = prepareWriteJson(npcText.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(npcText.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = npcText.copyWith(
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
          throw DuplicateKeyException('duplicate key in npc_text');
        }
        rethrow;
      }
    }
    return npcText.id;
  }

  Future<void> updateNpcText(int originalKey, NpcTextEntity npcText) async {
    _validatePrimaryKey(npcText);
    await _beforeUpdate(originalKey, npcText);
    final values = npcText.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(npcText.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in npc_text');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('npc_text record not found');
    }
  }

  QueryBuilder _applyFilter(QueryBuilder builder, NpcTextFilter? filter) {
    if (filter == null) return builder;
    if (filter.id != 0) {
      builder = builder.where('`ID`', filter.id);
    }
    if (filter.text.isNotEmpty) {
      builder = builder.where(
        '`text0_0`',
        '%${ParseUtil.escapeLike(filter.text)}%',
        comparator: 'like',
      );
    }
    return builder;
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(NpcTextEntity npcText) async {}

  Future<void> _beforeUpdate(int originalKey, NpcTextEntity npcText) async {}

  void _validatePrimaryKey(NpcTextEntity npcText) {
    if (npcText.id <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'ID': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`ID`', key);
  }
}
