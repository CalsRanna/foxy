import 'package:foxy/feature/game_data/spell/entity/spell_item_enchantment_condition_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'spell_item_enchantment_condition_repository.g.dart';

@FoxyRepository()
@FoxyFilter.integer('id')
class SpellItemEnchantmentConditionRepository
    with RepositoryMixin, _SpellItemEnchantmentConditionRepositoryMixin {
  Future<int> countSpellItemEnchantmentConditions({
    SpellItemEnchantmentConditionFilter? filter,
  }) async {
    var builder = laconic.table(_table);
    builder = _applyFilter(builder, filter);
    return builder.count();
  }

  Future<List<BriefSpellItemEnchantmentConditionEntity>>
  getBriefSpellItemEnchantmentConditions({
    int page = 1,
    SpellItemEnchantmentConditionFilter? filter,
  }) async {
    var builder = laconic.table(_table).select(const ['ID']);
    builder = _applyFilter(builder, filter);
    final results = await builder
        .orderBy('ID')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize)
        .get();
    return results
        .map(
          (row) =>
              BriefSpellItemEnchantmentConditionEntity.fromJson(row.toMap()),
        )
        .toList();
  }

  QueryBuilder _applyFilter(
    QueryBuilder builder,
    SpellItemEnchantmentConditionFilter? filter,
  ) {
    if (filter != null && filter.id != 0) {
      builder = builder.where('ID', filter.id);
    }
    return builder;
  }
}
