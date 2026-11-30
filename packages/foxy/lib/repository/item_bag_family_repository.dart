import 'package:foxy/entity/item_bag_family_entity.dart';
import 'package:foxy/infrastructure/database/mysql_error_util.dart';
import 'package:foxy/model/dbc/dbc_locale.dart';
import 'package:foxy/repository/dbc_locale_repository_mixin.dart';
import 'package:foxy/repository/repository_mixin.dart';
import 'package:foxy_annotation/repository_annotations.dart';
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
