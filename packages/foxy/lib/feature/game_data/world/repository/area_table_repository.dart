import 'package:foxy/feature/game_data/world/entity/area_table_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'area_table_repository.g.dart';

@FoxyRepository(listQuery: true)
@FoxyFilter.integer('id', column: 'a.ID')
@FoxyFilter.text('name', column: 'a.AreaName_lang_zhCN')
class AreaTableRepository
    with RepositoryMixin, DbcLocaleRepositoryMixin, _AreaTableRepositoryMixin {
  @override
  String get dbcLocaleTableName => _table;

  @override
  Future<int> copyAreaTable(int key) async {
    final source = await getAreaTable(key);
    if (source == null) {
      throw RecordNotFoundException('record not found');
    }
    final copied = source.copyWith(
      id: await nextMaxPlusOne(_table, 'ID'),
      areaBit: await nextMaxPlusOne(_table, 'AreaBit'),
    );
    return storeAreaTable(copied);
  }

  @override
  Future<int> countAreaTables({AreaTableFilter? filter}) =>
      _applyFilter(laconic.table('$_table as a'), filter).count();

  @override
  Future<AreaTableEntity> createAreaTable() async {
    return AreaTableEntity(
      id: await nextMaxPlusOne(_table, 'ID'),
      areaBit: await nextMaxPlusOne(_table, 'AreaBit'),
    );
  }

  @override
  Future<List<BriefAreaTableEntity>> getBriefAreaTables({
    int page = 1,
    AreaTableFilter? filter,
  }) async {
    final builder = laconic
        .table('$_table as a')
        .select([
          'a.ID',
          'a.ContinentID',
          'a.ZoneMusic',
          'a.ExplorationLevel',
          'a.AreaName_lang_zhCN',
          'a.MinElevation',
          '${LocalizedTextSql.preferredOrFallback('m.MapName_lang_zhCN', 'm.MapName_lang_enUS')} as mapName',
          'zm.SetName as zoneMusicName',
        ])
        .leftJoin(
          'foxy.dbc_map as m',
          (join) => join.on('a.ContinentID', 'm.ID'),
        )
        .leftJoin(
          'foxy.dbc_zone_music as zm',
          (join) => join.on('a.ZoneMusic', 'zm.ID'),
        );
    final rows = await _applyFilter(
      builder,
      filter,
    ).orderBy('a.ID').limit(kPageSize).offset((page - 1) * kPageSize).get();
    return rows
        .map((row) => BriefAreaTableEntity.fromJson(row.toMap()))
        .toList();
  }

  Future<bool> isAreaBitAvailable(int areaBit, {int? excludingKey}) async {
    var builder = laconic.table(_table).where('AreaBit', areaBit);
    if (excludingKey != null) {
      builder = builder.where('ID', excludingKey, comparator: '!=');
    }
    final count = await builder.count();
    return count == 0;
  }

  @override
  Future<void> _beforeStore(AreaTableEntity areaTable) =>
      _validate(areaTable, originalKey: null);

  @override
  Future<void> _beforeUpdate(int originalKey, AreaTableEntity areaTable) =>
      _validate(areaTable, originalKey: originalKey);

  Future<void> _validate(
    AreaTableEntity value, {
    required int? originalKey,
  }) async {
    if (value.parentAreaId > 0 &&
        await getAreaTable(value.parentAreaId) == null) {
      throw RecordNotFoundException(
        'parent area ${value.parentAreaId} does not exist',
      );
    }
    if (!await isAreaBitAvailable(value.areaBit, excludingKey: originalKey)) {
      throw DuplicateKeyException(
        'exploration bit index ${value.areaBit} is already used by another area',
      );
    }
  }
}
