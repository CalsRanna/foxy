// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'page_text_repository.dart';

final class PageTextFilter {
  final int id;
  final String text;

  const PageTextFilter({this.id = 0, this.text = ''});

  factory PageTextFilter.fromJson(Map<String, dynamic> json) {
    return PageTextFilter(
      id: (json['id'] as num?)?.toInt() ?? 0,
      text: json['text']?.toString() ?? '',
    );
  }

  PageTextFilter copyWith({int? id, String? text}) {
    return PageTextFilter(id: id ?? this.id, text: text ?? this.text);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'text': text};
  }
}

mixin _PageTextRepositoryMixin on RepositoryMixin {
  String get _table => 'page_text';

  Future<int> copyPageText(int key) async {
    final source = await getPageText(key);
    if (source == null) {
      throw RecordNotFoundException('page_text record not found');
    }
    final blank = await createPageText();
    final copied = source.copyWith(id: blank.id);
    return storePageText(copied);
  }

  Future<int> countPageTexts({PageTextFilter? filter}) async {
    return _applyFilter(laconic.table(_table), filter).count();
  }

  Future<PageTextEntity> createPageText() async {
    return PageTextEntity(id: await nextMaxPlusOne(_table, '`ID`'));
  }

  Future<void> destroyPageText(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('page_text record not found');
    }
  }

  Future<PageTextEntity?> getPageText(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return PageTextEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefPageTextEntity>> getBriefPageTexts({
    int page = 1,
    PageTextFilter? filter,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select([
      '`ID`',
      '`Text`',
      '`NextPageID`',
    ]);
    builder = _applyFilter(builder, filter);
    builder = builder.orderBy('`ID`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results.map((e) => BriefPageTextEntity.fromJson(e.toMap())).toList();
  }

  Future<List<PageTextEntity>> getPageTexts() async {
    var builder = laconic.table(_table).orderBy('`ID`');
    final results = await builder.get();
    return results.map((e) => PageTextEntity.fromJson(e.toMap())).toList();
  }

  Future<int> storePageText(PageTextEntity pageText) async {
    _validatePrimaryKey(pageText);
    await _beforeStore(pageText);
    final json = prepareWriteJson(pageText.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(pageText.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = pageText.copyWith(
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
          throw DuplicateKeyException('duplicate key in page_text');
        }
        rethrow;
      }
    }
    return pageText.id;
  }

  Future<void> updatePageText(int originalKey, PageTextEntity pageText) async {
    _validatePrimaryKey(pageText);
    await _beforeUpdate(originalKey, pageText);
    final values = pageText.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(pageText.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in page_text');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('page_text record not found');
    }
  }

  QueryBuilder _applyFilter(QueryBuilder builder, PageTextFilter? filter) {
    if (filter == null) return builder;
    if (filter.id != 0) {
      builder = builder.where('`ID`', filter.id);
    }
    if (filter.text.isNotEmpty) {
      builder = builder.where(
        '`Text`',
        '%${ParseUtil.escapeLike(filter.text)}%',
        comparator: 'like',
      );
    }
    return builder;
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(PageTextEntity pageText) async {}

  Future<void> _beforeUpdate(int originalKey, PageTextEntity pageText) async {}

  void _validatePrimaryKey(PageTextEntity pageText) {
    if (pageText.id <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'ID': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`ID`', key);
  }
}
