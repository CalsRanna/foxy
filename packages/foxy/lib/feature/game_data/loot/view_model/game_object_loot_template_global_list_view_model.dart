import 'package:foxy/feature/game_data/loot/entity/game_object_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/model/loot_template_row.dart';
import 'package:foxy/feature/game_data/loot/repository/game_object_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/view_model/loot_template_global_list_view_model.dart';

class GameObjectLootTemplateGlobalListViewModel
    extends
        LootTemplateGlobalListViewModel<
          GameObjectLootTemplateKey,
          GameObjectLootTemplateFilter,
          BriefGameObjectLootTemplateEntity
        > {
  GameObjectLootTemplateGlobalListViewModel(
    GameObjectLootTemplateRepository repository,
  ) : super(
        module: 'gameobject_loot_template',
        filter: GameObjectLootTemplateFilter.new,
        count: repository.countLootTemplateRows,
        fetch: repository.getBriefLootTemplateRows,
        copy: repository.copyGameObjectLootTemplate,
        destroy: repository.destroyGameObjectLootTemplate,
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
