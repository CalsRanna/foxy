import 'package:foxy/feature/game_data/creature/entity/creature_entity.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_repository.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'creature_detail_view_model.g.dart';

@FoxyDetailViewModel(
  enums: {'movementType', 'createObject'},
  flags: {'spawnMask', 'npcFlag', 'unitFlags', 'dynamicFlags'},
  exclude: {'verifiedBuild'},
)
class CreatureDetailViewModel
    with FieldControllerMixin, _CreatureDetailViewModelMixin {
  @override
  CreatureEntity _collectCandidate() => super._collectCandidate().copyWith(
    verifiedBuild: entity.value?.verifiedBuild,
  );
}
