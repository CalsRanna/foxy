import 'package:foxy/entity/activity_log_entity.dart';
import 'package:foxy/entity/dbc_faction_entity.dart';
import 'package:foxy/event/entity_written_event.dart';
import 'package:foxy/event/event_bus.dart';
import 'package:foxy/infrastructure/logging/logger_util.dart';
import 'package:foxy/model/dbc/dbc_locale.dart';
import 'package:foxy/repository/dbc_faction_repository.dart';
import 'package:foxy/view_model/form/field_controller.dart';
import 'package:foxy_annotation/form_annotations.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'dbc_faction_detail_view_model.g.dart';

@FoxyDetailViewModel(
  flags: {
    'reputationRaceMask0',
    'reputationRaceMask1',
    'reputationRaceMask2',
    'reputationRaceMask3',
    'reputationClassMask0',
    'reputationClassMask1',
    'reputationClassMask2',
    'reputationClassMask3',
    'reputationFlags0',
    'reputationFlags1',
    'reputationFlags2',
    'reputationFlags3',
  },
  exclude: {'nameLangFlags', 'descriptionLangFlags'},
)
class DbcFactionDetailViewModel
    with FieldControllerMixin, _DbcFactionDetailViewModelMixin {
  final nameLangFlags = signal<int>(0);
  final descriptionLangFlags = signal<int>(0);

  void applyDescriptionLocales(List<DbcLocaleFieldValue> values) {
    _applyLangControllers(
      values,
      enUS: descriptionLangEnUSController,
      koKR: descriptionLangKoKRController,
      frFR: descriptionLangFrFRController,
      deDE: descriptionLangDeDEController,
      zhCN: descriptionLangZhCNController,
      zhTW: descriptionLangZhTWController,
      esES: descriptionLangEsESController,
      esMX: descriptionLangEsMXController,
      ruRU: descriptionLangRuRUController,
      jaJP: descriptionLangJaJPController,
      ptPT: descriptionLangPtPTController,
      ptBR: descriptionLangPtBRController,
      itIT: descriptionLangItITController,
      unk1: descriptionLangUnk1Controller,
      unk2: descriptionLangUnk2Controller,
      unk3: descriptionLangUnk3Controller,
    );
    entity.value = _collectCandidate();
  }

  void applyNameLocales(List<DbcLocaleFieldValue> values) {
    _applyLangControllers(
      values,
      enUS: nameLangEnUSController,
      koKR: nameLangKoKRController,
      frFR: nameLangFrFRController,
      deDE: nameLangDeDEController,
      zhCN: nameLangZhCNController,
      zhTW: nameLangZhTWController,
      esES: nameLangEsESController,
      esMX: nameLangEsMXController,
      ruRU: nameLangRuRUController,
      jaJP: nameLangJaJPController,
      ptPT: nameLangPtPTController,
      ptBR: nameLangPtBRController,
      itIT: nameLangItITController,
      unk1: nameLangUnk1Controller,
      unk2: nameLangUnk2Controller,
      unk3: nameLangUnk3Controller,
    );
    entity.value = _collectCandidate();
  }

  @override
  void _afterApplyCandidate(DbcFactionEntity dbcFaction) {
    nameLangFlags.value = dbcFaction.nameLangFlags;
    descriptionLangFlags.value = dbcFaction.descriptionLangFlags;
  }

  void _applyLangControllers(
    List<DbcLocaleFieldValue> values, {
    required StringFieldController enUS,
    required StringFieldController koKR,
    required StringFieldController frFR,
    required StringFieldController deDE,
    required StringFieldController zhCN,
    required StringFieldController zhTW,
    required StringFieldController esES,
    required StringFieldController esMX,
    required StringFieldController ruRU,
    required StringFieldController jaJP,
    required StringFieldController ptPT,
    required StringFieldController ptBR,
    required StringFieldController itIT,
    required StringFieldController unk1,
    required StringFieldController unk2,
    required StringFieldController unk3,
  }) {
    enUS.init(values.valueOf('enUS'));
    koKR.init(values.valueOf('koKR'));
    frFR.init(values.valueOf('frFR'));
    deDE.init(values.valueOf('deDE'));
    zhCN.init(values.valueOf('zhCN'));
    zhTW.init(values.valueOf('zhTW'));
    esES.init(values.valueOf('esES'));
    esMX.init(values.valueOf('esMX'));
    ruRU.init(values.valueOf('ruRU'));
    jaJP.init(values.valueOf('jaJP'));
    ptPT.init(values.valueOf('ptPT'));
    ptBR.init(values.valueOf('ptBR'));
    itIT.init(values.valueOf('itIT'));
    unk1.init(values.valueOf('unk1'));
    unk2.init(values.valueOf('unk2'));
    unk3.init(values.valueOf('unk3'));
    syncCleanSnapshots([
      enUS,
      koKR,
      frFR,
      deDE,
      zhCN,
      zhTW,
      esES,
      esMX,
      ruRU,
      jaJP,
      ptPT,
      ptBR,
      itIT,
      unk1,
      unk2,
      unk3,
    ]);
  }

  @override
  DbcFactionEntity _collectCandidate() {
    return super._collectCandidate().copyWith(
      nameLangFlags: nameLangFlags.value,
      descriptionLangFlags: descriptionLangFlags.value,
    );
  }
}
