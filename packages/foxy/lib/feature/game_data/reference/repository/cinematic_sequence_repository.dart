import 'package:foxy/feature/game_data/reference/entity/cinematic_sequence_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'cinematic_sequence_repository.g.dart';

@FoxyRepository.picker()
@FoxyFilter.integer('id')
class CinematicSequenceRepository
    with RepositoryMixin, _CinematicSequenceRepositoryMixin {
  Future<int> countCinematicSequences({CinematicSequenceFilter? filter}) =>
      _applyFilter(laconic.table(_table), filter).count();

  Future<List<BriefCinematicSequenceEntity>> getBriefCinematicSequences({
    int page = 1,
    CinematicSequenceFilter? filter,
  }) async {
    final rows = await _applyFilter(
      laconic.table(_table).select(['ID', 'SoundID', 'Camera0']),
      filter,
    ).orderBy('ID').limit(kPageSize).offset((page - 1) * kPageSize).get();
    return rows
        .map((row) => BriefCinematicSequenceEntity.fromJson(row.toMap()))
        .toList();
  }

  QueryBuilder _applyFilter(
    QueryBuilder builder,
    CinematicSequenceFilter? filter,
  ) {
    if (filter != null && filter.id != 0) {
      builder = builder.where('ID', filter.id);
    }
    return builder;
  }
}
