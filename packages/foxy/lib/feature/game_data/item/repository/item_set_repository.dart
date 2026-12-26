import 'package:foxy/feature/game_data/item/entity/item_set_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'item_set_repository.g.dart';

@FoxyRepository(listQuery: true)
@FoxyFilter.integer('id', column: 's.ID')
@FoxyFilter.text('name', column: 's.Name_lang_zhCN')
class ItemSetRepository
    with RepositoryMixin, DbcLocaleRepositoryMixin, _ItemSetRepositoryMixin {
  @override
  String get dbcLocaleTableName => _table;

  @override
  Future<int> copyItemSet(int key) async {
    final source = await getItemSet(key);
    if (source == null) {
      throw RecordNotFoundException('record not found');
    }
    final copied = source.copyWith(id: await _getNextId());
    return storeItemSet(copied);
  }

  @override
  Future<int> countItemSets({ItemSetFilter? filter}) =>
      _applyFilter(laconic.table('$_table as s'), filter).count();

  @override
  Future<ItemSetEntity> createItemSet() async {
    return ItemSetEntity(id: await _getNextId());
  }

  @override
  Future<List<BriefItemSetEntity>> getBriefItemSets({
    int page = 1,
    ItemSetFilter? filter,
  }) async {
    var builder = laconic
        .table('$_table as s')
        .select([
          's.ID',
          's.Name_lang_zhCN',
          's.RequiredSkill',
          's.RequiredSkillRank',
          '${LocalizedTextSql.preferredOrFallback('sl.DisplayName_lang_zhCN', 'sl.DisplayName_lang_enUS')} as requiredSkillName',
        ])
        .leftJoin(
          'foxy.dbc_skill_line as sl',
          (join) => join.on('s.RequiredSkill', 'sl.ID'),
        );
    builder = _applyFilter(builder, filter);
    final rows = await builder
        .orderBy('s.ID')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize)
        .get();
    return rows.map((row) => BriefItemSetEntity.fromJson(row.toMap())).toList();
  }

  Future<int> _getNextId() async {
    final id = await nextMaxPlusOne(_table, 'ID');
    if (id > 0x7FFFFFFF) {
      throw IdExhaustedException('no free int32 ID left in ItemSet.dbc');
    }
    return id;
  }
}
