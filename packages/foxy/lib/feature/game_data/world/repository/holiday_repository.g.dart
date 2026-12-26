// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'holiday_repository.dart';

final class HolidayFilter {
  final int id;
  final String textureFileName;

  const HolidayFilter({this.id = 0, this.textureFileName = ''});

  factory HolidayFilter.fromJson(Map<String, dynamic> json) {
    return HolidayFilter(
      id: (json['id'] as num?)?.toInt() ?? 0,
      textureFileName: json['textureFileName']?.toString() ?? '',
    );
  }

  HolidayFilter copyWith({int? id, String? textureFileName}) {
    return HolidayFilter(
      id: id ?? this.id,
      textureFileName: textureFileName ?? this.textureFileName,
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'textureFileName': textureFileName};
  }
}

mixin _HolidayRepositoryMixin on RepositoryMixin {
  String get _table => 'foxy.dbc_holidays';

  Future<int> copyHoliday(int key) async {
    final source = await getHoliday(key);
    if (source == null) {
      throw RecordNotFoundException('foxy.dbc_holidays record not found');
    }
    final blank = await createHoliday();
    final copied = source.copyWith(id: blank.id);
    return storeHoliday(copied);
  }

  Future<int> countHolidays({HolidayFilter? filter}) async {
    return _applyFilter(laconic.table(_table), filter).count();
  }

  Future<HolidayEntity> createHoliday() async {
    return HolidayEntity(id: await nextMaxPlusOne(_table, '`ID`'));
  }

  Future<void> destroyHoliday(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException('foxy.dbc_holidays record not found');
    }
  }

  Future<HolidayEntity?> getHoliday(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return HolidayEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefHolidayEntity>> getBriefHolidays({
    int page = 1,
    HolidayFilter? filter,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select([
      '`ID`',
      '`HolidayNameID`',
      '`TextureFileName`',
    ]);
    builder = _applyFilter(builder, filter);
    builder = builder.orderBy('`ID`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results.map((e) => BriefHolidayEntity.fromJson(e.toMap())).toList();
  }

  Future<List<HolidayEntity>> getHolidays() async {
    var builder = laconic.table(_table).orderBy('`ID`');
    final results = await builder.get();
    return results.map((e) => HolidayEntity.fromJson(e.toMap())).toList();
  }

  Future<int> storeHoliday(HolidayEntity holiday) async {
    _validatePrimaryKey(holiday);
    await _beforeStore(holiday);
    final json = prepareWriteJson(holiday.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(holiday.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = holiday.copyWith(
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
          throw DuplicateKeyException('duplicate key in foxy.dbc_holidays');
        }
        rethrow;
      }
    }
    return holiday.id;
  }

  Future<void> updateHoliday(int originalKey, HolidayEntity holiday) async {
    _validatePrimaryKey(holiday);
    await _beforeUpdate(originalKey, holiday);
    final values = holiday.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(holiday.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException('duplicate key in foxy.dbc_holidays');
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException('foxy.dbc_holidays record not found');
    }
  }

  QueryBuilder _applyFilter(QueryBuilder builder, HolidayFilter? filter) {
    if (filter == null) return builder;
    if (filter.id != 0) {
      builder = builder.where('`ID`', filter.id);
    }
    if (filter.textureFileName.isNotEmpty) {
      builder = builder.where(
        '`TextureFileName`',
        '%${ParseUtil.escapeLike(filter.textureFileName)}%',
        comparator: 'like',
      );
    }
    return builder;
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(HolidayEntity holiday) async {}

  Future<void> _beforeUpdate(int originalKey, HolidayEntity holiday) async {}

  void _validatePrimaryKey(HolidayEntity holiday) {
    if (holiday.id <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'ID': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`ID`', key);
  }
}
