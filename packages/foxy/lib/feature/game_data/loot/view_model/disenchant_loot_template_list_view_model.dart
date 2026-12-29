import 'package:foxy/feature/game_data/loot/entity/disenchant_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/repository/disenchant_loot_template_repository.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/form/query_version_mixin.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'disenchant_loot_template_list_view_model.g.dart';

@FoxyListViewModel()
class DisenchantLootTemplateListViewModel
    with
        FieldControllerMixin,
        QueryVersionMixin,
        _DisenchantLootTemplateListViewModelMixin {}
