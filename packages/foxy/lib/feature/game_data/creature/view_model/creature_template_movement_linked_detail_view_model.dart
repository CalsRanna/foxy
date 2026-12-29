import 'package:foxy/feature/game_data/creature/entity/creature_template_movement_entity.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_template_movement_repository.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'creature_template_movement_linked_detail_view_model.g.dart';

@FoxyLinkedDetailViewModel(
  enums: {'ground', 'swim', 'flight', 'rooted', 'chase', 'random'},
)
class CreatureTemplateMovementLinkedDetailViewModel
    with
        FieldControllerMixin,
        _CreatureTemplateMovementLinkedDetailViewModelMixin {}
