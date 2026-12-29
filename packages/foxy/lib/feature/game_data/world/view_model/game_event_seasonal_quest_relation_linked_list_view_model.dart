import 'dart:math';

import 'package:foxy/feature/game_data/world/entity/game_event_seasonal_quest_relation_entity.dart';
import 'package:foxy/feature/game_data/world/repository/game_event_seasonal_quest_relation_repository.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'game_event_seasonal_quest_relation_linked_list_view_model.g.dart';

@FoxyLinkedListViewModel()
class GameEventSeasonalQuestRelationLinkedListViewModel
    with
        FieldControllerMixin,
        _GameEventSeasonalQuestRelationLinkedListViewModelMixin {}
