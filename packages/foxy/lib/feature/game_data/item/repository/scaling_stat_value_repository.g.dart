// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'scaling_stat_value_repository.dart';

final class ScalingStatValueFilter {
  final int id;
  final int charlevel;

  const ScalingStatValueFilter({this.id = 0, this.charlevel = 0});

  factory ScalingStatValueFilter.fromJson(Map<String, dynamic> json) {
    return ScalingStatValueFilter(
      id: (json['id'] as num?)?.toInt() ?? 0,
      charlevel: (json['charlevel'] as num?)?.toInt() ?? 0,
    );
  }

  ScalingStatValueFilter copyWith({int? id, int? charlevel}) {
    return ScalingStatValueFilter(
      id: id ?? this.id,
      charlevel: charlevel ?? this.charlevel,
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'charlevel': charlevel};
  }
}

mixin _ScalingStatValueRepositoryMixin on RepositoryMixin {
  String get _table => 'foxy.dbc_scaling_stat_values';

  Future<int> copyScalingStatValue(int key) async {
    final source = await getScalingStatValue(key);
    if (source == null) {
      throw RecordNotFoundException(
        'foxy.dbc_scaling_stat_values record not found',
      );
    }
    final blank = await createScalingStatValue();
    final copied = source.copyWith(id: blank.id);
    return storeScalingStatValue(copied);
  }

  Future<int> countScalingStatValues({ScalingStatValueFilter? filter}) async {
    return _applyFilter(laconic.table(_table), filter).count();
  }

  Future<ScalingStatValueEntity> createScalingStatValue() async {
    return ScalingStatValueEntity(id: await nextMaxPlusOne(_table, '`ID`'));
  }

  Future<void> destroyScalingStatValue(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException(
        'foxy.dbc_scaling_stat_values record not found',
      );
    }
  }

  Future<ScalingStatValueEntity?> getScalingStatValue(int key) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return ScalingStatValueEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefScalingStatValueEntity>> getBriefScalingStatValues({
    int page = 1,
    ScalingStatValueFilter? filter,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select([
      '`ID`',
      '`Charlevel`',
      '`ShoulderBudget`',
      '`TrinketBudget`',
      '`WeaponBudget1H`',
      '`RangedBudget`',
      '`PrimaryBudget`',
      '`TertiaryBudget`',
    ]);
    builder = _applyFilter(builder, filter);
    builder = builder.orderBy('`ID`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results
        .map((e) => BriefScalingStatValueEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<List<ScalingStatValueEntity>> getScalingStatValues() async {
    var builder = laconic.table(_table).orderBy('`ID`');
    final results = await builder.get();
    return results
        .map((e) => ScalingStatValueEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<int> storeScalingStatValue(
    ScalingStatValueEntity scalingStatValue,
  ) async {
    _validatePrimaryKey(scalingStatValue);
    await _beforeStore(scalingStatValue);
    final json = prepareWriteJson(scalingStatValue.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(scalingStatValue.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = scalingStatValue.copyWith(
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
            'duplicate key in foxy.dbc_scaling_stat_values',
          );
        }
        rethrow;
      }
    }
    return scalingStatValue.id;
  }

  Future<void> updateScalingStatValue(
    int originalKey,
    ScalingStatValueEntity scalingStatValue,
  ) async {
    _validatePrimaryKey(scalingStatValue);
    await _beforeUpdate(originalKey, scalingStatValue);
    final values = scalingStatValue.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(scalingStatValue.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException(
          'duplicate key in foxy.dbc_scaling_stat_values',
        );
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException(
        'foxy.dbc_scaling_stat_values record not found',
      );
    }
  }

  QueryBuilder _applyFilter(
    QueryBuilder builder,
    ScalingStatValueFilter? filter,
  ) {
    if (filter == null) return builder;
    if (filter.id != 0) {
      builder = builder.where('`ID`', filter.id);
    }
    if (filter.charlevel != 0) {
      builder = builder.where('`Charlevel`', filter.charlevel);
    }
    return builder;
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(ScalingStatValueEntity scalingStatValue) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    ScalingStatValueEntity scalingStatValue,
  ) async {}

  void _validatePrimaryKey(ScalingStatValueEntity scalingStatValue) {
    if (scalingStatValue.id <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'ID': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`ID`', key);
  }
}
