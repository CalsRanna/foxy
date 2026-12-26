import 'package:foxy/feature/game_data/item/entity/item_purchase_group_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'item_purchase_group_repository.g.dart';

@FoxyRepository()
@FoxyFilter.integer('id')
@FoxyFilter.text('name')
class ItemPurchaseGroupRepository
    with
        RepositoryMixin,
        DbcLocaleRepositoryMixin,
        _ItemPurchaseGroupRepositoryMixin {
  @override
  String get dbcLocaleTableName => _table;

  Future<int> countItemPurchaseGroups({ItemPurchaseGroupFilter? filter}) {
    return _applyFilter(laconic.table(_table), filter).count();
  }

  Future<List<BriefItemPurchaseGroupEntity>> getBriefItemPurchaseGroups({
    int page = 1,
    ItemPurchaseGroupFilter? filter,
  }) async {
    var builder = laconic.table(_table).select(['ID', 'Name_lang_zhCN']);
    builder = _applyFilter(builder, filter);
    final rows = await builder
        .orderBy('ID')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize)
        .get();
    return rows
        .map((row) => BriefItemPurchaseGroupEntity.fromJson(row.toMap()))
        .toList();
  }

  QueryBuilder _applyFilter(
    QueryBuilder builder,
    ItemPurchaseGroupFilter? filter,
  ) {
    if (filter == null) return builder;
    if (filter.id != 0) {
      builder = builder.where('ID', filter.id);
    }
    if (filter.name.isNotEmpty) {
      builder = builder.where(
        'Name_lang_zhCN',
        '%${ParseUtil.escapeLike(filter.name)}%',
        comparator: 'like',
      );
    }
    return builder;
  }
}
