import 'package:foxy/feature/game_data/world/entity/game_object_entity.dart';
import 'package:foxy/feature/game_data/world/repository/game_object_repository.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'game_object_detail_view_model.g.dart';

@FoxyDetailViewModel(
  enums: {'state'},
  flags: {'spawnMask'},
  exclude: {'verifiedBuild'},
)
class GameObjectDetailViewModel
    with FieldControllerMixin, _GameObjectDetailViewModelMixin {
  @override
  GameObjectEntity _collectCandidate() => super._collectCandidate().copyWith(
    verifiedBuild: entity.value?.verifiedBuild,
  );
}
