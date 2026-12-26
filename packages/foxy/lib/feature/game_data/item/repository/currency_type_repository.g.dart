// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'currency_type_repository.dart';

final class CurrencyTypeFilter {
  final int id;
  final String name;

  const CurrencyTypeFilter({this.id = 0, this.name = ''});

  factory CurrencyTypeFilter.fromJson(Map<String, dynamic> json) {
    return CurrencyTypeFilter(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['name']?.toString() ?? '',
    );
  }

  CurrencyTypeFilter copyWith({int? id, String? name}) {
    return CurrencyTypeFilter(id: id ?? this.id, name: name ?? this.name);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name};
  }
}

mixin _CurrencyTypeRepositoryMixin on RepositoryMixin {
  String get _table => 'foxy.dbc_currency_types';

  Future<int> copyCurrencyType(int key) async {
    final source = await getCurrencyType(key);
    if (source == null) {
      throw RecordNotFoundException('foxy.dbc_currency_types record not found');
    }
    final blank = await createCurrencyType();
    final copied = source.copyWith(id: blank.id);
    return storeCurrencyType(copied);
  }

  Future<int> countCurrencyTypes({CurrencyTypeFilter? filter}) async {
    return _applyFilter(laconic.table(_table), filter).count();
  }

  Future<CurrencyTypeEntity> createCurrencyType() async {
    return CurrencyTypeEntity(id: await nextMaxPlusOne(_table, '`ID`'));
  }

  Future<void> destroyCurrencyType(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('foxy.dbc_currency_types record not found');
    }
  }

  Future<CurrencyTypeEntity?> getCurrencyType(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return CurrencyTypeEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefCurrencyTypeEntity>> getBriefCurrencyTypes({
    int page = 1,
    CurrencyTypeFilter? filter,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select([
      '`ID`',
      '`ItemID`',
      '`CategoryID`',
      '`BitIndex`',
    ]);
    builder = _applyFilter(builder, filter);
    builder = builder.orderBy('`ID`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results
        .map((e) => BriefCurrencyTypeEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<List<CurrencyTypeEntity>> getCurrencyTypes() async {
    var builder = laconic.table(_table).orderBy('`ID`');
    final results = await builder.get();
    return results.map((e) => CurrencyTypeEntity.fromJson(e.toMap())).toList();
  }

  Future<int> storeCurrencyType(CurrencyTypeEntity currencyType) async {
    _validatePrimaryKey(currencyType);
    await _beforeStore(currencyType);
    final json = prepareWriteJson(currencyType.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(currencyType.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = currencyType.copyWith(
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
            'duplicate key in foxy.dbc_currency_types',
          );
        }
        rethrow;
      }
    }
    return currencyType.id;
  }

  Future<void> updateCurrencyType(
    int originalKey,
    CurrencyTypeEntity currencyType,
  ) async {
    _validatePrimaryKey(currencyType);
    await _beforeUpdate(originalKey, currencyType);
    final values = currencyType.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(currencyType.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in foxy.dbc_currency_types');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('foxy.dbc_currency_types record not found');
    }
  }

  QueryBuilder _applyFilter(QueryBuilder builder, CurrencyTypeFilter? filter) {
    if (filter == null) return builder;
    if (filter.id != 0) {
      builder = builder.where('`ID`', filter.id);
    }
    if (filter.name.isNotEmpty) {
      builder = builder.where(
        '`it`.`name`',
        '%${ParseUtil.escapeLike(filter.name)}%',
        comparator: 'like',
      );
    }
    return builder;
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(CurrencyTypeEntity currencyType) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    CurrencyTypeEntity currencyType,
  ) async {}

  void _validatePrimaryKey(CurrencyTypeEntity currencyType) {
    if (currencyType.id <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'ID': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`ID`', key);
  }
}
