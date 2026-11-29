import 'package:foxy/entity/activity_log_entity.dart';
import 'package:foxy/entity/emote_text_data_entity.dart';
import 'package:foxy/event/entity_written_event.dart';
import 'package:foxy/event/event_bus.dart';
import 'package:foxy/infrastructure/logging/logger_util.dart';
import 'package:foxy/model/dbc/dbc_locale.dart';
import 'package:foxy/repository/emote_text_data_repository.dart';
import 'package:foxy/view_model/form/field_controller.dart';
import 'package:foxy_annotation/form_annotations.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'emote_text_data_detail_view_model.g.dart';

@FoxyDetailViewModel()
class EmoteTextDataDetailViewModel
    with FieldControllerMixin, _EmoteTextDataDetailViewModelMixin {
  void applyTextLocales(List<DbcLocaleFieldValue> values) {
    textLangEnUSController.init(values.valueOf('enUS'));
    textLangKoKRController.init(values.valueOf('koKR'));
    textLangFrFRController.init(values.valueOf('frFR'));
    textLangDeDEController.init(values.valueOf('deDE'));
    textLangZhCNController.init(values.valueOf('zhCN'));
    textLangZhTWController.init(values.valueOf('zhTW'));
    textLangEsESController.init(values.valueOf('esES'));
    textLangEsMXController.init(values.valueOf('esMX'));
    textLangRuRUController.init(values.valueOf('ruRU'));
    textLangJaJPController.init(values.valueOf('jaJP'));
    textLangPtPTController.init(values.valueOf('ptPT'));
    textLangPtBRController.init(values.valueOf('ptBR'));
    textLangItITController.init(values.valueOf('itIT'));
    textLangUnk1Controller.init(values.valueOf('unk1'));
    textLangUnk2Controller.init(values.valueOf('unk2'));
    textLangUnk3Controller.init(values.valueOf('unk3'));
    syncCleanSnapshots([
      textLangEnUSController,
      textLangKoKRController,
      textLangFrFRController,
      textLangDeDEController,
      textLangZhCNController,
      textLangZhTWController,
      textLangEsESController,
      textLangEsMXController,
      textLangRuRUController,
      textLangJaJPController,
      textLangPtPTController,
      textLangPtBRController,
      textLangItITController,
      textLangUnk1Controller,
      textLangUnk2Controller,
      textLangUnk3Controller,
    ]);
    entity.value = _collectCandidate();
  }
}
