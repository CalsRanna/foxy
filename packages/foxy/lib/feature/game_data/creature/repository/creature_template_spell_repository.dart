import 'package:foxy/feature/game_data/creature/entity/creature_template_spell_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'creature_template_spell_repository.g.dart';

@FoxyRepository(linkKey: ['creatureID'], retryOnDuplicate: false)
class CreatureTemplateSpellRepository
    with RepositoryMixin, _CreatureTemplateSpellRepositoryMixin {
  static const maxIndex = 7;
  static const minIndex = 0;
  static const primaryKeyColumns = {'CreatureID', 'Index'};

  @override
  Future<CreatureTemplateSpellKey> copyCreatureTemplateSpell(
    CreatureTemplateSpellKey key,
  ) async {
    final source = await getCreatureTemplateSpell(key);
    if (source == null) {
      throw RecordNotFoundException('record not found');
    }
    final blank = await createCreatureTemplateSpell(source.creatureID);
    final candidate = source.copyWith(index: blank.index);
    await storeCreatureTemplateSpell(candidate);
    return CreatureTemplateSpellKey.fromEntity(candidate);
  }

  @override
  Future<int> countCreatureTemplateSpells(int creatureID) {
    return laconic.table(_table).where('CreatureID', creatureID).count();
  }

  @override
  Future<CreatureTemplateSpellEntity> createCreatureTemplateSpell(
    int creatureID,
  ) async {
    return CreatureTemplateSpellEntity(
      creatureID: creatureID,
      index: await getNextIndex(creatureID),
    );
  }

  @override
  Future<List<BriefCreatureTemplateSpellEntity>> getBriefCreatureTemplateSpells(
    int creatureID, {
    int page = 1,
  }) async {
    final results = await laconic
        .table('$_table as cts')
        .select([
          'cts.CreatureID',
          'cts.`Index`',
          'cts.Spell',
          'cts.VerifiedBuild',
          'ds.Name_lang_zhCN as spellName',
          'ds.NameSubtext_lang_zhCN as spellSubtext',
          'dsi.TextureFilename as textureFilename',
        ])
        .leftJoin(
          'foxy.dbc_spell as ds',
          (join) => join.on('cts.Spell', 'ds.ID'),
        )
        .leftJoin(
          'foxy.dbc_spell_icon as dsi',
          (join) => join.on('ds.SpellIconID', 'dsi.ID'),
        )
        .where('cts.CreatureID', creatureID)
        .orderBy('cts.CreatureID')
        .orderBy('cts.`Index`')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize)
        .get();
    return results
        .map(
          (result) => BriefCreatureTemplateSpellEntity.fromJson(result.toMap()),
        )
        .toList();
  }

  Future<int> getNextIndex(int creatureID) async {
    final results = await laconic
        .table(_table)
        .select(['`Index`'])
        .where('CreatureID', creatureID)
        .get();
    return nextAvailableIndex(
      results.map((result) => (result.toMap()['Index'] as num).toInt()),
    );
  }

  @override
  Future<void> _beforeStore(
    CreatureTemplateSpellEntity creatureTemplateSpell,
  ) async {
    _validateIndex(creatureTemplateSpell.index);
  }

  @override
  Future<void> _beforeUpdate(
    CreatureTemplateSpellKey originalKey,
    CreatureTemplateSpellEntity creatureTemplateSpell,
  ) async {
    _validateIndex(creatureTemplateSpell.index);
  }

  static int nextAvailableIndex(Iterable<int> usedIndexes) {
    final used = usedIndexes.toSet();
    for (var index = minIndex; index <= maxIndex; index++) {
      if (!used.contains(index)) return index;
    }
    throw ValidationException(
      'creature skill slots are full; only $minIndex-$maxIndex are allowed',
    );
  }

  static void _validateIndex(int index) {
    if (index < minIndex || index > maxIndex) {
      throw ValidationException(
        'spell index must be between $minIndex and $maxIndex',
      );
    }
  }
}
