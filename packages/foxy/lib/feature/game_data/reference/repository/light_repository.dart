import 'package:foxy/feature/game_data/reference/entity/light_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'light_repository.g.dart';

@FoxyRepository()
@FoxyFilter.integer('id')
@FoxyFilter.text('map', column: 'm.MapName_lang_zhCN')
class LightRepository with RepositoryMixin, _LightRepositoryMixin {
  Future<int> copyLight(int key) async {
    final source = await getLight(key);
    if (source == null) {
      throw RecordNotFoundException('record not found');
    }
    final copied = LightEntity.fromJson({
      ...source.toJson(),
      'ID': await nextMaxPlusOne(_table, 'ID'),
    });
    return storeLight(copied);
  }

  Future<int> countLights({LightFilter? filter}) =>
      _filteredQuery(filter).count();

  Future<LightEntity> createLight() async =>
      LightEntity(id: await nextMaxPlusOne(_table, 'ID'));

  Future<List<BriefLightEntity>> getBriefLights({
    int page = 1,
    LightFilter? filter,
  }) async {
    final rows = await _filteredQuery(filter)
        .select([
          'l.ID',
          'l.ContinentID',
          'l.GameCoords0',
          'l.GameCoords1',
          'l.GameCoords2',
          '${LocalizedTextSql.preferredOrFallback('m.MapName_lang_zhCN', 'm.MapName_lang_enUS')} as mapName',
        ])
        .orderBy('l.ID')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize)
        .get();
    return rows.map((row) => BriefLightEntity.fromJson(row.toMap())).toList();
  }

  Future<List<LightEntity>> getLights() async {
    final rows = await laconic.table(_table).get();
    return rows.map((row) => LightEntity.fromJson(row.toMap())).toList();
  }

  QueryBuilder _filteredQuery(LightFilter? filter) {
    var builder = laconic
        .table('$_table as l')
        .leftJoin(
          'foxy.dbc_map as m',
          (join) => join.on('l.ContinentID', 'm.ID'),
        );
    if (filter == null) return builder;
    if (filter.id != 0) builder = builder.where('l.ID', filter.id);
    final map = filter.map.trim();
    if (map.isEmpty) return builder;
    final id = int.tryParse(map);
    if (id != null) return builder.where('l.ContinentID', id);
    return builder.whereAny(
      ['m.MapName_lang_zhCN', 'm.MapName_lang_enUS'],
      '%${ParseUtil.escapeLike(map)}%',
      comparator: 'like',
    );
  }
}
