import 'package:foxy/feature/game_data/item/entity/dbc_item_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'dbc_item_repository.g.dart';

@FoxyRepository(linkKey: ['id'])
@FoxyFilter.integer('id')
@FoxyFilter.text('name', column: 'it.name')
@FoxyFilter.boolean('handEquippableOnly')
class DbcItemRepository with RepositoryMixin, _DbcItemRepositoryMixin {
  static const handEquippableInventoryTypes = [
    13,
    14,
    15,
    17,
    21,
    22,
    23,
    25,
    26,
  ];

  Future<int> copyDbcItem(int key) async {
    final source = await getDbcItem(key);
    if (source == null) {
      throw RecordNotFoundException('record not found');
    }
    final copied = source.copyWith(id: await nextMaxPlusOne(_table, 'ID'));
    return storeDbcItem(copied);
  }

  Future<int> countDbcItems({DbcItemFilter? filter}) {
    var builder = laconic.table('$_table as di');
    if (filter != null && filter.name.isNotEmpty) {
      builder = _joinItem(builder);
    }
    return _applyFilter(builder, filter).count();
  }

  Future<DbcItemEntity> createDbcItem() async =>
      DbcItemEntity(id: await nextMaxPlusOne(_table, 'ID'));

  Future<List<BriefDbcItemEntity>> getBriefDbcItems({
    int page = 1,
    DbcItemFilter? filter,
  }) async {
    var builder = _joinItem(laconic.table('$_table as di')).select([
      'di.ID',
      'di.ClassID',
      'di.SubclassID',
      'di.DisplayInfoID',
      'di.InventoryType',
      'it.name as itemName',
      if (localeEnabled) 'itl.Name as localeItemName',
    ]);
    builder = _applyFilter(builder, filter).orderBy('di.ID');
    final rows = await builder
        .limit(kPageSize)
        .offset((page - 1) * kPageSize)
        .get();
    return rows.map((row) => BriefDbcItemEntity.fromJson(row.toMap())).toList();
  }

  Future<List<DbcItemEntity>> getDbcItems() async {
    final rows = await laconic.table(_table).get();
    return rows.map((row) => DbcItemEntity.fromJson(row.toMap())).toList();
  }

  QueryBuilder _applyFilter(QueryBuilder builder, DbcItemFilter? filter) {
    if (filter == null) return builder;
    if (filter.id != 0) {
      builder = builder.where('di.ID', filter.id);
    }
    if (filter.handEquippableOnly) {
      builder = builder.whereIn(
        'di.InventoryType',
        handEquippableInventoryTypes,
      );
    }
    if (filter.name.isNotEmpty) {
      builder = builder.whereAny(
        ['it.name', if (localeEnabled) 'itl.Name'],
        '%${ParseUtil.escapeLike(filter.name)}%',
        comparator: 'like',
      );
    }
    return builder;
  }

  QueryBuilder _joinItem(QueryBuilder builder) {
    builder = builder.leftJoin(
      'item_template as it',
      (join) => join.on('di.ID', 'it.entry'),
    );
    if (localeEnabled) {
      builder = builder.leftJoin(
        'item_template_locale as itl',
        (join) => join.on('it.entry', 'itl.ID').where('itl.locale', 'zhCN'),
      );
    }
    return builder;
  }
}
