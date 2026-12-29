import 'package:foxy/feature/game_data/spell/entity/spell_custom_attr_entity.dart';
import 'package:foxy/feature/game_data/spell/repository/spell_custom_attr_repository.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'spell_custom_attr_linked_detail_view_model.g.dart';

@FoxyLinkedDetailViewModel(flags: {'attributes'})
class SpellCustomAttrLinkedDetailViewModel
    with FieldControllerMixin, _SpellCustomAttrLinkedDetailViewModelMixin {}
