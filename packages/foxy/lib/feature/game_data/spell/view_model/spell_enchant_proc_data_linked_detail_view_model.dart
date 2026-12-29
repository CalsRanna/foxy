import 'package:foxy/feature/game_data/spell/entity/spell_enchant_proc_data_entity.dart';
import 'package:foxy/feature/game_data/spell/repository/spell_enchant_proc_data_repository.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'spell_enchant_proc_data_linked_detail_view_model.g.dart';

@FoxyLinkedDetailViewModel(flags: {'procEx', 'attributeMask'})
class SpellEnchantProcDataLinkedDetailViewModel
    with
        FieldControllerMixin,
        _SpellEnchantProcDataLinkedDetailViewModelMixin {}
