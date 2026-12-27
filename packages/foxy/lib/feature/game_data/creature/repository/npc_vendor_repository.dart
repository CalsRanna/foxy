import 'package:foxy/feature/game_data/creature/entity/npc_vendor_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'npc_vendor_repository.g.dart';

typedef VendorListSummary = ({int entry, int rows});

@FoxyRepository(linkKey: ['entry'])
class NpcVendorRepository with RepositoryMixin, _NpcVendorRepositoryMixin {
  Future<int> countAllNpcVendors({
    String entry = '',
    String item = '',
    int extendedCost = 0,
  }) {
    return _globalQuery(
      entry: entry,
      item: item,
      extendedCost: extendedCost,
      includeNames: false,
    ).count();
  }

  Future<int> countVendorLists({int entry = 0, String name = ''}) =>
      _vendorLists(entry, name).count();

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
    int extendedCost = 0,
    int page = 1,
  }) async {
    var builder = _globalQuery(
      entry: entry,
      item: item,
      extendedCost: extendedCost,
      includeNames: true,
    );
    final fields = <String>[
      'nv.entry',
      'nv.slot',
      'nv.item',
      'nv.maxcount',
      'nv.incrtime',
      'nv.ExtendedCost',
      'c.name as creatureName',
      if (localeEnabled) 'cl.Name as creatureLocaleName',
      'it.name as itemName',
      if (localeEnabled) 'itl.Name as itemLocaleName',
      'it.Quality as itemQuality',
      'didi.InventoryIcon0 as itemIcon',
    ];
    builder = builder.select(fields);
    builder = builder.leftJoin(
      'foxy.dbc_item_display_info as didi',
      (join) => join.on('it.displayid', 'didi.ID'),
    );
    builder = builder
        .orderBy('nv.entry')
        .orderBy('nv.slot')
        .orderBy('nv.item')
        .orderBy('nv.ExtendedCost');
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

  Future<List<VendorListSummary>> getVendorLists({
    int entry = 0,
    String name = '',
    int page = 1,
  }) async {
    final rows = await _vendorLists(
      entry,
      name,
    ).orderBy('nv.entry').limit(kPageSize).offset((page - 1) * kPageSize).get();
    return [
      for (final row in rows)
        (entry: row['entry'] as int, rows: row['rowCount'] as int),
    ];
  }

  QueryBuilder _globalQuery({
    required String entry,
    required String item,
    required int extendedCost,
    required bool includeNames,
  }) {
    final entryId = int.tryParse(entry);
    final itemId = int.tryParse(item);
    final byCreatureName = entry.isNotEmpty && entryId == null;
    final byItemName = item.isNotEmpty && itemId == null;
    var builder = laconic.table('$_table as nv');
    if (includeNames || byCreatureName) {
      builder = builder.leftJoin(
        'creature_template as c',
        (join) => join.on('nv.entry', 'c.entry'),
      );
      if (localeEnabled) {
        builder = builder.leftJoin(
          'creature_template_locale as cl',
          (join) => join.on('c.entry', 'cl.entry').where('cl.locale', 'zhCN'),
        );
      }
    }
    if (includeNames || byItemName) {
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
    if (entryId != null) {
      builder = builder.where('nv.entry', entryId);
    } else if (byCreatureName) {
      builder = builder.whereAny(
        ['c.name', if (localeEnabled) 'cl.Name'],
        '%${ParseUtil.escapeLike(entry)}%',
        comparator: 'like',
      );
    }
    if (extendedCost != 0) {
      builder = builder.where('nv.ExtendedCost', extendedCost);
    }
    if (itemId != null) {
      builder = builder.where('nv.item', itemId);
    } else if (byItemName) {
      builder = builder.whereAny(
        ['it.name', if (localeEnabled) 'itl.Name'],
        '%${ParseUtil.escapeLike(item)}%',
        comparator: 'like',
      );
    }
    return builder;
  }

  // Standalone vendor lists need not have a matching creature template.
  QueryBuilder _vendorLists(int entry, String name) {
    var builder = _globalQuery(
      entry: name,
      item: '',
      extendedCost: 0,
      includeNames: false,
    ).where('nv.entry', 0, comparator: '>');
    if (entry != 0) builder = builder.where('nv.entry', entry);
    return builder
        .select(['nv.entry', 'count(*) as rowCount'])
        .groupBy('nv.entry');
  }
}
