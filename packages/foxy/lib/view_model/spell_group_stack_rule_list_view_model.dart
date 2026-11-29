import 'package:foxy/entity/activity_log_entity.dart';
import 'package:foxy/entity/spell_group_stack_rule_entity.dart';
import 'package:foxy/event/entity_written_event.dart';
import 'package:foxy/event/event_bus.dart';
import 'package:foxy/infrastructure/logging/logger_util.dart';
import 'package:foxy/repository/spell_group_stack_rule_repository.dart';
import 'package:foxy/view_model/form/field_controller.dart';
import 'package:foxy/view_model/query_version_mixin.dart';
import 'package:foxy_annotation/list_annotations.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'spell_group_stack_rule_list_view_model.g.dart';

@FoxyListViewModel()
class SpellGroupStackRuleListViewModel
    with
        FieldControllerMixin,
        QueryVersionMixin,
        _SpellGroupStackRuleListViewModelMixin {}
