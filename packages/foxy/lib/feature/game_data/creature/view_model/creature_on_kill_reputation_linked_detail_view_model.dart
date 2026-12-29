import 'package:foxy/feature/game_data/creature/entity/creature_on_kill_reputation_entity.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_on_kill_reputation_repository.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'creature_on_kill_reputation_linked_detail_view_model.g.dart';

@FoxyLinkedDetailViewModel(
  enums: {'maxStanding1', 'maxStanding2', 'teamDependent'},
)
class CreatureOnKillReputationLinkedDetailViewModel
    with
        FieldControllerMixin,
        _CreatureOnKillReputationLinkedDetailViewModelMixin {}
