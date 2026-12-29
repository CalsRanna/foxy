import 'package:foxy/feature/game_data/dialogue/entity/npc_text_entity.dart';
import 'package:foxy/feature/game_data/dialogue/repository/npc_text_repository.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'npc_text_detail_view_model.g.dart';

@FoxyDetailViewModel(
  enums: {
    'lang0',
    'lang1',
    'lang2',
    'lang3',
    'lang4',
    'lang5',
    'lang6',
    'lang7',
  },
)
class NpcTextDetailViewModel
    with FieldControllerMixin, _NpcTextDetailViewModelMixin {}
