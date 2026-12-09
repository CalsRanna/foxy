import 'package:foxy/feature/game_data/item/entity/item_set_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'item_set_repository.g.dart';

@FoxyRepository()
@FoxyFilter.integer('id')
@FoxyFilter.text('name', column: 'Name_lang_zhCN')
class ItemSetRepository
    with RepositoryMixin, DbcLocaleRepositoryMixin, _ItemSetRepositoryMixin {
  @override
  String get dbcLocaleTableName => _table;

  @override
  Future<int> copyItemSet(int key) async {
    final source = await getItemSet(key);
    if (source == null) {
      throw RecordNotFoundException('record not found');
    }
    final copied = source.copyWith(id: await _getNextId());
    return storeItemSet(copied);
  }

  @override
  Future<ItemSetEntity> createItemSet() async {
    return ItemSetEntity(id: await _getNextId());
  }

  Future<int> _getNextId() async {
    final id = await nextMaxPlusOne(_table, 'ID');
    if (id > 0x7FFFFFFF) {
      throw IdExhaustedException('no free int32 ID left in ItemSet.dbc');
    }
    return id;
  }
}
