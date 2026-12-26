import 'package:foxy/feature/game_data/reference/entity/zone_intro_music_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'zone_intro_music_repository.g.dart';

@FoxyRepository.picker()
@FoxyFilter.integer('id')
@FoxyFilter.text('name')
class ZoneIntroMusicRepository
    with RepositoryMixin, _ZoneIntroMusicRepositoryMixin {
  Future<int> countZoneIntroMusics({ZoneIntroMusicFilter? filter}) =>
      _applyFilter(laconic.table(_table), filter).count();

  Future<List<BriefZoneIntroMusicEntity>> getBriefZoneIntroMusics({
    int page = 1,
    ZoneIntroMusicFilter? filter,
  }) async {
    final rows = await _applyFilter(
      laconic.table(_table).select(['ID', 'Name', 'SoundID']),
      filter,
    ).orderBy('ID').limit(kPageSize).offset((page - 1) * kPageSize).get();
    return rows
        .map((row) => BriefZoneIntroMusicEntity.fromJson(row.toMap()))
        .toList();
  }

  QueryBuilder _applyFilter(
    QueryBuilder builder,
    ZoneIntroMusicFilter? filter,
  ) {
    if (filter == null) return builder;
    if (filter.id != 0) {
      builder = builder.where('ID', filter.id);
    }
    if (filter.name.isNotEmpty) {
      builder = builder.where(
        'Name',
        '%${ParseUtil.escapeLike(filter.name)}%',
        comparator: 'like',
      );
    }
    return builder;
  }
}
