import 'package:foxy/feature/game_data/creature/entity/creature_template_entity.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_template_repository.dart';
import 'package:foxy/feature/game_data/quest/repository/quest_sort_repository.dart';
import 'package:foxy/feature/game_data/world/entity/game_object_template_entity.dart';
import 'package:foxy/feature/game_data/world/repository/area_table_repository.dart';
import 'package:foxy/feature/game_data/world/repository/game_object_template_repository.dart';
import 'package:foxy/shared/ui/picker/signed_entity_source.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';

/// Built-in data sources: creatures / game objects / quest sorts / quest
/// areas.
class SignedEntitySources {
  static final instance = SignedEntitySources._();

  static SignedEntitySource get areaTable => instance._areaTable;

  static SignedEntitySource get creature => instance._creature;

  static SignedEntitySource get gameObject => instance._gameObject;

  static SignedEntitySource get questSort => instance._questSort;

  late final _creature = SignedEntitySource(
    title: FoxyConstMessages.metadataMenuCreatureTemplateTitle,
    errorLabel:
        FoxyConstMessages.metadataCreaturePickerCreatureTemplatesSearchFailed,
    fetch: (page, id, name) async {
      final repo = GetIt.instance.get<CreatureTemplateRepository>();
      final items = await repo.getBriefCreatureTemplates(
        page: page,
        filter: CreatureTemplateFilter(entry: id, name: name),
      );
      return items
          .map((e) => SignedEntityBrief(id: e.entry, name: e.displayName))
          .toList();
    },
    count: (id, name) =>
        GetIt.instance.get<CreatureTemplateRepository>().countCreatureTemplates(
          filter: CreatureTemplateFilter(entry: id, name: name),
        ),
  );

  late final _gameObject = SignedEntitySource(
    title: FoxyConstMessages.metadataMenuGameObjectTemplateTitle,
    errorLabel:
        FoxyConstMessages.metadataSignedPickerGameObjectTemplatesSearchFailed,
    fetch: (page, id, name) async {
      final repo = GetIt.instance.get<GameObjectTemplateRepository>();
      final items = await repo.getBriefGameObjectTemplates(
        page: page,
        filter: GameObjectTemplateFilter(entry: id, name: name),
      );
      return items
          .map((e) => SignedEntityBrief(id: e.entry, name: e.displayName))
          .toList();
    },
    count: (id, name) => GetIt.instance
        .get<GameObjectTemplateRepository>()
        .countGameObjectTemplates(
          filter: GameObjectTemplateFilter(entry: id, name: name),
        ),
  );

  late final _questSort = SignedEntitySource(
    title: FoxyConstMessages.metadataMenuQuestSortTitle,
    errorLabel:
        FoxyConstMessages.metadataSignedPickerQuestCategoriesSearchFailed,
    fetch: (page, id, name) async {
      final repo = GetIt.instance.get<QuestSortRepository>();
      final items = await repo.getBriefQuestSorts(
        filter: QuestSortFilter(id: id, name: name),
        page: page,
      );
      return items
          .map((e) => SignedEntityBrief(id: e.id, name: e.sortNameLangZhCN))
          .toList();
    },
    count: (id, name) =>
        GetIt.instance.get<QuestSortRepository>().countQuestSorts(
          filter: QuestSortFilter(id: id, name: name),
        ),
  );

  late final _areaTable = SignedEntitySource(
    title: FoxyConstMessages.metadataMenuAreaTableTitle,
    errorLabel: FoxyConstMessages.metadataSignedPickerAreasSearchFailed,
    fetch: (page, id, name) async {
      final repo = GetIt.instance.get<AreaTableRepository>();
      final items = await repo.getBriefAreaTables(
        filter: AreaTableFilter(id: id, name: name),
        page: page,
      );
      return items
          .map((e) => SignedEntityBrief(id: e.id, name: e.areaNameLangZhCN))
          .toList();
    },
    count: (id, name) =>
        GetIt.instance.get<AreaTableRepository>().countAreaTables(
          filter: AreaTableFilter(id: id, name: name),
        ),
  );

  SignedEntitySources._();
}
