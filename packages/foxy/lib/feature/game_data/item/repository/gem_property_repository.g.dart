// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gem_property_repository.dart';

final class GemPropertyFilter {
  final int id;
  final String enchantName;

  const GemPropertyFilter({this.id = 0, this.enchantName = ''});

  factory GemPropertyFilter.fromJson(Map<String, dynamic> json) {
    return GemPropertyFilter(
      id: (json['id'] as num?)?.toInt() ?? 0,
      enchantName: json['enchantName']?.toString() ?? '',
    );
  }

  GemPropertyFilter copyWith({int? id, String? enchantName}) {
    return GemPropertyFilter(
      id: id ?? this.id,
      enchantName: enchantName ?? this.enchantName,
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'enchantName': enchantName};
  }
}

mixin _GemPropertyRepositoryMixin on RepositoryMixin {
  String get _table => 'foxy.dbc_gem_properties';

  Future<int> copyGemProperty(int key) async {
    final source = await getGemProperty(key);
    if (source == null) {
      throw RecordNotFoundException('foxy.dbc_gem_properties record not found');
    }
    final blank = await createGemProperty();
    final copied = source.copyWith(id: blank.id);
    return storeGemProperty(copied);
  }

  Future<int> countGemProperties({GemPropertyFilter? filter}) async {
    return _applyFilter(laconic.table(_table), filter).count();
  }

  Future<GemPropertyEntity> createGemProperty() async {
    return GemPropertyEntity(id: await nextMaxPlusOne(_table, '`ID`'));
  }

  Future<void> destroyGemProperty(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('foxy.dbc_gem_properties record not found');
    }
  }

  Future<GemPropertyEntity?> getGemProperty(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return GemPropertyEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefGemPropertyEntity>> getBriefGemProperties({
    int page = 1,
    GemPropertyFilter? filter,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select([
      '`ID`',
      '`Enchant_ID`',
      '`Maxcount_inv`',
      '`Maxcount_item`',
      '`Type`',
    ]);
    builder = _applyFilter(builder, filter);
    builder = builder.orderBy('`ID`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results
        .map((e) => BriefGemPropertyEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<List<GemPropertyEntity>> getGemProperties() async {
    var builder = laconic.table(_table).orderBy('`ID`');
    final results = await builder.get();
    return results.map((e) => GemPropertyEntity.fromJson(e.toMap())).toList();
  }

  Future<int> storeGemProperty(GemPropertyEntity gemProperty) async {
    _validatePrimaryKey(gemProperty);
    await _beforeStore(gemProperty);
    final json = prepareWriteJson(gemProperty.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(gemProperty.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = gemProperty.copyWith(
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
            'duplicate key in foxy.dbc_gem_properties',
          );
        }
        rethrow;
      }
    }
    return gemProperty.id;
  }

  Future<void> updateGemProperty(
    int originalKey,
    GemPropertyEntity gemProperty,
  ) async {
    _validatePrimaryKey(gemProperty);
    await _beforeUpdate(originalKey, gemProperty);
    final values = gemProperty.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(gemProperty.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in foxy.dbc_gem_properties');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('foxy.dbc_gem_properties record not found');
    }
  }

  QueryBuilder _applyFilter(QueryBuilder builder, GemPropertyFilter? filter) {
    if (filter == null) return builder;
    if (filter.id != 0) {
      builder = builder.where('`ID`', filter.id);
    }
    if (filter.enchantName.isNotEmpty) {
      builder = builder.where(
        '`sie`.`Name_lang_zhCN`',
        '%${ParseUtil.escapeLike(filter.enchantName)}%',
        comparator: 'like',
      );
    }
    return builder;
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(GemPropertyEntity gemProperty) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    GemPropertyEntity gemProperty,
  ) async {}

  void _validatePrimaryKey(GemPropertyEntity gemProperty) {
    if (gemProperty.id <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'ID': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`ID`', key);
  }
}
