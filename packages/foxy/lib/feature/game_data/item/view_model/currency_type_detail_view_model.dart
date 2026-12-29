import 'package:foxy/feature/game_data/item/entity/currency_type_entity.dart';
import 'package:foxy/feature/game_data/item/repository/currency_type_repository.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'currency_type_detail_view_model.g.dart';

@FoxyDetailViewModel()
class CurrencyTypeDetailViewModel
    with FieldControllerMixin, _CurrencyTypeDetailViewModelMixin {
  /// Collects data from all controllers to build the CurrencyType

  /// Leaves the page
}
