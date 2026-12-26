import 'package:foxy/feature/game_data/item/entity/item_random_suffix_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'item_random_suffix_repository.g.dart';

@FoxyRepository(listQuery: true)
@FoxyFilter.integer('id')
@FoxyFilter.text('name', column: 'Name_lang_zhCN')
class ItemRandomSuffixRepository
    with
        RepositoryMixin,
        DbcLocaleRepositoryMixin,
        _ItemRandomSuffixRepositoryMixin {
  @override
  String get dbcLocaleTableName => _table;

  @override
  Future<int> copyItemRandomSuffix(int key) async {
    final source = await getItemRandomSuffix(key);
    if (source == null) {
      throw RecordNotFoundException('record not found');
    }
    final copied = source.copyWith(id: await nextMaxPlusOne(_table, 'ID'));
    return storeItemRandomSuffix(copied);
  }

  @override
  QueryBuilder _applyFilter(
    QueryBuilder builder,
    ItemRandomSuffixFilter? filter,
  ) {
    if (filter == null) return builder;
    if (filter.id != 0) {
      builder = builder.where('ID', filter.id);
    }
    if (filter.name.isNotEmpty) {
      builder = builder.whereAny(
        ['Name_lang_zhCN', 'Name_lang_enUS', 'InternalName'],
        '%${ParseUtil.escapeLike(filter.name)}%',
        comparator: 'like',
      );
    }
    return builder;
  }
}
