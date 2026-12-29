import 'package:foxy/feature/game_data/world/entity/achievement_reward_entity.dart';
import 'package:foxy/feature/game_data/world/repository/achievement_reward_repository.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'achievement_reward_linked_detail_view_model.g.dart';

@FoxyLinkedDetailViewModel()
class AchievementRewardLinkedDetailViewModel
    with FieldControllerMixin, _AchievementRewardLinkedDetailViewModelMixin {}
