import 'package:foxy/feature/game_data/quest/entity/quest_info_entity.dart';
import 'package:foxy/feature/game_data/quest/repository/quest_info_repository.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/form/query_version_mixin.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'quest_info_list_view_model.g.dart';

@FoxyListViewModel()
class QuestInfoListViewModel
    with
        FieldControllerMixin,
        QueryVersionMixin,
        _QuestInfoListViewModelMixin {}
