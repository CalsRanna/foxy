import 'package:foxy/entity/activity_log_entity.dart';
import 'package:foxy/entity/waypoint_data_point_entity.dart';
import 'package:foxy/event/entity_written_event.dart';
import 'package:foxy/event/event_bus.dart';
import 'package:foxy/infrastructure/logging/logger_util.dart';
import 'package:foxy/repository/waypoint_data_point_repository.dart';
import 'package:foxy/view_model/form/field_controller.dart';
import 'package:foxy_annotation/form_annotations.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'waypoint_data_point_detail_view_model.g.dart';

@FoxyDetailViewModel(enums: {'moveType', 'smoothTransition'})
class WaypointDataPointDetailViewModel
    with FieldControllerMixin, _WaypointDataPointDetailViewModelMixin {}
