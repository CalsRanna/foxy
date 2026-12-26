import 'package:foxy/feature/game_data/spell/entity/spell_bonus_data_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'spell_bonus_data_repository.g.dart';

@FoxyRepository(linkKey: ['entry'])
class SpellBonusDataRepository
    with RepositoryMixin, _SpellBonusDataRepositoryMixin {
  Future<void> copySpellBonusData(int key) async {
    throw CopyNotSupportedException(
      'spell bonus data cannot be auto-copied; add a new record for a valid spell',
    );
  }

  Future<SpellBonusDataEntity> createSpellBonusData(int entry) async {
    return SpellBonusDataEntity(entry: entry);
  }
}
