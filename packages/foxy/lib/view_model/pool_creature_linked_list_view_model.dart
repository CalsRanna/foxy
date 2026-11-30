import 'dart:math';

import 'package:foxy/entity/activity_log_entity.dart';
import 'package:foxy/entity/pool_creature_entity.dart';
import 'package:foxy/event/entity_written_event.dart';
import 'package:foxy/event/event_bus.dart';
import 'package:foxy/infrastructure/logging/logger_util.dart';
import 'package:foxy/repository/pool_creature_repository.dart';
import 'package:foxy/view_model/form/field_controller.dart';
import 'package:foxy_annotation/form_annotations.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'pool_creature_linked_list_view_model.g.dart';

@FoxyLinkedListViewModel()
class PoolCreatureLinkedListViewModel
    with FieldControllerMixin, _PoolCreatureLinkedListViewModelMixin {}
