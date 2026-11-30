import 'package:foxy/entity/game_tele_entity.dart';
import 'package:foxy/infrastructure/database/mysql_error_util.dart';
import 'package:foxy/infrastructure/database/parse_util.dart';
import 'package:foxy/repository/repository_mixin.dart';
import 'package:foxy_annotation/repository_annotations.dart';
import 'package:laconic/laconic.dart';

part 'game_tele_repository.g.dart';

@FoxyRepository()
@FoxyFilter.text('id', column: 'gt.id')
@FoxyFilter.text('name', column: 'gt.name')
@FoxyFilter.text('map', column: 'gt.map')
class GameTeleRepository with RepositoryMixin, _GameTeleRepositoryMixin {
  @override
  Future<int> copyGameTele(int key) async {
    final source = await getGameTele(key);
    if (source == null) {
      throw RecordNotFoundException('record not found');
    }
    final copied = source.copyWith(id: await nextMaxPlusOne(_table, 'id'));
    await storeGameTele(copied);
    return copied.id;
  }

  @override
  Future<int> countGameTeles({GameTeleFilter? filter}) async {
    var builder = laconic.table('$_table as gt');
    builder = _applyFilter(builder, filter);
    return builder.count();
  }

  @override
  Future<GameTeleEntity> createGameTele() async {
    return GameTeleEntity(id: await nextMaxPlusOne(_table, 'id'));
  }

  @override
  Future<List<BriefGameTeleEntity>> getBriefGameTeles({
    int page = 1,
    GameTeleFilter? filter,
  }) async {
    final offset = (page - 1) * kPageSize;
    var builder = laconic
        .table('$_table as gt')
        .select([
          'gt.id',
          'gt.position_x',
          'gt.position_y',
          'gt.position_z',
          'gt.orientation',
          'gt.map',
          'gt.name',
          "coalesce(nullif(m.MapName_lang_zhCN, ''), m.MapName_lang_enUS) as mapName",
        ])
        .leftJoin('foxy.dbc_map as m', (join) => join.on('gt.map', 'm.ID'));
    builder = _applyFilter(builder, filter);
    final results = await builder
        .orderBy('gt.id')
        .limit(kPageSize)
        .offset(offset)
        .get();
    return results
        .map((row) => BriefGameTeleEntity.fromJson(row.toMap()))
        .toList();
  }

  @override
  QueryBuilder _applyFilter(QueryBuilder builder, GameTeleFilter? filter) {
    if (filter == null) return builder;
    if (filter.id.isNotEmpty) {
      builder = builder.where('gt.id', int.tryParse(filter.id) ?? 0);
    }
    if (filter.name.isNotEmpty) {
      builder = builder.where(
        'gt.name',
        '%${ParseUtil.escapeLike(filter.name)}%',
        comparator: 'like',
      );
    }
    if (filter.map.isNotEmpty) {
      builder = builder.where('gt.map', int.tryParse(filter.map) ?? 0);
    }
    return builder;
  }
}
