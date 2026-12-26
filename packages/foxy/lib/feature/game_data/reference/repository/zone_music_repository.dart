import 'package:foxy/feature/game_data/reference/entity/zone_music_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'zone_music_repository.g.dart';

@FoxyRepository.picker()
@FoxyFilter.integer('id')
@FoxyFilter.text('name')
class ZoneMusicRepository with RepositoryMixin, _ZoneMusicRepositoryMixin {
  Future<int> countZoneMusics({ZoneMusicFilter? filter}) =>
      _applyFilter(laconic.table(_table), filter).count();

  Future<List<BriefZoneMusicEntity>> getBriefZoneMusics({
    int page = 1,
    ZoneMusicFilter? filter,
  }) async {
    final rows = await _applyFilter(
      laconic.table(_table).select(['ID', 'SetName', 'Sounds0', 'Sounds1']),
      filter,
    ).orderBy('ID').limit(kPageSize).offset((page - 1) * kPageSize).get();
    return rows
        .map((row) => BriefZoneMusicEntity.fromJson(row.toMap()))
        .toList();
  }

  QueryBuilder _applyFilter(QueryBuilder builder, ZoneMusicFilter? filter) {
    if (filter == null) return builder;
    if (filter.id != 0) {
      builder = builder.where('ID', filter.id);
    }
    if (filter.name.isNotEmpty) {
      builder = builder.where(
        'SetName',
        '%${ParseUtil.escapeLike(filter.name)}%',
        comparator: 'like',
      );
    }
    return builder;
  }
}
