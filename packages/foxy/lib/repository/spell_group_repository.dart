import 'package:foxy/entity/spell_group_entity.dart';
import 'package:foxy/infrastructure/database/mysql_error_util.dart';
import 'package:foxy/repository/repository_mixin.dart';
import 'package:foxy_annotation/repository_annotations.dart';
import 'package:laconic/laconic.dart';

part 'spell_group_repository.g.dart';

@FoxyRepository(linkKey: ['id'])
class SpellGroupRepository with RepositoryMixin, _SpellGroupRepositoryMixin {
  @override
  Future<SpellGroupKey> copySpellGroup(SpellGroupKey key) async {
    throw CopyNotSupportedException(
      'spell ID is part of a composite primary key; add a new member instead',
    );
  }

  @override
  Future<int> countSpellGroups(int id) {
    return laconic.table(_table).where('id', id).count();
  }

  @override
  Future<SpellGroupEntity> createSpellGroup(int id) async {
    return SpellGroupEntity(id: id);
  }

  @override
  Future<List<BriefSpellGroupEntity>> getBriefSpellGroups(
    int id, {
    int page = 1,
  }) async {
    final results = await laconic
        .table('$_table as sg')
        .select([
          'sg.id',
          'sg.spell_id',
          'ds.Name_lang_zhCN as spellName',
          'ds.NameSubtext_lang_zhCN as spellSubtext',
          'dsi.TextureFilename as textureFilename',
        ])
        .leftJoin(
          'foxy.dbc_spell as ds',
          (join) => join.on('sg.spell_id', 'ds.ID'),
        )
        .leftJoin(
          'foxy.dbc_spell_icon as dsi',
          (join) => join.on('ds.SpellIconID', 'dsi.ID'),
        )
        .where('sg.id', id)
        .orderBy('sg.spell_id')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize)
        .get();
    return results
        .map((row) => BriefSpellGroupEntity.fromJson(row.toMap()))
        .toList();
  }
}
