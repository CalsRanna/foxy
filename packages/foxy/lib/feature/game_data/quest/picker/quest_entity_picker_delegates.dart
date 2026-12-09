import 'package:foxy/feature/game_data/quest/entity/quest_info_entity.dart';
import 'package:foxy/feature/game_data/quest/entity/quest_template_entity.dart';
import 'package:foxy/feature/game_data/quest/repository/quest_info_repository.dart';
import 'package:foxy/feature/game_data/quest/repository/quest_template_repository.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:get_it/get_it.dart';

/// Entity picker delegates for the `quest` game-data domain.
class QuestEntityPickerDelegates {
  static final instance = QuestEntityPickerDelegates._();

  static FoxyEntityPickerDelegate<BriefQuestInfoEntity> get questInfo =>
      instance._questInfo;

  static FoxyEntityPickerDelegate<BriefQuestTemplateEntity> get questTemplate =>
      instance._questTemplate;

  late final _questInfo = FoxyEntityPickerDelegate<BriefQuestInfoEntity>(
    title: '任务信息',
    errorLabel: '搜索任务信息失败',
    filters: const [
      FoxyEntityPickerFilter('任务信息ID'),
      FoxyEntityPickerFilter('信息名称'),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: '编号',
        width: 120,
        text: (BriefQuestInfoEntity t) => t.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '名称',
        text: (BriefQuestInfoEntity t) => t.infoNameLangZhCN,
      ),
    ],
    idOf: (BriefQuestInfoEntity t) => t.id,
    fetch: (page, v) =>
        GetIt.instance.get<QuestInfoRepository>().getBriefQuestInfos(
          filter: QuestInfoFilter(id: int.tryParse(v[0]) ?? 0, name: v[1]),
          page: page,
        ),
    count: (v) => GetIt.instance.get<QuestInfoRepository>().countQuestInfos(
      filter: QuestInfoFilter(id: int.tryParse(v[0]) ?? 0, name: v[1]),
    ),
  );

  late final _questTemplate =
      FoxyEntityPickerDelegate<BriefQuestTemplateEntity>(
        title: '任务',
        errorLabel: '搜索任务失败',
        filters: const [
          FoxyEntityPickerFilter('编号'),
          FoxyEntityPickerFilter('名称'),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: '编号',
            width: 120,
            text: (BriefQuestTemplateEntity t) => t.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: '名称',
            text: (BriefQuestTemplateEntity t) => t.displayTitle,
          ),
        ],
        idOf: (BriefQuestTemplateEntity t) => t.id,
        fetch: (page, v) => GetIt.instance
            .get<QuestTemplateRepository>()
            .getBriefQuestTemplates(
              filter: QuestTemplateFilter(
                id: int.tryParse(v[0]) ?? 0,
                title: v[1],
              ),
              page: page,
            ),
        count: (v) =>
            GetIt.instance.get<QuestTemplateRepository>().countQuestTemplates(
              filter: QuestTemplateFilter(
                id: int.tryParse(v[0]) ?? 0,
                title: v[1],
              ),
            ),
      );

  QuestEntityPickerDelegates._();
}
