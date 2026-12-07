import 'package:foxy/feature/game_data/quest/entity/quest_faction_reward_entity.dart';
import 'package:foxy/feature/game_data/quest/repository/quest_faction_reward_repository.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/form/query_version_mixin.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'quest_faction_reward_list_view_model.g.dart';

@FoxyListViewModel()
class QuestFactionRewardListViewModel
    with
        FieldControllerMixin,
        QueryVersionMixin,
        _QuestFactionRewardListViewModelMixin {}
