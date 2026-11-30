import 'dart:math';

import 'package:foxy/entity/activity_log_entity.dart';
import 'package:foxy/entity/game_event_seasonal_quest_relation_entity.dart';
import 'package:foxy/event/entity_written_event.dart';
import 'package:foxy/event/event_bus.dart';
import 'package:foxy/infrastructure/logging/logger_util.dart';
import 'package:foxy/repository/game_event_seasonal_quest_relation_repository.dart';
import 'package:foxy/view_model/form/field_controller.dart';
import 'package:foxy_annotation/form_annotations.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'game_event_seasonal_quest_relation_linked_list_view_model.g.dart';

@FoxyLinkedListViewModel()
class GameEventSeasonalQuestRelationLinkedListViewModel
    with
        FieldControllerMixin,
        _GameEventSeasonalQuestRelationLinkedListViewModelMixin {}
