import 'package:foxy/feature/game_data/spell/entity/spell_enchant_proc_data_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'spell_enchant_proc_data_repository.g.dart';

@FoxyRepository(linkKey: ['entry'])
class SpellEnchantProcDataRepository
    with RepositoryMixin, _SpellEnchantProcDataRepositoryMixin {
  Future<SpellEnchantProcDataEntity> createSpellEnchantProcData([
    int? entry,
  ]) async {
    return SpellEnchantProcDataEntity(
      entry: entry ?? await nextMaxPlusOne(_table, 'entry'),
    );
  }
}
