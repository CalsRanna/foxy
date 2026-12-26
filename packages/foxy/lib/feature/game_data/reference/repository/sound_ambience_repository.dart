import 'package:foxy/feature/game_data/reference/entity/sound_ambience_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'sound_ambience_repository.g.dart';

@FoxyRepository.picker()
@FoxyFilter.integer('id')
class SoundAmbienceRepository
    with RepositoryMixin, _SoundAmbienceRepositoryMixin {
  Future<int> countSoundAmbiences({SoundAmbienceFilter? filter}) =>
      _applyFilter(laconic.table(_table), filter).count();

  Future<List<BriefSoundAmbienceEntity>> getBriefSoundAmbiences({
    int page = 1,
    SoundAmbienceFilter? filter,
  }) async {
    final rows = await _applyFilter(
      laconic.table(_table).select(['ID', 'AmbienceID0', 'AmbienceID1']),
      filter,
    ).orderBy('ID').limit(kPageSize).offset((page - 1) * kPageSize).get();
    return rows
        .map((row) => BriefSoundAmbienceEntity.fromJson(row.toMap()))
        .toList();
  }

  QueryBuilder _applyFilter(QueryBuilder builder, SoundAmbienceFilter? filter) {
    if (filter != null && filter.id != 0) {
      builder = builder.where('ID', filter.id);
    }
    return builder;
  }
}
