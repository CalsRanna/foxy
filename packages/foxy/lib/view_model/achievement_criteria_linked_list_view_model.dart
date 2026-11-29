import 'dart:math';

import 'package:foxy/entity/achievement_criteria_entity.dart';
import 'package:foxy/entity/activity_log_entity.dart';
import 'package:foxy/event/entity_written_event.dart';
import 'package:foxy/event/event_bus.dart';
import 'package:foxy/infrastructure/logging/logger_util.dart';
import 'package:foxy/model/dbc/dbc_locale.dart';
import 'package:foxy/repository/achievement_criteria_repository.dart';
import 'package:foxy/view_model/form/field_controller.dart';
import 'package:foxy_annotation/form_annotations.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'achievement_criteria_linked_list_view_model.g.dart';

@FoxyLinkedListViewModel(flags: {'flags'})
class AchievementCriteriaLinkedListViewModel
    with FieldControllerMixin, _AchievementCriteriaLinkedListViewModelMixin {
  void applyDescriptionLocales(List<DbcLocaleFieldValue> values) {
    descriptionLangEnUSController.init(values.valueOf('enUS'));
    descriptionLangKoKRController.init(values.valueOf('koKR'));
    descriptionLangFrFRController.init(values.valueOf('frFR'));
    descriptionLangDeDEController.init(values.valueOf('deDE'));
    descriptionLangZhCNController.init(values.valueOf('zhCN'));
    descriptionLangZhTWController.init(values.valueOf('zhTW'));
    descriptionLangEsESController.init(values.valueOf('esES'));
    descriptionLangEsMXController.init(values.valueOf('esMX'));
    descriptionLangRuRUController.init(values.valueOf('ruRU'));
    descriptionLangJaJPController.init(values.valueOf('jaJP'));
    descriptionLangPtPTController.init(values.valueOf('ptPT'));
    descriptionLangPtBRController.init(values.valueOf('ptBR'));
    descriptionLangItITController.init(values.valueOf('itIT'));
    descriptionLangUnk1Controller.init(values.valueOf('unk1'));
    descriptionLangUnk2Controller.init(values.valueOf('unk2'));
    descriptionLangUnk3Controller.init(values.valueOf('unk3'));
  }
}
