import 'package:foxy/entity/skill_tiers_entity.dart';
import 'package:foxy/infrastructure/database/mysql_error_util.dart';
import 'package:foxy/repository/repository_mixin.dart';
import 'package:foxy_annotation/repository_annotations.dart';
import 'package:laconic/laconic.dart';

part 'skill_tiers_repository.g.dart';

@FoxyRepository()
@FoxyFilter.text('id')
class SkillTiersRepository with RepositoryMixin, _SkillTiersRepositoryMixin {
  Future<int> countAllSkillTiers({SkillTiersFilter? filter}) async {
    return _applyFilter(laconic.table(_table), filter).count();
  }

  Future<List<SkillTiersEntity>> getAllSkillTiers() async {
    final rows = await laconic.table(_table).get();
    return rows.map((row) => SkillTiersEntity.fromJson(row.toMap())).toList();
  }

  Future<List<BriefSkillTiersEntity>> getBriefSkillTiers({
    int page = 1,
    SkillTiersFilter? filter,
  }) async {
    final rows = await _applyFilter(laconic.table(_table), filter)
        .select(['ID', 'Value0', 'Value1', 'Value2', 'Value3'])
        .orderBy('ID')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize)
        .get();
    return rows
        .map((row) => BriefSkillTiersEntity.fromJson(row.toMap()))
        .toList();
  }

  QueryBuilder _applyFilter(QueryBuilder builder, SkillTiersFilter? filter) {
    if (filter == null) return builder;
    if (filter.id.isNotEmpty) {
      builder = builder.where('ID', int.tryParse(filter.id) ?? 0);
    }
    return builder;
  }
}
