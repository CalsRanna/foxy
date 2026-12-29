import 'package:foxy/feature/game_data/loot/entity/skinning_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/repository/skinning_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/view_model/loot_activity.dart';
import 'package:foxy/feature/game_data/loot/view_model/loot_template_form.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'skinning_loot_template_detail_view_model.g.dart';

@FoxyDetailViewModel(flags: {'lootMode'})
class SkinningLootTemplateDetailViewModel
    with
        FieldControllerMixin,
        LootTemplateForm,
        _SkinningLootTemplateDetailViewModelMixin {
  SkinningLootTemplateDetailViewModel() {
    bindReference();
  }

  @override
  void _logActivity(
    ActivityActionType action,
    SkinningLootTemplateEntity skinningLootTemplate,
  ) {
    LootActivity.log(
      'skinning_loot_template',
      action,
      skinningLootTemplate.entry,
      skinningLootTemplate.item,
    );
  }
}
