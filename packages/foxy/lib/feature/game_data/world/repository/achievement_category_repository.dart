import 'package:foxy/feature/game_data/world/entity/achievement_category_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'achievement_category_repository.g.dart';

@FoxyRepository()
@FoxyFilter.integer('id')
@FoxyFilter.text('name')
class AchievementCategoryRepository
    with
        RepositoryMixin,
        DbcLocaleRepositoryMixin,
        _AchievementCategoryRepositoryMixin {
  @override
  String get dbcLocaleTableName => _table;

  Future<int> countAchievementCategories({AchievementCategoryFilter? filter}) =>
      _applyFilter(laconic.table(_table), filter).count();

  Future<List<BriefAchievementCategoryEntity>> getBriefAchievementCategories({
    int page = 1,
    AchievementCategoryFilter? filter,
  }) async {
    var builder = _applyFilter(laconic.table(_table), filter);
    builder = builder
        .select(['ID', 'Parent', 'Name_lang_zhCN', 'Ui_order'])
        .orderBy('Ui_order')
        .orderBy('ID')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize);
    final rows = await builder.get();
    return rows
        .map((row) => BriefAchievementCategoryEntity.fromJson(row.toMap()))
        .toList();
  }

  QueryBuilder _applyFilter(
    QueryBuilder builder,
    AchievementCategoryFilter? filter,
  ) {
    if (filter == null) return builder;
    if (filter.id != 0) {
      builder = builder.where('ID', filter.id);
    }
    if (filter.name.isNotEmpty) {
      builder = builder.where(
        'Name_lang_zhCN',
        '%${ParseUtil.escapeLike(filter.name)}%',
        comparator: 'like',
      );
    }
    return builder;
  }
}
