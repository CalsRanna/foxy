import 'package:foxy/feature/game_data/world/entity/dungeon_access_template_entity.dart';
import 'package:foxy/feature/game_data/world/repository/dungeon_access_template_repository.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'dungeon_access_template_detail_view_model.g.dart';

@FoxyDetailViewModel(
  enums: {'difficulty'},
  exclude: {'maxLevel', 'mapId', 'minLevel', 'minAvgItemLevel'},
)
class DungeonAccessTemplateDetailViewModel
    with FieldControllerMixin, _DungeonAccessTemplateDetailViewModelMixin {
  late final mapIdController = registerController(IntFieldController());
  late final minLevelController = registerController(IntFieldController());
  late final maxLevelController = registerController(IntFieldController());
  late final minAvgItemLevelController = registerController(
    IntFieldController(),
  );

  @override
  void _afterApplyCandidate(DungeonAccessTemplateEntity dungeonAccessTemplate) {
    mapIdController.controller.text =
        dungeonAccessTemplate.mapId?.toString() ?? '';
    minLevelController.controller.text =
        dungeonAccessTemplate.minLevel?.toString() ?? '';
    maxLevelController.controller.text =
        dungeonAccessTemplate.maxLevel?.toString() ?? '';
    minAvgItemLevelController.controller.text =
        dungeonAccessTemplate.minAvgItemLevel?.toString() ?? '';
  }

  @override
  DungeonAccessTemplateEntity _collectCandidate() =>
      super._collectCandidate().copyWith(
        mapId: mapIdController.controller.text.trim().isEmpty
            ? null
            : mapIdController.collect(),
        minLevel: minLevelController.controller.text.trim().isEmpty
            ? null
            : minLevelController.collect(),
        maxLevel: maxLevelController.controller.text.trim().isEmpty
            ? null
            : maxLevelController.collect(),
        minAvgItemLevel:
            minAvgItemLevelController.controller.text.trim().isEmpty
            ? null
            : minAvgItemLevelController.collect(),
      );
}
