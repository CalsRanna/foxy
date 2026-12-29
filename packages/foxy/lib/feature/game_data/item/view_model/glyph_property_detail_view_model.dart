import 'package:foxy/feature/game_data/item/entity/glyph_property_entity.dart';
import 'package:foxy/feature/game_data/item/repository/glyph_property_repository.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'glyph_property_detail_view_model.g.dart';

@FoxyDetailViewModel(enums: {'glyphSlotFlags'})
class GlyphPropertyDetailViewModel
    with FieldControllerMixin, _GlyphPropertyDetailViewModelMixin {
  /// Collects data from all controllers to build the GlyphProperty

  /// Leaves the page
}
