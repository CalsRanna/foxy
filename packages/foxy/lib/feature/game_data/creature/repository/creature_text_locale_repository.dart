import 'package:foxy/feature/game_data/creature/entity/creature_text_entity.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_text_locale_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'creature_text_locale_repository.g.dart';

@FoxyRepository()
class CreatureTextLocaleRepository
    with RepositoryMixin, _CreatureTextLocaleRepositoryMixin {
  static const primaryKeyColumns = {'CreatureID', 'GroupID', 'ID', 'Locale'};

  Future<List<CreatureTextLocaleEntity>> getCreatureTextLocalesForText(
    CreatureTextKey key,
  ) async {
    final results = await laconic
        .table(_table)
        .where('CreatureID', key.creatureId)
        .where('GroupID', key.groupId)
        .where('ID', key.id)
        .orderBy('Locale')
        .get();
    return results
        .map((row) => CreatureTextLocaleEntity.fromJson(row.toMap()))
        .toList();
  }
}
