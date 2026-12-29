import 'package:foxy/feature/game_data/world/entity/dbc_faction_template_entity.dart';
import 'package:foxy/feature/game_data/world/repository/dbc_faction_template_repository.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/form/query_version_mixin.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'dbc_faction_template_list_view_model.g.dart';

@FoxyListViewModel()
class DbcFactionTemplateListViewModel
    with
        FieldControllerMixin,
        QueryVersionMixin,
        _DbcFactionTemplateListViewModelMixin {}
