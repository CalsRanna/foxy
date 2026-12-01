// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'emote_text_data_repository.dart';

final class EmoteTextDataFilter {
  final String id;
  final String text;

  const EmoteTextDataFilter({this.id = '', this.text = ''});

  factory EmoteTextDataFilter.fromJson(Map<String, dynamic> json) {
    return EmoteTextDataFilter(
      id: json['id']?.toString() ?? '',
      text: json['text']?.toString() ?? '',
    );
  }

  EmoteTextDataFilter copyWith({String? id, String? text}) {
    return EmoteTextDataFilter(id: id ?? this.id, text: text ?? this.text);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'text': text};
  }
}

mixin _EmoteTextDataRepositoryMixin
    on RepositoryMixin, DbcLocaleRepositoryMixin {
  String get _table => 'foxy.dbc_emotes_text_data';

  Future<int> copyEmoteTextData(int key) async {
    final source = await getEmoteTextData(key);
    if (source == null) {
      throw RecordNotFoundException(
        'foxy.dbc_emotes_text_data record not found',
      );
    }
    final blank = await createEmoteTextData();
    final copied = source.copyWith(id: blank.id);
    return storeEmoteTextData(copied);
  }

  Future<int> countEmoteTextDatas({EmoteTextDataFilter? filter}) async {
    return _applyFilter(laconic.table(_table), filter).count();
  }

  Future<EmoteTextDataEntity> createEmoteTextData() async {
    return EmoteTextDataEntity(id: await nextMaxPlusOne(_table, '`ID`'));
  }

  Future<void> destroyEmoteTextData(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException(
        'foxy.dbc_emotes_text_data record not found',
      );
    }
  }

  Future<EmoteTextDataEntity?> getEmoteTextData(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return EmoteTextDataEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefEmoteTextDataEntity>> getBriefEmoteTextDatas({
    int page = 1,
    EmoteTextDataFilter? filter,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select(['`ID`', '`Text_lang_zhCN`']);
    builder = _applyFilter(builder, filter);
    builder = builder.orderBy('`ID`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results
        .map((e) => BriefEmoteTextDataEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<List<EmoteTextDataEntity>> getEmoteTextDatas() async {
    var builder = laconic.table(_table).orderBy('`ID`');
    final results = await builder.get();
    return results.map((e) => EmoteTextDataEntity.fromJson(e.toMap())).toList();
  }

  Future<List<DbcLocaleFieldValue>> getEmoteTextDataLocales(
    int id,
    DbcLocaleFieldDefinition field,
  ) => loadDbcLocaleField(id, field);

  Future<int> storeEmoteTextData(EmoteTextDataEntity emoteTextData) async {
    if (emoteTextData.id <= 0) {
      throw InvalidPrimaryKeyException(
        'primary key must be assigned before store',
      );
    }
    await _beforeStore(emoteTextData);
    final json = prepareWriteJson(emoteTextData.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(emoteTextData.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = emoteTextData.copyWith(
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
            'duplicate key in foxy.dbc_emotes_text_data',
          );
        }
        rethrow;
      }
    }
    return emoteTextData.id;
  }

  Future<void> updateEmoteTextData(
    int originalKey,
    EmoteTextDataEntity emoteTextData,
  ) async {
    await _beforeUpdate(originalKey, emoteTextData);
    final values = emoteTextData.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(emoteTextData.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException(
          'duplicate key in foxy.dbc_emotes_text_data',
        );
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException(
        'foxy.dbc_emotes_text_data record not found',
      );
    }
  }

  Future<void> updateEmoteTextDataLocales(
    int id,
    DbcLocaleFieldDefinition field,
    List<DbcLocaleFieldValue> locales,
  ) => updateDbcLocaleField(id, field, locales);

  QueryBuilder _applyFilter(QueryBuilder builder, EmoteTextDataFilter? filter) {
    if (filter == null) return builder;
    if (filter.id.isNotEmpty) {
      builder = builder.where('`ID`', filter.id);
    }
    if (filter.text.isNotEmpty) {
      builder = builder.where('`Text_lang_zhCN`', filter.text);
    }
    return builder;
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(EmoteTextDataEntity emoteTextData) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    EmoteTextDataEntity emoteTextData,
  ) async {}

  Map<String, Object?> activityKey(int key) => {'ID': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`ID`', key);
  }
}
