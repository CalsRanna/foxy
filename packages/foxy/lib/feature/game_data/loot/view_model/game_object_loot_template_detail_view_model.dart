import 'package:foxy/feature/game_data/loot/entity/game_object_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/repository/game_object_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/view_model/loot_activity.dart';
import 'package:foxy/feature/game_data/loot/view_model/loot_template_form.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'game_object_loot_template_detail_view_model.g.dart';

@FoxyDetailViewModel(flags: {'lootMode'})
class GameObjectLootTemplateDetailViewModel
    with
        FieldControllerMixin,
        LootTemplateForm,
        _GameObjectLootTemplateDetailViewModelMixin {
  GameObjectLootTemplateDetailViewModel() {
    bindReference();
  }

  @override
  void _logActivity(
    ActivityActionType action,
    GameObjectLootTemplateEntity gameObjectLootTemplate,
  ) {
    LootActivity.log(
      'gameobject_loot_template',
      action,
      gameObjectLootTemplate.entry,
      gameObjectLootTemplate.item,
    );
  }
}
