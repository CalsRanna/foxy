import 'dart:math';

import 'package:foxy/feature/game_data/world/entity/dungeon_access_requirement_entity.dart';
import 'package:foxy/feature/game_data/world/repository/dungeon_access_requirement_repository.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'dungeon_access_requirement_linked_list_view_model.g.dart';

@FoxyLinkedListViewModel(
  enums: {'leaderOnly', 'faction', 'requirementType'},
  exclude: {'priority'},
)
class DungeonAccessRequirementLinkedListViewModel
    with
        FieldControllerMixin,
        _DungeonAccessRequirementLinkedListViewModelMixin {
  late final priorityController = registerController(IntFieldController());

  @override
  void _afterApplyCandidate(
    DungeonAccessRequirementEntity dungeonAccessRequirement,
  ) {
    priorityController.controller.text =
        dungeonAccessRequirement.priority?.toString() ?? '';
  }

  @override
  DungeonAccessRequirementEntity _collectCandidate() =>
      super._collectCandidate().copyWith(
        priority: priorityController.controller.text.trim().isEmpty
            ? null
            : priorityController.collect(),
      );
}
