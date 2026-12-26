import 'package:foxy/feature/game_data/spell/entity/talent_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'talent_repository.g.dart';

@FoxyRepository(listQuery: true)
@FoxyFilter.integer('id')
@FoxyFilter.text('spell', column: 'ds.Name_lang_zhCN')
class TalentRepository with RepositoryMixin, _TalentRepositoryMixin {
  @override
  Future<int> copyTalent(int key) async {
    final source = await getTalent(key);
    if (source == null) {
      throw RecordNotFoundException('record not found');
    }
    final copied = source.copyWith(id: await _getNextId());
    return storeTalent(copied);
  }

  @override
  Future<int> countTalents({TalentFilter? filter}) async {
    var builder = laconic.table('$_table as dt');
    builder = _applyFilter(builder, filter);
    return builder.count();
  }

  @override
  Future<TalentEntity> createTalent() async {
    return TalentEntity(id: await _getNextId());
  }

  @override
  Future<List<BriefTalentEntity>> getBriefTalents({
    int page = 1,
    TalentFilter? filter,
  }) async {
    var offset = (page - 1) * kPageSize;
    var builder = laconic.table('$_table as dt');
    const fields = [
      'dt.ID',
      'dt.TabID',
      'dt.TierID',
      'dt.ColumnIndex',
      'dt.SpellRank0',
      'dtt.Name_lang_enUS as tabNameEnUS',
      'dtt.Name_lang_zhCN as tabNameZhCN',
      'ds.Name_lang_enUS as spellNameEnUS',
      'ds.Name_lang_zhCN as spellNameZhCN',
      'ds.Description_lang_enUS as spellDescriptionEnUS',
      'ds.Description_lang_zhCN as spellDescriptionZhCN',
      'dsi.TextureFilename as textureFilename',
      'dtti.TextureFilename as tabTextureFilename',
    ];
    builder = builder.select(fields);
    builder = builder.leftJoin(
      'foxy.dbc_talent_tab as dtt',
      (join) => join.on('dt.TabID', 'dtt.ID'),
    );
    builder = builder.leftJoin(
      'foxy.dbc_spell as ds',
      (join) => join.on('dt.SpellRank0', 'ds.ID'),
    );
    builder = builder.leftJoin(
      'foxy.dbc_spell_icon as dsi',
      (join) => join.on('ds.SpellIconID', 'dsi.ID'),
    );
    builder = builder.leftJoin(
      'foxy.dbc_spell_icon as dtti',
      (join) => join.on('dtt.SpellIconID', 'dtti.ID'),
    );
    builder = _applyFilter(builder, filter);
    builder = builder.orderBy('dt.ID');
    builder = builder.limit(kPageSize).offset(offset);
    final results = await builder.get();
    return results.map((e) => BriefTalentEntity.fromJson(e.toMap())).toList();
  }

  @override
  QueryBuilder _applyFilter(QueryBuilder builder, TalentFilter? filter) {
    if (filter == null) return builder;
    if (filter.id != 0) {
      builder = builder.where('dt.ID', filter.id);
    }
    final spell = filter.spell.trim();
    if (spell.isEmpty) return builder;
    const ranks = [
      'dt.SpellRank0',
      'dt.SpellRank1',
      'dt.SpellRank2',
      'dt.SpellRank3',
      'dt.SpellRank4',
      'dt.SpellRank5',
      'dt.SpellRank6',
      'dt.SpellRank7',
      'dt.SpellRank8',
    ];
    final spellId = int.tryParse(spell);
    if (spellId != null) {
      return spellId == 0 ? builder : builder.whereAny(ranks, spellId);
    }
    // Ignore empty ranks without forcing a range scan on the spell index.
    final slots = ranks.map((rank) => 'NULLIF($rank, 0)').join(', ');
    return builder.whereExists(
      (query) => query
          .from('foxy.dbc_spell as s')
          .whereRaw('s.ID IN ($slots)')
          .whereAny(
            ['s.Name_lang_zhCN', 's.Name_lang_enUS'],
            '%${ParseUtil.escapeLike(spell)}%',
            comparator: 'like',
          ),
    );
  }

  Future<int> _getNextId() async {
    final id = await nextMaxPlusOne(_table, 'ID');
    if (id > 0x7fffffff) {
      throw IdExhaustedException('Talent ID exceeds DBC int32 range');
    }
    return id;
  }
}
