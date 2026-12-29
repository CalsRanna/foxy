import 'package:foxy/feature/game_data/quest/entity/quest_info_entity.dart';
import 'package:foxy/feature/game_data/quest/entity/quest_template_entity.dart';
import 'package:foxy/feature/game_data/quest/repository/quest_info_repository.dart';
import 'package:foxy/feature/game_data/quest/repository/quest_template_repository.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';

/// Entity picker delegates for the `quest` game-data domain.
class QuestEntityPickerDelegates {
  static final instance = QuestEntityPickerDelegates._();

  static FoxyEntityPickerDelegate<BriefQuestInfoEntity> get questInfo =>
      instance._questInfo;

  static FoxyEntityPickerDelegate<BriefQuestTemplateEntity> get questTemplate =>
      instance._questTemplate;

  late final _questInfo = FoxyEntityPickerDelegate<BriefQuestInfoEntity>(
    title: FoxyMsg.metadataMenuQuestInfoTitle,
    errorLabel: FoxyMsg.metadataQuestPickerCouldNotSearchQuestType,
    filters: const [
      FoxyEntityPickerFilter.integer(FoxyMsg.metadataQuestPickerTaskTypeId),
      FoxyEntityPickerFilter(FoxyMsg.metadataQuestPickerCanNotOpenMessage),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: FoxyMsg.metadataCreaturePickerId,
        width: 120,
        text: (BriefQuestInfoEntity t) => t.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMsg.metadataCreaturePickerName,
        text: (BriefQuestInfoEntity t) => t.infoNameLangZhCN,
      ),
    ],
    idOf: (BriefQuestInfoEntity t) => t.id,
    fetch: (page, v) =>
        GetIt.instance.get<QuestInfoRepository>().getBriefQuestInfos(
          filter: QuestInfoFilter(id: v.integer(0), name: v.text(1)),
          page: page,
        ),
    count: (v) => GetIt.instance.get<QuestInfoRepository>().countQuestInfos(
      filter: QuestInfoFilter(id: v.integer(0), name: v.text(1)),
    ),
  );

  late final _questTemplate =
      FoxyEntityPickerDelegate<BriefQuestTemplateEntity>(
        title: FoxyMsg.metadataCreatureQuestEnderQuest,
        errorLabel: FoxyMsg.metadataQuestPickerCouldNotSearchQuest,
        filters: const [
          FoxyEntityPickerFilter.integer(FoxyMsg.metadataCreaturePickerId),
          FoxyEntityPickerFilter(FoxyMsg.metadataCreaturePickerName),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyMsg.metadataCreaturePickerId,
            width: 120,
            text: (BriefQuestTemplateEntity t) => t.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyMsg.metadataCreaturePickerName,
            text: (BriefQuestTemplateEntity t) => t.displayTitle,
          ),
        ],
        idOf: (BriefQuestTemplateEntity t) => t.id,
        fetch: (page, v) => GetIt.instance
            .get<QuestTemplateRepository>()
            .getBriefQuestTemplates(
              filter: QuestTemplateFilter(id: v.integer(0), title: v.text(1)),
              page: page,
            ),
        count: (v) =>
            GetIt.instance.get<QuestTemplateRepository>().countQuestTemplates(
              filter: QuestTemplateFilter(id: v.integer(0), title: v.text(1)),
            ),
      );

  QuestEntityPickerDelegates._();
}
