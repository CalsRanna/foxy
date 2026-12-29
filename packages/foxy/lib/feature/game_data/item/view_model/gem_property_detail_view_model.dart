import 'package:foxy/feature/game_data/item/entity/gem_property_entity.dart';
import 'package:foxy/feature/game_data/item/repository/gem_property_repository.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'gem_property_detail_view_model.g.dart';

@FoxyDetailViewModel(enums: {'type'})
class GemPropertyDetailViewModel
    with FieldControllerMixin, _GemPropertyDetailViewModelMixin {
  /// Collects data from all controllers to build the GemProperty

  /// Leaves the page
}
