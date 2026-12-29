import 'package:foxy/feature/game_data/spell/entity/talent_entity.dart';
import 'package:foxy/feature/game_data/spell/repository/talent_repository.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'talent_detail_view_model.g.dart';

@FoxyDetailViewModel(enums: {'flags'})
class TalentDetailViewModel
    with FieldControllerMixin, _TalentDetailViewModelMixin {
  /// Collects data from all controllers to build the Talent

  /// Leaves the page
}
