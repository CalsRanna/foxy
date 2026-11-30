import 'package:foxy/entity/activity_log_entity.dart';
import 'package:foxy/entity/creature_text_entity.dart';
import 'package:foxy/event/entity_written_event.dart';
import 'package:foxy/event/event_bus.dart';
import 'package:foxy/infrastructure/logging/logger_util.dart';
import 'package:foxy/repository/creature_text_repository.dart';
import 'package:foxy/view_model/form/field_controller.dart';
import 'package:foxy_annotation/form_annotations.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'creature_text_detail_view_model.g.dart';

@FoxyDetailViewModel(enums: {'type', 'language', 'textRange'})
class CreatureTextDetailViewModel
    with FieldControllerMixin, _CreatureTextDetailViewModelMixin {}
