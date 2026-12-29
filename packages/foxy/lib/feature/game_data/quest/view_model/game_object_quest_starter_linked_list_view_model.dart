import 'dart:math';

import 'package:foxy/feature/game_data/quest/entity/game_object_quest_starter_entity.dart';
import 'package:foxy/feature/game_data/quest/repository/game_object_quest_starter_repository.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'game_object_quest_starter_linked_list_view_model.g.dart';

@FoxyLinkedListViewModel()
class GameObjectQuestStarterLinkedListViewModel
    with
        FieldControllerMixin,
        _GameObjectQuestStarterLinkedListViewModelMixin {}
