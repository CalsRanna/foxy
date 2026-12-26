import 'package:foxy/feature/game_data/world/entity/player_create_info_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'player_create_info_repository.g.dart';

@FoxyRepository(listQuery: true)
@FoxyFilter.integer('race')
@FoxyFilter.integer('class_')
class PlayerCreateInfoRepository
    with RepositoryMixin, _PlayerCreateInfoRepositoryMixin {
  // The generated query layer inlines the table-name literal (mixins cannot
  // access class statics); this only serves as a contract check.

  @override
  Future<PlayerCreateInfoKey> copyPlayerCreateInfo(PlayerCreateInfoKey key) {
    throw CopyNotSupportedException(
      'player create info uses race/class semantic keys; add a valid combination',
    );
  }

  @override
  Future<PlayerCreateInfoEntity> createPlayerCreateInfo() async {
    return const PlayerCreateInfoEntity();
  }

  @override
  Future<List<BriefPlayerCreateInfoEntity>> getBriefPlayerCreateInfos({
    int page = 1,
    PlayerCreateInfoFilter? filter,
  }) async {
    final builder = laconic
        .table('$_table as pci')
        .select([
          'pci.race',
          'pci.`class`',
          'pci.map',
          'pci.zone',
          'pci.position_x',
          'pci.position_y',
          'pci.position_z',
          'pci.orientation',
          '${LocalizedTextSql.preferredOrFallback('m.MapName_lang_zhCN', 'm.MapName_lang_enUS')} as mapName',
          '${LocalizedTextSql.preferredOrFallback('a.AreaName_lang_zhCN', 'a.AreaName_lang_enUS')} as zoneName',
        ])
        .leftJoin('foxy.dbc_map as m', (join) => join.on('pci.map', 'm.ID'))
        .leftJoin(
          'foxy.dbc_area_table as a',
          (join) => join.on('pci.zone', 'a.ID'),
        );
    final rows = await _applyFilter(builder, filter)
        .orderBy('pci.race')
        .orderBy('pci.`class`')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize)
        .get();
    return rows
        .map((row) => BriefPlayerCreateInfoEntity.fromJson(row.toMap()))
        .toList();
  }
}
