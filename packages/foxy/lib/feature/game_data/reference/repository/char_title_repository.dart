import 'package:foxy/feature/game_data/reference/entity/char_title_entity.dart';
import 'package:foxy/feature/game_data/reference/repository/dbc_brief_text.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'char_title_repository.g.dart';

@FoxyRepository()
@FoxyFilter.integer('id')
@FoxyFilter.text('name')
class CharTitleRepository
    with RepositoryMixin, DbcLocaleRepositoryMixin, _CharTitleRepositoryMixin {
  @override
  String get dbcLocaleTableName => _table;

  Future<int> countCharTitles({CharTitleFilter? filter}) async {
    var builder = laconic.table(_table);
    builder = _applyFilter(builder, filter);
    return builder.count();
  }

  Future<List<BriefCharTitleEntity>> getBriefCharTitles({
    int page = 1,
    CharTitleFilter? filter,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table(_table);
    builder = builder.select([
      'ID',
      DbcLocaleFields.charTitlesName.briefTextSql,
    ]);
    builder = _applyFilter(builder, filter);
    builder = builder.orderBy('ID');
    builder = builder.limit(kPageSize).offset(offset);
    var results = await builder.get();
    return results
        .map((e) => BriefCharTitleEntity.fromJson(e.toMap()))
        .toList();
  }

  QueryBuilder _applyFilter(QueryBuilder builder, CharTitleFilter? filter) {
    if (filter == null) return builder;
    if (filter.id != 0) {
      builder = builder.where('ID', filter.id);
    }
    if (filter.name.isNotEmpty) {
      builder = builder.whereAny(
        DbcLocaleFields.charTitlesName.searchColumns,
        '%${ParseUtil.escapeLike(filter.name)}%',
        comparator: 'like',
      );
    }
    return builder;
  }
}
