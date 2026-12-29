import 'package:foxy/feature/game_data/creature/entity/creature_movement_override_entity.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_movement_override_repository.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'creature_movement_override_linked_detail_view_model.g.dart';

@FoxyLinkedDetailViewModel(
  exclude: {
    'ground',
    'swim',
    'flight',
    'rooted',
    'chase',
    'random',
    'interactionPauseTimer',
  },
)
class CreatureMovementOverrideLinkedDetailViewModel
    with
        FieldControllerMixin,
        _CreatureMovementOverrideLinkedDetailViewModelMixin {
  late final groundController = _option();
  late final swimController = _option();
  late final flightController = _option();
  late final rootedController = _option();
  late final chaseController = _option();
  late final randomController = _option();
  late final interactionPauseTimerController = registerController(
    IntFieldController(),
  );

  // Override columns are nullable. Bypass the form's normal zero defaults.
  @override
  void _afterApplyCandidate(
    CreatureMovementOverrideEntity creatureMovementOverride,
  ) {
    groundController.controller.value = creatureMovementOverride.ground;
    swimController.controller.value = creatureMovementOverride.swim;
    flightController.controller.value = creatureMovementOverride.flight;
    rootedController.controller.value = creatureMovementOverride.rooted;
    chaseController.controller.value = creatureMovementOverride.chase;
    randomController.controller.value = creatureMovementOverride.random;
    interactionPauseTimerController.controller.text =
        creatureMovementOverride.interactionPauseTimer?.toString() ?? '';
  }

  @override
  CreatureMovementOverrideEntity _collectCandidate() {
    final timer = interactionPauseTimerController;
    return CreatureMovementOverrideEntity(
      spawnId: spawnIdController.collect(),
      ground: groundController.controller.value,
      swim: swimController.controller.value,
      flight: flightController.controller.value,
      rooted: rootedController.controller.value,
      chase: chaseController.controller.value,
      random: randomController.controller.value,
      interactionPauseTimer: timer.controller.text.trim().isEmpty
          ? null
          : timer.collect(),
    );
  }

  EnumFieldController<int> _option() =>
      registerController(EnumFieldController<int>(fallback: 0));
}
