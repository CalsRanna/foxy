import 'package:foxy/feature/game_data/world/entity/achievement_category_entity.dart';
import 'package:foxy/feature/game_data/world/entity/achievement_entity.dart';
import 'package:foxy/feature/game_data/world/entity/area_table_entity.dart';
import 'package:foxy/feature/game_data/world/entity/dbc_faction_entity.dart';
import 'package:foxy/feature/game_data/world/entity/dbc_faction_template_entity.dart';
import 'package:foxy/feature/game_data/world/entity/destructible_model_data_entity.dart';
import 'package:foxy/feature/game_data/world/entity/game_event_entity.dart';
import 'package:foxy/feature/game_data/world/entity/game_object_art_kit_entity.dart';
import 'package:foxy/feature/game_data/world/entity/game_object_display_info_entity.dart';
import 'package:foxy/feature/game_data/world/entity/game_object_entity.dart';
import 'package:foxy/feature/game_data/world/entity/game_object_template_entity.dart';
import 'package:foxy/feature/game_data/world/entity/holiday_entity.dart';
import 'package:foxy/feature/game_data/world/entity/instance_template_entity.dart';
import 'package:foxy/feature/game_data/world/entity/pool_template_entity.dart';
import 'package:foxy/feature/game_data/world/repository/achievement_category_repository.dart';
import 'package:foxy/feature/game_data/world/repository/achievement_repository.dart';
import 'package:foxy/feature/game_data/world/repository/area_table_repository.dart';
import 'package:foxy/feature/game_data/world/repository/dbc_faction_repository.dart';
import 'package:foxy/feature/game_data/world/repository/dbc_faction_template_repository.dart';
import 'package:foxy/feature/game_data/world/repository/destructible_model_data_repository.dart';
import 'package:foxy/feature/game_data/world/repository/game_event_repository.dart';
import 'package:foxy/feature/game_data/world/repository/game_object_art_kit_repository.dart';
import 'package:foxy/feature/game_data/world/repository/game_object_display_info_repository.dart';
import 'package:foxy/feature/game_data/world/repository/game_object_repository.dart';
import 'package:foxy/feature/game_data/world/repository/game_object_template_repository.dart';
import 'package:foxy/feature/game_data/world/repository/holiday_repository.dart';
import 'package:foxy/feature/game_data/world/repository/instance_template_repository.dart';
import 'package:foxy/feature/game_data/world/repository/pool_template_repository.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';

/// Entity picker delegates for the `world` game-data domain.
class WorldEntityPickerDelegates {
  static final instance = WorldEntityPickerDelegates._();

  static FoxyEntityPickerDelegate<BriefAchievementEntity> get achievement =>
      instance._achievement;

  static FoxyEntityPickerDelegate<BriefAchievementCategoryEntity>
  get achievementCategory => instance._achievementCategory;

  static FoxyEntityPickerDelegate<BriefAreaTableEntity> get areaTable =>
      instance._areaTable;

  static FoxyEntityPickerDelegate<BriefDbcFactionEntity> get dbcFaction =>
      instance._dbcFaction;

  static FoxyEntityPickerDelegate<BriefDbcFactionTemplateEntity>
  get dbcFactionTemplate => instance._dbcFactionTemplate;

  static FoxyEntityPickerDelegate<BriefDestructibleModelDataEntity>
  get destructibleModelData => instance._destructibleModelData;

  static FoxyEntityPickerDelegate<BriefGameEventEntity> get gameEvent =>
      instance._gameEvent;

  static FoxyEntityPickerDelegate<BriefGameObjectEntity> get gameObject =>
      instance._gameObject;

  static FoxyEntityPickerDelegate<BriefGameObjectArtKitEntity>
  get gameObjectArtKit => instance._gameObjectArtKit;

  static FoxyEntityPickerDelegate<BriefGameObjectDisplayInfoEntity>
  get gameObjectDisplayInfo => instance._gameObjectDisplayInfo;

  static FoxyEntityPickerDelegate<BriefGameObjectTemplateEntity>
  get gameObjectTemplate => instance._gameObjectTemplate;

  static FoxyEntityPickerDelegate<BriefHolidayEntity> get holiday =>
      instance._holiday;

