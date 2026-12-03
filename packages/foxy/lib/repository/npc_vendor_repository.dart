import 'package:foxy/entity/npc_vendor_entity.dart';
import 'package:foxy/infrastructure/database/mysql_error_util.dart';
import 'package:foxy/infrastructure/database/parse_util.dart';
import 'package:foxy/repository/repository_mixin.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:laconic/laconic.dart';

part 'npc_vendor_repository.g.dart';

@FoxyRepository(linkKey: ['entry'])
class NpcVendorRepository with RepositoryMixin, _NpcVendorRepositoryMixin {
  static const primaryKeyColumns = {'entry', 'item', 'ExtendedCost'};

  Future<int> countAllNpcVendors({
    String entry = '',
    String item = '',
    String itemName = '',
    String extendedCost = '',
  }) async {
    final needsItemJoin = itemName.isNotEmpty;
    var builder = laconic.table('$_table as nv');
    if (needsItemJoin) {
      builder = builder.leftJoin(
        'item_template as it',
        (join) => join.on('nv.item', 'it.entry'),
      );
      if (localeEnabled) {
        builder = builder.leftJoin(
          'item_template_locale as itl',
          (join) => join.on('it.entry', 'itl.ID').where('itl.locale', 'zhCN'),
        );
      }
    }
    builder = _applyGlobalFilter(
      builder,
      entry: entry,
      item: item,
      itemName: itemName,
      extendedCost: extendedCost,
    );
    return builder.count();
  }

  @override
  Future<int> countNpcVendors(int entry) {
    return laconic.table(_table).where('entry', entry).count();
  }

  @override
  Future<NpcVendorEntity> createNpcVendor(int entry) async {
    final nextSlot = await nextMaxPlusOne(
      _table,
      'slot',
      where: {'entry': entry},
      firstValue: 0,
    );
    return NpcVendorEntity(entry: entry, slot: nextSlot);
  }

  Future<List<BriefNpcVendorEntity>> getAllBriefNpcVendors({
    String entry = '',
    String item = '',
    String itemName = '',
    String extendedCost = '',
    int page = 1,
  }) async {
    var builder = laconic.table('$_table as nv');
    final fields = <String>[
      'nv.entry',
      'nv.slot',
      'nv.item',
      'nv.maxcount',
      'nv.incrtime',
      'nv.ExtendedCost',
      'it.name as itemName',
      if (localeEnabled) 'itl.Name as itemLocaleName',
      'it.Quality as itemQuality',
      'didi.InventoryIcon0 as itemIcon',
    ];
    builder = builder.select(fields);
    builder = builder.leftJoin(
      'item_template as it',
      (join) => join.on('nv.item', 'it.entry'),
    );
    if (localeEnabled) {
      builder = builder.leftJoin(
        'item_template_locale as itl',
        (join) => join.on('it.entry', 'itl.ID').where('itl.locale', 'zhCN'),
      );
    }
    builder = builder.leftJoin(
      'foxy.dbc_item_display_info as didi',
      (join) => join.on('it.displayid', 'didi.ID'),
    );
    builder = _applyGlobalFilter(
      builder,
      entry: entry,
      item: item,
      itemName: itemName,
      extendedCost: extendedCost,
    );
    builder = builder.orderBy('nv.entry').orderBy('nv.slot').orderBy('nv.item');
    builder = builder.limit(kPageSize).offset((page - 1) * kPageSize);
    final results = await builder.get();
    return results
        .map((result) => BriefNpcVendorEntity.fromJson(result.toMap()))
        .toList();
  }

  @override
  Future<List<BriefNpcVendorEntity>> getBriefNpcVendors(
    int entry, {
    int page = 1,
  }) async {
    var builder = laconic.table('$_table as nv');
    final fields = <String>[
      'nv.entry',
      'nv.slot',
      'nv.item',
      'nv.maxcount',
      'nv.incrtime',
      'nv.ExtendedCost',
      'it.name as itemName',
      if (localeEnabled) 'itl.Name as itemLocaleName',
      'it.Quality as itemQuality',
      'didi.InventoryIcon0 as itemIcon',
    ];
    builder = builder.select(fields);
    builder = builder.leftJoin(
      'item_template as it',
      (join) => join.on('nv.item', 'it.entry'),
    );
    if (localeEnabled) {
      builder = builder.leftJoin(
        'item_template_locale as itl',
        (join) => join.on('it.entry', 'itl.ID').where('itl.locale', 'zhCN'),
      );
    }
    builder = builder.leftJoin(
      'foxy.dbc_item_display_info as didi',
      (join) => join.on('it.displayid', 'didi.ID'),
    );
    builder = builder.where('nv.entry', entry);
    builder = builder.orderBy('nv.slot').orderBy('nv.item');
    builder = builder.limit(kPageSize).offset((page - 1) * kPageSize);
    final results = await builder.get();
    return results
        .map((result) => BriefNpcVendorEntity.fromJson(result.toMap()))
        .toList();
  }

  QueryBuilder _applyGlobalFilter(
    QueryBuilder builder, {
    required String entry,
    required String item,
    required String itemName,
    required String extendedCost,
  }) {
    if (entry.isNotEmpty) {
      builder = builder.where('nv.entry', int.tryParse(entry) ?? 0);
    }
    if (item.isNotEmpty) {
      builder = builder.where('nv.item', int.tryParse(item) ?? 0);
    }
    if (extendedCost.isNotEmpty) {
      builder = builder.where(
        'nv.ExtendedCost',
        int.tryParse(extendedCost) ?? 0,
      );
    }
    if (itemName.isNotEmpty) {
      final escaped = ParseUtil.escapeLike(itemName);
      if (localeEnabled) {
        builder = builder.whereAny(
          ['it.name', 'itl.Name'],
          '%$escaped%',
          comparator: 'like',
        );
      } else {
        builder = builder.where('it.name', '%$escaped%', comparator: 'like');
      }
    }
    return builder;
  }
}
