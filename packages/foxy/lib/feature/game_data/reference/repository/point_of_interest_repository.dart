import 'package:foxy/feature/game_data/reference/entity/point_of_interest_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'point_of_interest_repository.g.dart';

@FoxyRepository()
@FoxyFilter.integer('id')
@FoxyFilter.text('name')
class PointOfInterestRepository
    with RepositoryMixin, _PointOfInterestRepositoryMixin {
  static const _localeTable = 'points_of_interest_locale';

  Future<int> copyPointOfInterest(int key) async {
    final source = await getPointOfInterest(key);
    if (source == null) {
      throw RecordNotFoundException('record not found');
    }
    final copied = source.copyWith(id: await nextMaxPlusOne(_table, 'ID'));
    return storePointOfInterest(copied);
  }

  Future<int> countPointsOfInterest({PointOfInterestFilter? filter}) {
    var builder = laconic.table('$_table as poi');
    if (localeEnabled && filter != null && filter.name.isNotEmpty) {
      builder = _joinLocale(builder);
    }
    return _applyFilter(builder, filter).count();
  }

  Future<PointOfInterestEntity> createPointOfInterest() async {
    return PointOfInterestEntity(id: await nextMaxPlusOne(_table, 'ID'));
  }

  Future<List<BriefPointOfInterestEntity>> getBriefPointsOfInterest({
    int page = 1,
    PointOfInterestFilter? filter,
  }) async {
    var builder = laconic.table('$_table as poi').select([
      'poi.ID',
      'poi.Name',
      if (localeEnabled) 'poil.Name as localeName',
    ]);
    if (localeEnabled) builder = _joinLocale(builder);
    builder = _applyFilter(builder, filter);
    final results = await builder
        .orderBy('poi.ID')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize)
        .get();
    return results
        .map((row) => BriefPointOfInterestEntity.fromJson(row.toMap()))
        .toList();
  }

  Future<List<PointOfInterestEntity>> getPointsOfInterest() async {
    final results = await laconic.table(_table).get();
    return results
        .map((row) => PointOfInterestEntity.fromJson(row.toMap()))
        .toList();
  }

  QueryBuilder _applyFilter(
    QueryBuilder builder,
    PointOfInterestFilter? filter,
  ) {
    if (filter == null) return builder;
    if (filter.id != 0) {
      builder = builder.where('poi.ID', filter.id);
    }
    if (filter.name.isNotEmpty) {
      builder = builder.whereAny(
        ['poi.Name', if (localeEnabled) 'poil.Name'],
        '%${ParseUtil.escapeLike(filter.name)}%',
        comparator: 'like',
      );
    }
    return builder;
  }

  QueryBuilder _joinLocale(QueryBuilder builder) => builder.leftJoin(
    '$_localeTable as poil',
    (join) => join.on('poi.ID', 'poil.ID').where('poil.locale', 'zhCN'),
  );
}
