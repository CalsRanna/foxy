import 'package:foxy/entity/skill_costs_data_entity.dart';
import 'package:foxy/infrastructure/database/mysql_error_util.dart';
import 'package:foxy/repository/repository_mixin.dart';
import 'package:foxy_annotation/repository_annotations.dart';
import 'package:laconic/laconic.dart';

part 'skill_costs_data_repository.g.dart';

@FoxyRepository()
@FoxyFilter.text('id')
class SkillCostsDataRepository
    with RepositoryMixin, _SkillCostsDataRepositoryMixin {
  Future<int> countSkillCostsDatas({SkillCostsDataFilter? filter}) async {
    return _applyFilter(laconic.table(_table), filter).count();
  }

  Future<List<BriefSkillCostsDataEntity>> getBriefSkillCostsDatas({
    int page = 1,
    SkillCostsDataFilter? filter,
  }) async {
    final rows = await _applyFilter(laconic.table(_table), filter)
        .select(['ID', 'SkillCostsID', 'Cost0', 'Cost1', 'Cost2'])
        .orderBy('ID')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize)
        .get();
    return rows
        .map((row) => BriefSkillCostsDataEntity.fromJson(row.toMap()))
        .toList();
  }

  Future<List<SkillCostsDataEntity>> getSkillCostsDatas() async {
    final rows = await laconic.table(_table).get();
    return rows
        .map((row) => SkillCostsDataEntity.fromJson(row.toMap()))
        .toList();
  }

  QueryBuilder _applyFilter(
    QueryBuilder builder,
    SkillCostsDataFilter? filter,
  ) {
    if (filter == null) return builder;
    if (filter.id.isNotEmpty) {
      builder = builder.where('ID', int.tryParse(filter.id) ?? 0);
    }
    return builder;
  }
}
