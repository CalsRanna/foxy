import 'package:foxy/entity/spell_proc_entity.dart';
import 'package:foxy/infrastructure/database/mysql_error_util.dart';
import 'package:foxy/repository/repository_mixin.dart';
import 'package:foxy_annotation/repository_annotations.dart';
import 'package:laconic/laconic.dart';

part 'spell_proc_repository.g.dart';

@FoxyRepository()
class SpellProcRepository with RepositoryMixin, _SpellProcRepositoryMixin {
  Future<SpellProcEntity> createSpellProc([int? spellId]) async {
    return SpellProcEntity(
      spellId: spellId ?? await nextMaxPlusOne(_table, 'SpellId'),
    );
  }
}
