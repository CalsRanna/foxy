import 'package:foxy/entity/activity_log_entity.dart';
import 'package:foxy/entity/trainer_entity.dart';
import 'package:foxy/event/entity_written_event.dart';
import 'package:foxy/event/event_bus.dart';
import 'package:foxy/infrastructure/logging/logger_util.dart';
import 'package:foxy/repository/trainer_repository.dart';
import 'package:foxy/view_model/form/field_controller.dart';
import 'package:foxy_annotation/form_annotations.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'trainer_detail_view_model.g.dart';

@FoxyDetailViewModel(enums: {'type'}, groups: {'requirement'})
class TrainerDetailViewModel
    with FieldControllerMixin, _TrainerDetailViewModelMixin {}
