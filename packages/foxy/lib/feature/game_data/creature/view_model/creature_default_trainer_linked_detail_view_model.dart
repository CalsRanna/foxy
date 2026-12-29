import 'package:foxy/feature/game_data/creature/entity/creature_default_trainer_entity.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_default_trainer_repository.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'creature_default_trainer_linked_detail_view_model.g.dart';

@FoxyLinkedDetailViewModel()
class CreatureDefaultTrainerLinkedDetailViewModel
    with
        FieldControllerMixin,
        _CreatureDefaultTrainerLinkedDetailViewModelMixin {}
