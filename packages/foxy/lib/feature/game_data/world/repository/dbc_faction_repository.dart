import 'package:foxy/feature/game_data/world/entity/dbc_faction_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'dbc_faction_repository.g.dart';

@FoxyRepository()
@FoxyFilter.text('id')
@FoxyFilter.text('name', column: 'Name_lang_zhCN')
class DbcFactionRepository
    with RepositoryMixin, DbcLocaleRepositoryMixin, _DbcFactionRepositoryMixin {
  @override
  String get dbcLocaleTableName => _table;

  @override
  Future<List<DbcFactionEntity>> getDbcFactions() async {
    var results = await laconic.table(_table).get();
    return results.map((e) => DbcFactionEntity.fromJson(e.toMap())).toList();
  }

  /// The generated `_applyFilter` matches text filters with `=`, so a partial
  /// faction name misses the real rows. The ID keeps exact matching; the name
  /// becomes a substring search.
  @override
  QueryBuilder _applyFilter(QueryBuilder builder, DbcFactionFilter? filter) {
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
