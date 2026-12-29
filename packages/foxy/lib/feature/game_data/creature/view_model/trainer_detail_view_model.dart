import 'package:foxy/feature/game_data/creature/entity/trainer_entity.dart';
import 'package:foxy/feature/game_data/creature/repository/trainer_repository.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'trainer_detail_view_model.g.dart';

@FoxyDetailViewModel(enums: {'type'}, groups: {'requirement'})
class TrainerDetailViewModel
    with FieldControllerMixin, _TrainerDetailViewModelMixin {}
