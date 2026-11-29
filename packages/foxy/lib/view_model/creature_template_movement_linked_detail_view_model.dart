import 'package:foxy/entity/activity_log_entity.dart';
import 'package:foxy/entity/creature_template_movement_entity.dart';
import 'package:foxy/event/entity_written_event.dart';
import 'package:foxy/event/event_bus.dart';
import 'package:foxy/infrastructure/logging/logger_util.dart';
import 'package:foxy/repository/creature_template_movement_repository.dart';
import 'package:foxy/view_model/form/field_controller.dart';
import 'package:foxy_annotation/form_annotations.dart';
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
