import 'package:foxy/feature/game_data/spell/entity/spell_cast_time_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'spell_cast_time_repository.g.dart';

@FoxyRepository()
@FoxyFilter.integer('id')
class SpellCastTimeRepository
    with RepositoryMixin, _SpellCastTimeRepositoryMixin {
  Future<int> countSpellCastTimes({SpellCastTimeFilter? filter}) =>
      _applyFilter(laconic.table(_table), filter).count();

  Future<List<BriefSpellCastTimeEntity>> getBriefSpellCastTimes({
    int page = 1,
    SpellCastTimeFilter? filter,
  }) async {
    final rows = await _applyFilter(laconic.table(_table), filter)
        .select(['ID', 'Base', 'PerLevel', 'Minimum'])
        .orderBy('ID')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize)
        .get();
    return rows
        .map((row) => BriefSpellCastTimeEntity.fromJson(row.toMap()))
        .toList();
  }

  Future<List<SpellCastTimeEntity>> getSpellCastTimes() async {
    final rows = await laconic.table(_table).get();
    return rows
        .map((row) => SpellCastTimeEntity.fromJson(row.toMap()))
        .toList();
  }

  QueryBuilder _applyFilter(QueryBuilder builder, SpellCastTimeFilter? filter) {
    if (filter == null || filter.id == 0) return builder;
    return builder.where('ID', filter.id);
  }
}
