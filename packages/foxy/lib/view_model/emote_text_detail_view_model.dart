import 'package:foxy/entity/activity_log_entity.dart';
import 'package:foxy/entity/emote_text_data_entity.dart';
import 'package:foxy/entity/emote_text_entity.dart';
import 'package:foxy/event/entity_written_event.dart';
import 'package:foxy/event/event_bus.dart';
import 'package:foxy/infrastructure/logging/logger_util.dart';
import 'package:foxy/repository/emote_text_data_repository.dart';
import 'package:foxy/repository/emote_text_repository.dart';
import 'package:foxy/view_model/form/field_controller.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'emote_text_detail_view_model.g.dart';

@FoxyDetailViewModel()
class EmoteTextDetailViewModel
    with FieldControllerMixin, _EmoteTextDetailViewModelMixin {
  List<IntFieldController> get slotControllers => [
    emoteText0Controller,
    emoteText1Controller,
    emoteText2Controller,
    emoteText3Controller,
    emoteText4Controller,
    emoteText5Controller,
    emoteText6Controller,
    emoteText7Controller,
    emoteText8Controller,
    emoteText9Controller,
    emoteText10Controller,
    emoteText11Controller,
    emoteText12Controller,
    emoteText13Controller,
    emoteText14Controller,
    emoteText15Controller,
  ];

  List<int> get slotIds => [
    for (final controller in slotControllers) controller.collect(),
  ];

  EmoteTextDataRepository get _dataRepository =>
      GetIt.instance.get<EmoteTextDataRepository>();

  Future<void> destroySlotData(int dataId) => EntityWrittenEvent.capture(() {
    return _dataRepository.destroyEmoteTextData(dataId);
  });

  Future<Map<int, EmoteTextDataEntity>> loadSlotDatas() {
    return _dataRepository.getEmoteTextDatasByIds(slotIds);
  }

  void setSlotId(int slotIndex, int dataId) {
    slotControllers[slotIndex].init(dataId);
  }
}
