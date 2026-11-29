import 'package:foxy/entity/activity_log_entity.dart';
import 'package:foxy/entity/spell_enchant_proc_data_entity.dart';
import 'package:foxy/event/entity_written_event.dart';
import 'package:foxy/event/event_bus.dart';
import 'package:foxy/infrastructure/logging/logger_util.dart';
import 'package:foxy/repository/spell_enchant_proc_data_repository.dart';
import 'package:foxy/view_model/form/field_controller.dart';
import 'package:foxy_annotation/form_annotations.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'spell_enchant_proc_data_linked_detail_view_model.g.dart';

@FoxyLinkedDetailViewModel(flags: {'procEx', 'attributeMask'})
class SpellEnchantProcDataLinkedDetailViewModel
    with
        FieldControllerMixin,
        _SpellEnchantProcDataLinkedDetailViewModelMixin {}
