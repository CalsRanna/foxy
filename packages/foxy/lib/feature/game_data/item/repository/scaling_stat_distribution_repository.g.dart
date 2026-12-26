// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'scaling_stat_distribution_repository.dart';

final class ScalingStatDistributionFilter {
  final int id;

  const ScalingStatDistributionFilter({this.id = 0});

  factory ScalingStatDistributionFilter.fromJson(Map<String, dynamic> json) {
    return ScalingStatDistributionFilter(
      id: (json['id'] as num?)?.toInt() ?? 0,
    );
  }

  ScalingStatDistributionFilter copyWith({int? id}) {
    return ScalingStatDistributionFilter(id: id ?? this.id);
  }

  Map<String, dynamic> toJson() {
    return {'id': id};
  }
}

mixin _ScalingStatDistributionRepositoryMixin on RepositoryMixin {
  String get _table => 'foxy.dbc_scaling_stat_distribution';

  Future<int> copyScalingStatDistribution(int key) async {
    final source = await getScalingStatDistribution(key);
    if (source == null) {
      throw RecordNotFoundException(
        'foxy.dbc_scaling_stat_distribution record not found',
      );
    }
    final blank = await createScalingStatDistribution();
    final copied = source.copyWith(id: blank.id);
    return storeScalingStatDistribution(copied);
  }

  Future<int> countScalingStatDistributions({
    ScalingStatDistributionFilter? filter,
  }) async {
    return _applyFilter(laconic.table(_table), filter).count();
  }

  Future<ScalingStatDistributionEntity> createScalingStatDistribution() async {
    return ScalingStatDistributionEntity(
      id: await nextMaxPlusOne(_table, '`ID`'),
    );
  }

  Future<void> destroyScalingStatDistribution(int key) async {
    await _beforeDestroy(key);
    final deletedRows = await trackActivityWrite(
      _table,
      beforeKey: activityKey(key),
      write: () => _whereKey(laconic.table(_table), key).delete(),
    );
    if (deletedRows == 0) {
      throw RecordNotFoundException(
        'foxy.dbc_scaling_stat_distribution record not found',
      );
    }
  }

  Future<ScalingStatDistributionEntity?> getScalingStatDistribution(
    int key,
  ) async {
    final results = await _whereKey(laconic.table(_table), key).limit(1).get();
    if (results.isEmpty) return null;
    return ScalingStatDistributionEntity.fromJson(results.first.toMap());
  }

  Future<List<BriefScalingStatDistributionEntity>>
  getBriefScalingStatDistributions({
    int page = 1,
    ScalingStatDistributionFilter? filter,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table).select([
      '`ID`',
      '`StatID0`',
      '`StatID1`',
      '`StatID2`',
      '`StatID3`',
      '`StatID4`',
      '`StatID5`',
      '`StatID6`',
      '`StatID7`',
      '`StatID8`',
      '`StatID9`',
      '`Bonus0`',
      '`Bonus1`',
      '`Bonus2`',
      '`Bonus3`',
      '`Bonus4`',
      '`Bonus5`',
      '`Bonus6`',
      '`Bonus7`',
      '`Bonus8`',
      '`Bonus9`',
      '`Maxlevel`',
    ]);
    builder = _applyFilter(builder, filter);
    builder = builder.orderBy('`ID`');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results
        .map((e) => BriefScalingStatDistributionEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<List<ScalingStatDistributionEntity>>
  getScalingStatDistributions() async {
    var builder = laconic.table(_table).orderBy('`ID`');
    final results = await builder.get();
    return results
        .map((e) => ScalingStatDistributionEntity.fromJson(e.toMap()))
        .toList();
  }

  Future<int> storeScalingStatDistribution(
    ScalingStatDistributionEntity scalingStatDistribution,
  ) async {
    _validatePrimaryKey(scalingStatDistribution);
    await _beforeStore(scalingStatDistribution);
    final json = prepareWriteJson(scalingStatDistribution.toJson());
    try {
      await trackActivityWrite(
        _table,
        afterKey: activityKey(scalingStatDistribution.id),
        write: () => laconic.table(_table).insert([json]),
      );
    } catch (error) {
      if (!MysqlErrorUtil.isDuplicateEntry(error)) rethrow;
      final retried = scalingStatDistribution.copyWith(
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
            'duplicate key in foxy.dbc_scaling_stat_distribution',
          );
        }
        rethrow;
      }
    }
    return scalingStatDistribution.id;
  }

  Future<void> updateScalingStatDistribution(
    int originalKey,
    ScalingStatDistributionEntity scalingStatDistribution,
  ) async {
    _validatePrimaryKey(scalingStatDistribution);
    await _beforeUpdate(originalKey, scalingStatDistribution);
    final values = scalingStatDistribution.toJson();
    final json = prepareWriteJson(values);
    final int matchedRows;
    try {
      matchedRows = await trackActivityWrite(
        _table,
        beforeKey: activityKey(originalKey),
        afterKey: activityKey(scalingStatDistribution.id),
        columns: values.keys,
        write: () => _whereKey(laconic.table(_table), originalKey).update(json),
      );
    } catch (error) {
      if (MysqlErrorUtil.isDuplicateEntry(error)) {
        throw DuplicateKeyException(
          'duplicate key in foxy.dbc_scaling_stat_distribution',
        );
      }
      rethrow;
    }
    if (matchedRows == 0) {
      throw RecordNotFoundException(
        'foxy.dbc_scaling_stat_distribution record not found',
      );
    }
  }

  QueryBuilder _applyFilter(
    QueryBuilder builder,
    ScalingStatDistributionFilter? filter,
  ) {
    if (filter == null) return builder;
    if (filter.id != 0) {
      builder = builder.where('`ID`', filter.id);
    }
    return builder;
  }

  Future<void> _beforeDestroy(int key) async {}

  Future<void> _beforeStore(
    ScalingStatDistributionEntity scalingStatDistribution,
  ) async {}

  Future<void> _beforeUpdate(
    int originalKey,
    ScalingStatDistributionEntity scalingStatDistribution,
  ) async {}

  void _validatePrimaryKey(
    ScalingStatDistributionEntity scalingStatDistribution,
  ) {
    if (scalingStatDistribution.id <= 0) {
      throw InvalidPrimaryKeyException('primary key must be positive');
    }
  }

  Map<String, Object?> activityKey(int key) => {'ID': key};

  QueryBuilder _whereKey(QueryBuilder builder, int key) {
    return builder.where('`ID`', key);
  }
}
