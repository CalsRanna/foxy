import 'package:foxy/feature/game_data/item/entity/item_random_properties_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'item_random_properties_repository.g.dart';

@FoxyRepository(listQuery: true)
@FoxyFilter.integer('id')
@FoxyFilter.text('name')
class ItemRandomPropertiesRepository
    with
        RepositoryMixin,
        DbcLocaleRepositoryMixin,
        _ItemRandomPropertiesRepositoryMixin {
  @override
  String get dbcLocaleTableName => _table;

  @override
  Future<int> copyItemRandomProperties(int key) async {
    final source = await getItemRandomProperties(key);
    if (source == null) {
      throw RecordNotFoundException('record not found');
    }
    final copied = source.copyWith(id: await nextMaxPlusOne(_table, 'ID'));
    return storeItemRandomProperties(copied);
  }

  @override
  QueryBuilder _applyFilter(
    QueryBuilder builder,
    ItemRandomPropertiesFilter? filter,
  ) {
    if (filter == null) return builder;
    if (filter.id != 0) {
      builder = builder.where('ID', filter.id);
    }
    if (filter.name.isNotEmpty) {
      builder = builder.whereAny(
        ['Name_lang_zhCN', 'Name_lang_enUS', 'Name'],
        '%${ParseUtil.escapeLike(filter.name)}%',
        comparator: 'like',
      );
    }
    return builder;
  }
}
