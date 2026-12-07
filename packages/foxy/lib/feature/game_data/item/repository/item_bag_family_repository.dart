import 'package:foxy/feature/game_data/item/entity/item_bag_family_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'item_bag_family_repository.g.dart';

@FoxyRepository()
class ItemBagFamilyRepository
    with
        RepositoryMixin,
        DbcLocaleRepositoryMixin,
        _ItemBagFamilyRepositoryMixin {
  @override
  String get dbcLocaleTableName => _table;

  Future<int> countItemBagFamilies() => laconic.table(_table).count();

  Future<List<ItemBagFamilyEntity>> getItemBagFamilies() async {
    final rows = await laconic.table(_table).get();
    return rows
        .map((row) => ItemBagFamilyEntity.fromJson(row.toMap()))
        .toList();
  }
}
