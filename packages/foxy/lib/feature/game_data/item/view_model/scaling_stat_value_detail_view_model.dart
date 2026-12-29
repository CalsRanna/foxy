import 'package:foxy/feature/game_data/item/entity/scaling_stat_value_entity.dart';
import 'package:foxy/feature/game_data/item/repository/scaling_stat_value_repository.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'scaling_stat_value_detail_view_model.g.dart';

@FoxyDetailViewModel()
class ScalingStatValueDetailViewModel
    with FieldControllerMixin, _ScalingStatValueDetailViewModelMixin {
  /// Collects data from all controllers to build the ScalingStatValue

  /// Leaves the page
}
