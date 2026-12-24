import 'package:foxy/feature/game_data/spell/entity/spell_area_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'spell_area_repository.g.dart';

@FoxyRepository(linkKey: ['spell'])
class SpellAreaRepository with RepositoryMixin, _SpellAreaRepositoryMixin {
  @override
  Future<SpellAreaKey> copySpellArea(SpellAreaKey key) async {
    throw CopyNotSupportedException(
      'spell area records cannot be auto-copied; add a new record and select a valid area',
    );
  }

  @override
  Future<int> countSpellAreas(int spell) {
    return laconic.table(_table).where('spell', spell).count();
  }

  @override
  Future<SpellAreaEntity> createSpellArea(int spell) async {
    return SpellAreaEntity(spell: spell);
  }

  @override
  Future<List<BriefSpellAreaEntity>> getBriefSpellAreas(
    int spell, {
    int page = 1,
  }) async {
    final localized = localeEnabled;
    var builder = laconic
        .table('$_table as sa')
        .select([
          'sa.spell',
          'sa.area',
          'sa.quest_start',
          'sa.quest_end',
          'sa.aura_spell',
          'sa.racemask',
          'sa.gender',
          'sa.quest_start_status',
          'sa.quest_end_status',
          '${LocalizedTextSql.preferredOrFallback('a.AreaName_lang_zhCN', 'a.AreaName_lang_enUS')} as areaName',
          localized
              ? "${LocalizedTextSql.preferredOrFallback('qsl.Title', 'qs.LogTitle')} as questStartTitle"
              : 'qs.LogTitle as questStartTitle',
          localized
              ? "${LocalizedTextSql.preferredOrFallback('qel.Title', 'qe.LogTitle')} as questEndTitle"
              : 'qe.LogTitle as questEndTitle',
          '${LocalizedTextSql.preferredOrFallback('ds.Name_lang_zhCN', 'ds.Name_lang_enUS')} as auraSpellName',
          'dsi.TextureFilename as auraSpellTextureFilename',
        ])
        .leftJoin(
          'foxy.dbc_area_table as a',
          (join) => join.on('sa.area', 'a.ID'),
        )
        .leftJoin(
          'quest_template as qs',
          (join) => join.on('sa.quest_start', 'qs.ID'),
        )
        .leftJoin(
          'quest_template as qe',
          (join) => join.on('sa.quest_end', 'qe.ID'),
        )
        .leftJoin(
          'foxy.dbc_spell as ds',
          (join) => join.on('ABS(sa.aura_spell)', 'ds.ID'),
        )
        .leftJoin(
          'foxy.dbc_spell_icon as dsi',
          (join) => join.on('ds.SpellIconID', 'dsi.ID'),
        );
    if (localized) {
      builder = builder
          .leftJoin(
            'quest_template_locale as qsl',
            (join) => join.on('qs.ID', 'qsl.ID').where('qsl.locale', 'zhCN'),
          )
          .leftJoin(
            'quest_template_locale as qel',
            (join) => join.on('qe.ID', 'qel.ID').where('qel.locale', 'zhCN'),
          );
    }
    final results = await builder
        .where('sa.spell', spell)
        .orderBy('sa.area')
        .orderBy('sa.quest_start')
        .orderBy('sa.aura_spell')
        .orderBy('sa.racemask')
        .orderBy('sa.gender')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize)
        .get();
    return results
        .map((row) => BriefSpellAreaEntity.fromJson(row.toMap()))
        .toList();
  }
}
