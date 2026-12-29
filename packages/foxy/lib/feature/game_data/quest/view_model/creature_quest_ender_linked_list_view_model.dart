import 'dart:math';

import 'package:foxy/feature/game_data/quest/entity/creature_quest_ender_entity.dart';
import 'package:foxy/feature/game_data/quest/repository/creature_quest_ender_repository.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'creature_quest_ender_linked_list_view_model.g.dart';

@FoxyLinkedListViewModel()
class CreatureQuestEnderLinkedListViewModel
    with FieldControllerMixin, _CreatureQuestEnderLinkedListViewModelMixin {}
