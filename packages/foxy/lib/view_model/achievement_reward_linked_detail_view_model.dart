import 'package:foxy/entity/achievement_reward_entity.dart';
import 'package:foxy/entity/activity_log_entity.dart';
import 'package:foxy/event/entity_written_event.dart';
import 'package:foxy/event/event_bus.dart';
import 'package:foxy/infrastructure/logging/logger_util.dart';
import 'package:foxy/repository/achievement_reward_repository.dart';
import 'package:foxy/view_model/form/field_controller.dart';
import 'package:foxy_annotation/form_annotations.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'achievement_reward_linked_detail_view_model.g.dart';

@FoxyLinkedDetailViewModel()
class AchievementRewardLinkedDetailViewModel
    with FieldControllerMixin, _AchievementRewardLinkedDetailViewModelMixin {}
