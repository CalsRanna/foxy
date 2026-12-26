import 'package:foxy/feature/game_data/loot/entity/skinning_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/model/loot_template_row.dart';
import 'package:foxy/feature/game_data/loot/repository/skinning_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/view_model/loot_template_global_list_view_model.dart';

class SkinningLootTemplateGlobalListViewModel
    extends
        LootTemplateGlobalListViewModel<
          SkinningLootTemplateKey,
          SkinningLootTemplateFilter,
          BriefSkinningLootTemplateEntity
        > {
  SkinningLootTemplateGlobalListViewModel(
    SkinningLootTemplateRepository repository,
  ) : super(
        module: 'skinning_loot_template',
        filter: SkinningLootTemplateFilter.new,
        count: repository.countLootTemplateRows,
        fetch: repository.getBriefLootTemplateRows,
        copy: repository.copySkinningLootTemplate,
        destroy: repository.destroySkinningLootTemplate,
        toRow: (row) => LootTemplateRow(
          key: row.key,
          entry: row.entry,
          item: row.item,
          reference: row.reference,
          chance: row.chance,
          groupId: row.groupId,
          minCount: row.minCount,
          maxCount: row.maxCount,
          displayName: row.displayName,
          itemQuality: row.itemQuality,
          itemIcon: row.itemIcon,
        ),
      );
}