  static FoxyEntityPickerDelegate<BriefInstanceTemplateEntity>
  get instanceTemplate => instance._instanceTemplate;

  static FoxyEntityPickerDelegate<BriefPoolTemplateEntity> get poolTemplate =>
      instance._poolTemplate;

  late final _instanceTemplate =
      FoxyEntityPickerDelegate<BriefInstanceTemplateEntity>(
        title: FoxyMetadataMenuMessages.instanceTemplateTitle,
        errorLabel:
            FoxyMetadataWorldMessages.pickerInstanceTemplatesSearchFailed,
        filters: const [
          FoxyEntityPickerFilter(
            FoxyMetadataReferenceMessages.pickerMapNameOrId,
          ),
          FoxyEntityPickerFilter(FoxyMetadataWorldMessages.pickerScript),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyMetadataWorldMessages.pickerMapNumber,
            width: 120,
            text: (BriefInstanceTemplateEntity row) => row.map.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataReferenceMessages.pickerMapName,
            text: (BriefInstanceTemplateEntity row) =>
                row.mapName.isEmpty ? '-' : row.mapName,
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataWorldMessages.pickerScript,
            text: (BriefInstanceTemplateEntity row) =>
                row.script.isEmpty ? '-' : row.script,
          ),
        ],
        idOf: (row) => row.map,
        fetch: (page, values) => GetIt.instance
            .get<InstanceTemplateRepository>()
            .getBriefInstanceTemplates(
              page: page,
              filter: InstanceTemplateFilter(
                map: values.text(0),
                script: values.text(1),
              ),
            ),
        count: (values) => GetIt.instance
            .get<InstanceTemplateRepository>()
            .countInstanceTemplates(
              filter: InstanceTemplateFilter(
                map: values.text(0),
                script: values.text(1),
              ),
            ),
      );

  late final _achievement = FoxyEntityPickerDelegate<BriefAchievementEntity>(
    title: FoxyMetadataMenuMessages.achievementTitle,
    errorLabel: FoxyMetadataWorldMessages.pickerAchievementsSearchFailed,
    filters: const [
      FoxyEntityPickerFilter.integer(
        FoxyMetadataWorldMessages.pickerAchievementsId,
      ),
      FoxyEntityPickerFilter(FoxyMetadataWorldMessages.pickerAchievementName),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: FoxyMetadataCreatureMessages.pickerId,
        width: 120,
        text: (BriefAchievementEntity value) => value.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataCreatureMessages.pickerName,
        cell: (BriefAchievementEntity value) => FoxyIconText(
          iconPath: value.textureFilename,
          name: value.titleLangZhCN,
        ),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataWorldMessages.pickerAnnotations,
        text: (BriefAchievementEntity value) => value.descriptionLangZhCN,
      ),
    ],
    idOf: (BriefAchievementEntity value) => value.id,
    fetch: (page, values) =>
        GetIt.instance.get<AchievementRepository>().getBriefAchievements(
          page: page,
          filter: AchievementFilter(
            id: values.integer(0),
            title: values.text(1),
          ),
        ),
    count: (values) =>
        GetIt.instance.get<AchievementRepository>().countAchievements(
          filter: AchievementFilter(
            id: values.integer(0),
            title: values.text(1),
          ),
        ),
  );

  late final _achievementCategory =
      FoxyEntityPickerDelegate<BriefAchievementCategoryEntity>(
        title: FoxyMetadataWorldMessages.achievementCategory,
        errorLabel:
            FoxyMetadataWorldMessages.pickerAchievementCategoriesSearchFailed,
        filters: const [
          FoxyEntityPickerFilter.integer(
            FoxyMetadataItemMessages.pickerCategoryId,
          ),
          FoxyEntityPickerFilter(FoxyMetadataItemMessages.pickerCategoryName),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyMetadataCreatureMessages.pickerId,
            width: 120,
            text: (BriefAchievementCategoryEntity value) => value.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataCreatureMessages.pickerName,
            text: (BriefAchievementCategoryEntity value) => value.nameLangZhCN,
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataWorldMessages.achievementCategoryParent,
            width: 120,
            text: (BriefAchievementCategoryEntity value) =>
                value.parent.toString(),
          ),
        ],
        idOf: (BriefAchievementCategoryEntity value) => value.id,
        fetch: (page, values) => GetIt.instance
            .get<AchievementCategoryRepository>()
            .getBriefAchievementCategories(
              page: page,
              filter: AchievementCategoryFilter(
                id: values.integer(0),
                name: values.text(1),
              ),
            ),
        count: (values) => GetIt.instance
            .get<AchievementCategoryRepository>()
            .countAchievementCategories(
              filter: AchievementCategoryFilter(
                id: values.integer(0),
                name: values.text(1),
              ),
            ),
      );

  late final _areaTable = FoxyEntityPickerDelegate<BriefAreaTableEntity>(
    title: FoxyMetadataMenuMessages.areaTableTitle,
    errorLabel: FoxyMetadataQuestMessages.signedPickerAreasSearchFailed,
    filters: const [
      FoxyEntityPickerFilter.integer(FoxyMetadataWorldMessages.pickerAreaId),
      FoxyEntityPickerFilter(FoxyMetadataWorldMessages.pickerAreaName),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: FoxyMetadataCreatureMessages.pickerId,
        width: 120,
        text: (BriefAreaTableEntity t) => t.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataCreatureMessages.pickerName,
        text: (BriefAreaTableEntity t) => t.areaNameLangZhCN,
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataWorldMessages.pickerAreaNumber,
        width: 120,
        text: (BriefAreaTableEntity t) => t.continentId.toString(),
      ),
    ],
    idOf: (BriefAreaTableEntity t) => t.id,
    fetch: (page, v) =>
        GetIt.instance.get<AreaTableRepository>().getBriefAreaTables(
          filter: AreaTableFilter(id: v.integer(0), name: v.text(1)),
          page: page,
        ),
    count: (v) => GetIt.instance.get<AreaTableRepository>().countAreaTables(
      filter: AreaTableFilter(id: v.integer(0), name: v.text(1)),
    ),
  );

  late final _dbcFaction = FoxyEntityPickerDelegate<BriefDbcFactionEntity>(
    title: FoxyMetadataMenuMessages.dbcFactionTitle,
    errorLabel: FoxyMetadataWorldMessages.pickerFactionsSearchFailed,
    filters: const [
      FoxyEntityPickerFilter.integer(FoxyMetadataWorldMessages.pickerFactionId),
      FoxyEntityPickerFilter(FoxyMetadataWorldMessages.pickerFactionName),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: FoxyMetadataCreatureMessages.pickerId,
        width: 120,
        text: (BriefDbcFactionEntity t) => t.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataCreatureMessages.pickerName,
        text: (BriefDbcFactionEntity t) => t.nameLangZhCN,
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataItemMessages.pickerDescription,
        text: (BriefDbcFactionEntity t) => t.descriptionLangZhCN,
      ),
    ],
    idOf: (BriefDbcFactionEntity t) => t.id,
    fetch: (page, v) =>
        GetIt.instance.get<DbcFactionRepository>().getBriefDbcFactions(
          filter: DbcFactionFilter(id: v.integer(0), name: v.text(1)),
          page: page,
        ),
    count: (v) => GetIt.instance.get<DbcFactionRepository>().countDbcFactions(
      filter: DbcFactionFilter(id: v.integer(0), name: v.text(1)),
    ),
  );

  late final _dbcFactionTemplate =
      FoxyEntityPickerDelegate<BriefDbcFactionTemplateEntity>(
        title: FoxyMetadataMenuMessages.dbcFactionTemplateTitle,
        errorLabel:
            FoxyMetadataWorldMessages.pickerFactionTemplatesSearchFailed,
        filters: const [
          FoxyEntityPickerFilter.integer(
            FoxyMetadataLootMessages.pickerTemplateId,
          ),
          FoxyEntityPickerFilter(FoxyMetadataWorldMessages.pickerFactionName),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyMetadataLootMessages.pickerTemplateId,
            width: 120,
            text: (BriefDbcFactionTemplateEntity t) => t.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataWorldMessages.pickerFactionName,
            text: (BriefDbcFactionTemplateEntity t) => t.displayName,
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataWorldMessages.pickerGroupFriendlyHostile,
            width: 140,
            text: (BriefDbcFactionTemplateEntity t) =>
                '${t.factionGroup} / ${t.friendGroup} / ${t.enemyGroup}',
          ),
        ],
        idOf: (BriefDbcFactionTemplateEntity t) => t.id,
        fetch: (page, v) => GetIt.instance
            .get<DbcFactionTemplateRepository>()
            .getBriefDbcFactionTemplates(
              page: page,
              filter: DbcFactionTemplateFilter(
                id: v.integer(0),
                name: v.text(1),
              ),
            ),
        count: (v) => GetIt.instance
            .get<DbcFactionTemplateRepository>()
            .countDbcFactionTemplates(
              filter: DbcFactionTemplateFilter(
                id: v.integer(0),
                name: v.text(1),
              ),
            ),
      );

  late final _destructibleModelData =
      FoxyEntityPickerDelegate<BriefDestructibleModelDataEntity>(
        title: FoxyMetadataWorldMessages.pickerDisruptableModelData,
        errorLabel:
            FoxyMetadataWorldMessages.pickerDestructibleModelsSearchFailed,
        filters: const [
          FoxyEntityPickerFilter.integer(
            FoxyMetadataWorldMessages.pickerModelDataId,
          ),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyMessage.literal('ID'),
            width: 120,
            text: (BriefDestructibleModelDataEntity row) => row.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataWorldMessages.pickerFirstWmoState,
            text: (BriefDestructibleModelDataEntity row) =>
                row.state1Wmo.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataWorldMessages.pickerSecondWmoState,
            text: (BriefDestructibleModelDataEntity row) =>
                row.state2Wmo.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataWorldMessages.pickerThirdWmoState,
            text: (BriefDestructibleModelDataEntity row) =>
                row.state3Wmo.toString(),
          ),
        ],
        idOf: (BriefDestructibleModelDataEntity row) => row.id,
        fetch: (page, values) => GetIt.instance
            .get<DestructibleModelDataRepository>()
            .getBriefDestructibleModelDatas(
              page: page,
              filter: DestructibleModelDataFilter(id: values.integer(0)),
            ),
        count: (values) => GetIt.instance
            .get<DestructibleModelDataRepository>()
            .countDestructibleModelDatas(
              filter: DestructibleModelDataFilter(id: values.integer(0)),
            ),
      );

  late final _gameEvent = FoxyEntityPickerDelegate<BriefGameEventEntity>(
    title: FoxyMetadataMenuMessages.gameEventTitle,
    errorLabel: FoxyMetadataWorldMessages.pickerGameEventsSearchFailed,
    filters: const [
      FoxyEntityPickerFilter.integer(FoxyMetadataWorldMessages.pickerEventId),
      FoxyEntityPickerFilter(FoxyMetadataWorldMessages.pickerEventDescription),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: FoxyMetadataCreatureMessages.pickerId,
        width: 120,
        text: (BriefGameEventEntity t) => t.eventEntry.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataWorldMessages.pickerHolidayId,
        width: 120,
        text: (BriefGameEventEntity t) =>
            t.holiday == 0 ? '-' : t.holiday.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataItemMessages.pickerDescription,
        text: (BriefGameEventEntity t) => t.description,
      ),
    ],
    idOf: (BriefGameEventEntity t) => t.eventEntry,
    fetch: (page, v) =>
        GetIt.instance.get<GameEventRepository>().getBriefGameEvents(
          filter: GameEventFilter(
            eventEntry: v.integer(0),
            description: v.text(1),
          ),
          page: page,
        ),
    count: (v) => GetIt.instance.get<GameEventRepository>().countGameEvents(
      filter: GameEventFilter(eventEntry: v.integer(0), description: v.text(1)),
    ),
  );

  late final _gameObject = FoxyEntityPickerDelegate<BriefGameObjectEntity>(
    title: FoxyMetadataMenuMessages.gameObjectTitle,
    errorLabel: FoxyMetadataWorldMessages.pickerGameObjectSpawnsSearchFailed,
    filters: const [
      FoxyEntityPickerFilter.integer(FoxyMessage.literal('GUID')),
      FoxyEntityPickerFilter(FoxyMetadataCreatureMessages.pickerTemplateName),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: FoxyMessage.literal('GUID'),
        width: 120,
        text: (spawn) => spawn.guid.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataCreatureMessages.pickerTemplateName,
        text: (spawn) => spawn.templateName.isEmpty ? '-' : spawn.templateName,
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataCreatureMessages.creatureMapId,
        width: 120,
        text: (spawn) => spawn.mapId.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataCreatureMessages.pickerCoordinatesXYZ,
        text: (spawn) =>
            '${spawn.positionX.toStringAsFixed(2)}, '
            '${spawn.positionY.toStringAsFixed(2)}, '
            '${spawn.positionZ.toStringAsFixed(2)}',
      ),
    ],
    idOf: (spawn) => spawn.guid,
    fetch: (page, v) =>
        GetIt.instance.get<GameObjectRepository>().getBriefGameObjects(
          page: page,
          filter: GameObjectFilter(guid: v.integer(0), templateName: v.text(1)),
        ),
    count: (v) => GetIt.instance.get<GameObjectRepository>().countGameObjects(
      filter: GameObjectFilter(guid: v.integer(0), templateName: v.text(1)),
    ),
  );

  late final _gameObjectArtKit =
      FoxyEntityPickerDelegate<BriefGameObjectArtKitEntity>(
        title: FoxyMetadataWorldMessages.pickerGameObjectArtKit,
        errorLabel:
            FoxyMetadataWorldMessages.pickerGameObjectArtKitSearchFailed,
        filters: const [
          FoxyEntityPickerFilter.integer(
            FoxyMetadataWorldMessages.pickerArtKitId,
          ),
          FoxyEntityPickerFilter(FoxyMetadataWorldMessages.pickerResourcePath),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyMessage.literal('ID'),
            width: 120,
            text: (BriefGameObjectArtKitEntity row) => row.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataWorldMessages.pickerTexture,
            text: (BriefGameObjectArtKitEntity row) => row.textureVariation0,
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataWorldMessages.pickerAttachModel,
            text: (BriefGameObjectArtKitEntity row) => row.attachModel0,
          ),
        ],
        idOf: (BriefGameObjectArtKitEntity row) => row.id,
        fetch: (page, values) => GetIt.instance
            .get<GameObjectArtKitRepository>()
            .getBriefGameObjectArtKits(
              page: page,
              filter: GameObjectArtKitFilter(
                id: values.integer(0),
                path: values.text(1),
              ),
            ),
        count: (values) => GetIt.instance
            .get<GameObjectArtKitRepository>()
            .countGameObjectArtKits(
              filter: GameObjectArtKitFilter(
                id: values.integer(0),
                path: values.text(1),
              ),
            ),
      );

  late final _gameObjectDisplayInfo =
      FoxyEntityPickerDelegate<BriefGameObjectDisplayInfoEntity>(
        title: FoxyMetadataWorldMessages.pickerGameObjectDisplayInfo,
        errorLabel:
            FoxyMetadataWorldMessages.pickerGameObjectDisplaysSearchFailed,
        filters: const [
          FoxyEntityPickerFilter.integer(FoxyMetadataItemMessages.pickerShowId),
          FoxyEntityPickerFilter(FoxyMetadataCreatureMessages.pickerModelName),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyMessage.literal('ID'),
            width: 120,
            text: (BriefGameObjectDisplayInfoEntity row) => row.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataCreatureMessages.pickerModelName,
            text: (BriefGameObjectDisplayInfoEntity row) => row.modelName,
          ),
        ],
        idOf: (BriefGameObjectDisplayInfoEntity row) => row.id,
        fetch: (page, values) => GetIt.instance
            .get<GameObjectDisplayInfoRepository>()
            .getBriefGameObjectDisplayInfos(
              page: page,
              filter: GameObjectDisplayInfoFilter(
                id: values.integer(0),
                modelName: values.text(1),
              ),
            ),
        count: (values) => GetIt.instance
            .get<GameObjectDisplayInfoRepository>()
            .countGameObjectDisplayInfos(
              filter: GameObjectDisplayInfoFilter(
                id: values.integer(0),
                modelName: values.text(1),
              ),
            ),
      );

  late final _gameObjectTemplate =
      FoxyEntityPickerDelegate<BriefGameObjectTemplateEntity>(
        title: FoxyMetadataMenuMessages.gameObjectTemplateTitle,
        errorLabel: FoxyMetadataQuestMessages
            .signedPickerGameObjectTemplatesSearchFailed,
        filters: const [
          FoxyEntityPickerFilter.integer(
            FoxyMetadataWorldMessages.pickerGameObjectTemplateId,
          ),
          FoxyEntityPickerFilter(FoxyMetadataCreatureMessages.pickerName),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyMetadataCreatureMessages.pickerId,
            width: 120,
            text: (BriefGameObjectTemplateEntity t) => t.entry.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataCreatureMessages.pickerName,
            text: (BriefGameObjectTemplateEntity t) => t.displayName,
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataCreatureMessages.pickerType,
            width: 120,
            text: (BriefGameObjectTemplateEntity t) => t.type.toString(),
          ),
        ],
        idOf: (BriefGameObjectTemplateEntity t) => t.entry,
        fetch: (page, v) => GetIt.instance
            .get<GameObjectTemplateRepository>()
            .getBriefGameObjectTemplates(
              filter: GameObjectTemplateFilter(
                entry: v.integer(0),
                name: v.text(1),
              ),
              page: page,
            ),
        count: (v) => GetIt.instance
            .get<GameObjectTemplateRepository>()
            .countGameObjectTemplates(
              filter: GameObjectTemplateFilter(
                entry: v.integer(0),
                name: v.text(1),
              ),
            ),
      );

  late final _holiday = FoxyEntityPickerDelegate<BriefHolidayEntity>(
    title: FoxyMetadataMenuMessages.holidayTitle,
    errorLabel: FoxyMetadataWorldMessages.pickerHolidaysSearchFailed,
    filters: const [FoxyEntityPickerFilter.integer(FoxyMessage.literal('ID'))],
    columns: [
      FoxyEntityPickerColumn(
        header: FoxyMessage.literal('ID'),
        width: 120,
        text: (BriefHolidayEntity row) => row.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataWorldMessages.pickerNameId,
        width: 120,
        text: (BriefHolidayEntity row) => row.holidayNameId.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataWorldMessages.pickerTexture,
        text: (BriefHolidayEntity row) => row.textureFileName,
      ),
    ],
    idOf: (BriefHolidayEntity row) => row.id,
    fetch: (page, values) =>
        GetIt.instance.get<HolidayRepository>().getBriefHolidays(
          page: page,
          filter: HolidayFilter(id: values.integer(0)),
        ),
    count: (values) => GetIt.instance.get<HolidayRepository>().countHolidays(
      filter: HolidayFilter(id: values.integer(0)),
    ),
  );

  late final _poolTemplate = FoxyEntityPickerDelegate<BriefPoolTemplateEntity>(
    title: FoxyMetadataMenuMessages.poolTemplateTitle,
    errorLabel: FoxyMetadataWorldMessages.pickerSpawnPoolsSearchFailed,
    filters: const [
      FoxyEntityPickerFilter.integer(
        FoxyMetadataWorldMessages.pickerRefreshPoolId,
      ),
      FoxyEntityPickerFilter(FoxyMetadataItemMessages.pickerDescription),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: FoxyMetadataCreatureMessages.pickerId,
        width: 120,
        text: (BriefPoolTemplateEntity t) => t.entry.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataWorldMessages.pickerUpperLimit,
        width: 120,
        text: (BriefPoolTemplateEntity t) => t.maxLimit.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataItemMessages.pickerDescription,
        text: (BriefPoolTemplateEntity t) => t.description,
      ),
    ],
    idOf: (BriefPoolTemplateEntity t) => t.entry,
    fetch: (page, v) =>
        GetIt.instance.get<PoolTemplateRepository>().getBriefPoolTemplates(
          filter: PoolTemplateFilter(
            entry: v.integer(0),
            description: v.text(1),
          ),
          page: page,
        ),
    count: (v) =>
        GetIt.instance.get<PoolTemplateRepository>().countPoolTemplates(
          filter: PoolTemplateFilter(
            entry: v.integer(0),
            description: v.text(1),
          ),
        ),
  );

  WorldEntityPickerDelegates._();
}
