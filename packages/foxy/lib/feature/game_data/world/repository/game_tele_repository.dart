import 'package:foxy/feature/game_data/world/entity/game_tele_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'game_tele_repository.g.dart';

@FoxyRepository(listQuery: true)
@FoxyFilter.integer('id', column: 'gt.id')
@FoxyFilter.text('name', column: 'gt.name')
@FoxyFilter.text('map', column: 'm.MapName_lang_zhCN')
class GameTeleRepository with RepositoryMixin, _GameTeleRepositoryMixin {
  @override
  Future<int> copyGameTele(int key) async {
    final source = await getGameTele(key);
    if (source == null) {
      throw RecordNotFoundException('record not found');
    }
    final copied = source.copyWith(id: await nextMaxPlusOne(_table, 'id'));
    return storeGameTele(copied);
  }

  @override
  Future<int> countGameTeles({GameTeleFilter? filter}) =>
      _filteredQuery(filter).count();

  @override
  Future<GameTeleEntity> createGameTele() async {
    return GameTeleEntity(id: await nextMaxPlusOne(_table, 'id'));
  }

  @override
  Future<List<BriefGameTeleEntity>> getBriefGameTeles({
    int page = 1,
    GameTeleFilter? filter,
  }) async {
    final results = await _filteredQuery(filter)
        .select([
          'gt.id',
          'gt.position_x',
          'gt.position_y',
          'gt.position_z',
          'gt.orientation',
          'gt.map',
          'gt.name',
          '${LocalizedTextSql.preferredOrFallback('m.MapName_lang_zhCN', 'm.MapName_lang_enUS')} as mapName',
        ])
        .orderBy('gt.id')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize)
        .get();
    return results
        .map((row) => BriefGameTeleEntity.fromJson(row.toMap()))
        .toList();
  }

  QueryBuilder _filteredQuery(GameTeleFilter? filter) {
    var builder = laconic
        .table('$_table as gt')
        .leftJoin('foxy.dbc_map as m', (join) => join.on('gt.map', 'm.ID'));
    if (filter == null) return builder;
    builder = _applyFilter(builder, filter.copyWith(map: ''));
    final map = filter.map.trim();
    if (map.isEmpty) return builder;
    final id = int.tryParse(map);
    if (id != null) return builder.where('gt.map', id);
    return builder.whereAny(
      ['m.MapName_lang_zhCN', 'm.MapName_lang_enUS'],
      '%${ParseUtil.escapeLike(map)}%',
      comparator: 'like',
    );
  }
}
