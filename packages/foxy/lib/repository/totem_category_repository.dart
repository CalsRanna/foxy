import 'package:foxy/entity/totem_category_entity.dart';
import 'package:foxy/infrastructure/database/mysql_error_util.dart';
import 'package:foxy/infrastructure/database/parse_util.dart';
import 'package:foxy/model/dbc/dbc_locale.dart';
import 'package:foxy/repository/dbc_locale_repository_mixin.dart';
import 'package:foxy/repository/repository_mixin.dart';
import 'package:foxy_annotation/repository_annotations.dart';
import 'package:laconic/laconic.dart';

part 'totem_category_repository.g.dart';

@FoxyRepository()
@FoxyFilter.text('id')
@FoxyFilter.text('name')
class TotemCategoryRepository
    with
        RepositoryMixin,
        DbcLocaleRepositoryMixin,
        _TotemCategoryRepositoryMixin {
  @override
  String get dbcLocaleTableName => _table;

  Future<int> countTotemCategories({TotemCategoryFilter? filter}) {
    return _applyFilter(laconic.table(_table), filter).count();
  }

  Future<List<BriefTotemCategoryEntity>> getBriefTotemCategories({
    int page = 1,
    TotemCategoryFilter? filter,
  }) async {
    var builder = _applyFilter(laconic.table(_table), filter);
    builder = builder
        .select([
          'ID',
          'Name_lang_zhCN as name',
          'TotemCategoryType',
          'TotemCategoryMask',
        ])
        .orderBy('ID')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize);
    final rows = await builder.get();
    return rows
        .map((row) => BriefTotemCategoryEntity.fromJson(row.toMap()))
        .toList();
  }

  Future<List<TotemCategoryEntity>> getTotemCategories() async {
    final rows = await laconic.table(_table).get();
    return rows
        .map((row) => TotemCategoryEntity.fromJson(row.toMap()))
        .toList();
  }

  QueryBuilder _applyFilter(QueryBuilder builder, TotemCategoryFilter? filter) {
    if (filter == null) return builder;
    if (filter.id.isNotEmpty) {
      builder = builder.where('ID', int.tryParse(filter.id) ?? 0);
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
