import 'package:foxy/feature/game_data/dialogue/entity/emote_text_entity.dart';
import 'package:foxy/feature/game_data/dialogue/repository/emote_text_repository.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/form/query_version_mixin.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'emote_text_list_view_model.g.dart';

@FoxyListViewModel()
class EmoteTextListViewModel
    with
        FieldControllerMixin,
        QueryVersionMixin,
        _EmoteTextListViewModelMixin {}
