import 'package:foxy/feature/game_data/creature/repository/npc_vendor_repository.dart';
import 'package:foxy/feature/game_data/item/entity/item_template_entity.dart';
import 'package:foxy/feature/game_data/item/repository/item_template_repository.dart';
import 'package:foxy/shared/ui/picker/signed_entity_source.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';

/// Positive IDs sell an item. Negative IDs include a vendor list.
abstract final class NpcVendorPickerSources {
  static final item = SignedEntitySource(
    title: FoxyDefaults.metadataCreatureQuestItemItemId,
    errorLabel: FoxyDefaults.metadataNpcPickerCouldNotSearchItem,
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
    title: FoxyDefaults.metadataCreaturePickerListOfCommodities,
    errorLabel:
        FoxyDefaults.metadataCreaturePickerCouldNotSearchListOfCommodities,
    fetch: (page, id, name) async {
      final rows = await GetIt.instance
          .get<NpcVendorRepository>()
          .getVendorLists(entry: id, name: name, page: page);
      return [
        for (final row in rows)
          SignedEntityBrief.message(
            id: row.entry,
            message: FoxyTexts.msg.shared.npcVendorPickerSources
                .commodityListRecord(
                  entry: '${row.entry}',
                  rows: '${row.rows}',
                ),
          ),
      ];
    },
    count: (id, name) => GetIt.instance
        .get<NpcVendorRepository>()
        .countVendorLists(entry: id, name: name),
  );
}
