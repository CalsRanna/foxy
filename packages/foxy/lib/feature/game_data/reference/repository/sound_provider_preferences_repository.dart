import 'package:foxy/feature/game_data/reference/entity/sound_provider_preferences_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'sound_provider_preferences_repository.g.dart';

@FoxyRepository.picker()
@FoxyFilter.integer('id')
@FoxyFilter.text('description')
class SoundProviderPreferencesRepository
    with RepositoryMixin, _SoundProviderPreferencesRepositoryMixin {
  Future<int> countSoundProviderPreferences({
    SoundProviderPreferencesFilter? filter,
  }) => _applyFilter(laconic.table(_table), filter).count();

  Future<List<BriefSoundProviderPreferencesEntity>>
  getBriefSoundProviderPreferences({
    int page = 1,
    SoundProviderPreferencesFilter? filter,
  }) async {
    final rows = await _applyFilter(
      laconic.table(_table).select(['ID', 'Description', 'Flags']),
      filter,
    ).orderBy('ID').limit(kPageSize).offset((page - 1) * kPageSize).get();
    return rows
        .map((row) => BriefSoundProviderPreferencesEntity.fromJson(row.toMap()))
        .toList();
  }

  QueryBuilder _applyFilter(
    QueryBuilder builder,
    SoundProviderPreferencesFilter? filter,
  ) {
    if (filter == null) return builder;
    if (filter.id != 0) {
      builder = builder.where('ID', filter.id);
    }
    if (filter.description.isNotEmpty) {
      builder = builder.where(
        'Description',
        '%${ParseUtil.escapeLike(filter.description)}%',
        comparator: 'like',
      );
    }
    return builder;
  }
}
