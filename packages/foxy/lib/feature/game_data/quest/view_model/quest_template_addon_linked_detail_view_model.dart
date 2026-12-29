import 'package:foxy/feature/game_data/quest/entity/quest_template_addon_entity.dart';
import 'package:foxy/feature/game_data/quest/repository/quest_template_addon_repository.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'quest_template_addon_linked_detail_view_model.g.dart';

@FoxyLinkedDetailViewModel(flags: {'allowableClasses', 'specialFlags'})
class QuestTemplateAddonLinkedDetailViewModel
    with FieldControllerMixin, _QuestTemplateAddonLinkedDetailViewModelMixin {}
