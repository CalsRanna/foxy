import 'package:foxy/feature/game_data/quest/entity/quest_template_entity.dart';
import 'package:foxy/feature/game_data/quest/repository/quest_template_repository.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'quest_template_detail_view_model.g.dart';

@FoxyDetailViewModel(
  flags: {'allowableRaces', 'flags'},
  enums: {'questType', 'rewardMoneyDifficulty', 'rewardXpDifficulty'},
)
class QuestTemplateDetailViewModel
    with FieldControllerMixin, _QuestTemplateDetailViewModelMixin {}
