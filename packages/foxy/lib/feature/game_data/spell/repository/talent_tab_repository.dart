import 'package:foxy/feature/game_data/spell/entity/talent_tab_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'talent_tab_repository.g.dart';

@FoxyRepository()
@FoxyFilter.integer('id')
@FoxyFilter.text('name')
class TalentTabRepository
    with RepositoryMixin, DbcLocaleRepositoryMixin, _TalentTabRepositoryMixin {
  @override
  String get dbcLocaleTableName => _table;

  Future<int> countTalentTabs({TalentTabFilter? filter}) {
    return _applyFilter(laconic.table(_table), filter).count();
  }

  Future<List<BriefTalentTabEntity>> getBriefTalentTabs({
    int page = 1,
    TalentTabFilter? filter,
  }) async {
    var builder = laconic.table('$_table as tt').select([
      'tt.ID',
      'tt.Name_lang_zhCN',
      'tt.ClassMask',
      'tt.CategoryEnumID',
      'tt.OrderIndex',
      'dsi.TextureFilename as textureFilename',
    ]);
    builder = builder.leftJoin(
      'foxy.dbc_spell_icon as dsi',
      (join) => join.on('tt.SpellIconID', 'dsi.ID'),
    );
    builder = _applyFilterTalentTab(builder, filter);
    final rows = await builder
        .orderBy('tt.ID')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize)
        .get();
    return rows
        .map((row) => BriefTalentTabEntity.fromJson(row.toMap()))
        .toList();
  }

  QueryBuilder _applyFilter(QueryBuilder builder, TalentTabFilter? filter) {
    if (filter == null) return builder;
    if (filter.id != 0) {
      builder = builder.where('ID', filter.id);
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

  /// Re-applies the generated filter against the aliased icon join; the
  /// generated `_applyFilter` targets the bare table name, and the joined
  /// icon table would make its `ID` column ambiguous.
  QueryBuilder _applyFilterTalentTab(
    QueryBuilder builder,
    TalentTabFilter? filter,
  ) {
    if (filter == null) return builder;
    if (filter.id != 0) {
      builder = builder.where('tt.ID', filter.id);
    }
    if (filter.name.isNotEmpty) {
      builder = builder.where(
        'tt.Name_lang_zhCN',
        '%${ParseUtil.escapeLike(filter.name)}%',
        comparator: 'like',
      );
    }
    return builder;
  }
}
