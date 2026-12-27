import 'package:foxy/feature/game_data/creature/repository/npc_vendor_repository.dart';
import 'package:foxy/feature/game_data/item/entity/item_template_entity.dart';
import 'package:foxy/feature/game_data/item/repository/item_template_repository.dart';
import 'package:foxy/shared/ui/picker/signed_entity_source.dart';
import 'package:get_it/get_it.dart';

/// Positive IDs sell an item. Negative IDs include a vendor list.
abstract final class NpcVendorPickerSources {
  static final item = SignedEntitySource(
    title: '物品',
    errorLabel: '搜索物品失败',
    fetch: (page, id, name) async {
      final rows = await GetIt.instance
          .get<ItemTemplateRepository>()
          .getBriefItemTemplates(
            page: page,
            filter: ItemTemplateFilter(entry: id, name: name),
          );
      return [
        for (final row in rows)
          SignedEntityBrief(id: row.entry, name: row.displayName),
      ];
    },
    count: (id, name) =>
        GetIt.instance.get<ItemTemplateRepository>().countItemTemplates(
          filter: ItemTemplateFilter(entry: id, name: name),
        ),
  );

  static final vendorList = SignedEntitySource(
    title: '商品列表',
    errorLabel: '搜索商品列表失败',
    fetch: (page, id, name) async {
      final rows = await GetIt.instance
          .get<NpcVendorRepository>()
          .getVendorLists(entry: id, name: name, page: page);
      return [
        for (final row in rows)
          SignedEntityBrief(
            id: row.entry,
            name: '商品列表 #${row.entry}（${row.rows} 条记录）',
          ),
      ];
    },
    count: (id, name) => GetIt.instance
        .get<NpcVendorRepository>()
        .countVendorLists(entry: id, name: name),
  );
}
