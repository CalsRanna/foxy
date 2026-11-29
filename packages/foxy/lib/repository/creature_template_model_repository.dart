import 'package:foxy/entity/creature_template_model_entity.dart';
import 'package:foxy/infrastructure/database/mysql_error_util.dart';
import 'package:foxy/repository/repository_mixin.dart';
import 'package:foxy_annotation/repository_annotations.dart';
import 'package:laconic/laconic.dart';

part 'creature_template_model_repository.g.dart';

@FoxyRepository(linkKey: ['creatureID'])
class CreatureTemplateModelRepository
    with RepositoryMixin, _CreatureTemplateModelRepositoryMixin {
  static const primaryKeyColumns = {'CreatureID', 'Idx'};

  @override
  Future<CreatureTemplateModelKey> copyCreatureTemplateModel(
    CreatureTemplateModelKey key,
  ) async {
    final source = await getCreatureTemplateModel(key);
    if (source == null) {
      throw RecordNotFoundException('record not found');
    }
    final blank = await createCreatureTemplateModel(source.creatureID);
    final candidate = source.copyWith(idx: blank.idx);
    await storeCreatureTemplateModel(candidate);
    return CreatureTemplateModelKey.fromEntity(candidate);
  }

  @override
  Future<int> countCreatureTemplateModels(int creatureID) {
    return laconic.table(_table).where('CreatureID', creatureID).count();
  }

  @override
  Future<CreatureTemplateModelEntity> createCreatureTemplateModel(
    int creatureID,
  ) async {
    return CreatureTemplateModelEntity(
      creatureID: creatureID,
      idx: await getNextIdx(creatureID),
    );
  }

  @override
  Future<List<BriefCreatureTemplateModelEntity>> getBriefCreatureTemplateModels(
    int creatureID, {
    int page = 1,
  }) async {
    final results = await laconic
        .table('$_table as ctm')
        .select([
          'ctm.CreatureID',
          'ctm.Idx',
          'ctm.CreatureDisplayID',
          'ctm.DisplayScale',
          'ctm.Probability',
          'ctm.VerifiedBuild',
          'cmd.ModelName as modelName',
        ])
        .leftJoin(
          'foxy.dbc_creature_display_info as cdi',
          (join) => join.on('ctm.CreatureDisplayID', 'cdi.ID'),
        )
        .leftJoin(
          'foxy.dbc_creature_model_data as cmd',
          (join) => join.on('cdi.ModelID', 'cmd.ID'),
        )
        .where('ctm.CreatureID', creatureID)
        .orderBy('ctm.CreatureID')
        .orderBy('ctm.Idx')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize)
        .get();
    return results
        .map(
          (result) => BriefCreatureTemplateModelEntity.fromJson(result.toMap()),
        )
        .toList();
  }

  Future<int> getNextIdx(int creatureID) async {
    final results = await laconic
        .table(_table)
        .select(['Idx'])
        .where('CreatureID', creatureID)
        .get();
    return nextAvailableIdx(
      results.map((result) => (result.toMap()['Idx'] as num).toInt()),
    );
  }

  static int nextAvailableIdx(Iterable<int> usedIndexes) {
    final used = usedIndexes.toSet();
    var idx = 0;
    while (used.contains(idx)) {
      idx++;
    }
    return idx;
  }
}
