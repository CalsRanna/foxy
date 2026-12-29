import 'dart:math';

import 'package:foxy/feature/game_data/spell/entity/skill_race_class_info_entity.dart';
import 'package:foxy/feature/game_data/spell/repository/skill_race_class_info_repository.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'skill_race_class_info_linked_list_view_model.g.dart';

@FoxyLinkedListViewModel(flags: {'raceMask', 'classMask'})
class SkillRaceClassInfoLinkedListViewModel
    with FieldControllerMixin, _SkillRaceClassInfoLinkedListViewModelMixin {}
