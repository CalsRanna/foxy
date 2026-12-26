import 'package:foxy/feature/game_data/world/entity/dbc_faction_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'dbc_faction_repository.g.dart';

@FoxyRepository(listQuery: true)
@FoxyFilter.integer('id')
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
}
