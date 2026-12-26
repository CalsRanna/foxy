import 'package:foxy/feature/game_data/spell/entity/spell_item_enchantment_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'spell_item_enchantment_repository.g.dart';

@FoxyRepository(listQuery: true)
@FoxyFilter.integer('id')
@FoxyFilter.text('name', column: 'Name_lang_zhCN')
class SpellItemEnchantmentRepository
    with
        RepositoryMixin,
        DbcLocaleRepositoryMixin,
        _SpellItemEnchantmentRepositoryMixin {
  @override
  String get dbcLocaleTableName => _table;
}
