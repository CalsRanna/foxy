import 'package:foxy/entity/spell_enchant_proc_data_entity.dart';
import 'package:foxy/infrastructure/database/mysql_error_util.dart';
import 'package:foxy/repository/repository_mixin.dart';
import 'package:foxy_annotation/repository_annotations.dart';
import 'package:laconic/laconic.dart';

part 'spell_enchant_proc_data_repository.g.dart';

@FoxyRepository()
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
