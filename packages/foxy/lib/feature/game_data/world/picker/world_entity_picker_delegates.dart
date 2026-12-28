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
import 'package:foxy_core/foxy_core.dart';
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
        title: FoxyDefaults.metadataMenuInstanceTemplateTitle,
        errorLabel:
            FoxyDefaults.metadataWorldPickerCouldNotSearchInstanceTemplate,
        filters: const [
          FoxyEntityPickerFilter(
            FoxyDefaults.metadataReferencePickerMapNameOrNumber,
          ),
          FoxyEntityPickerFilter(FoxyDefaults.metadataWorldPickerScript),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyDefaults.metadataWorldPickerMapNumber,
            width: 120,
            text: (BriefInstanceTemplateEntity row) => row.map.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyDefaults.metadataReferencePickerMapName,
            text: (BriefInstanceTemplateEntity row) =>
                row.mapName.isEmpty ? '-' : row.mapName,
          ),
          FoxyEntityPickerColumn(
            header: FoxyDefaults.metadataWorldPickerScript,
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
    title: FoxyDefaults.metadataMenuAchievementTitle,
    errorLabel: FoxyDefaults.metadataWorldPickerCouldNotSearchAchievements,
    filters: const [
      FoxyEntityPickerFilter.integer(
        FoxyDefaults.metadataWorldPickerAchievementsId,
      ),
      FoxyEntityPickerFilter(
        FoxyDefaults.metadataWorldPickerTitleOfAccomplishment,
      ),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: FoxyDefaults.metadataCreaturePickerId,
        width: 120,
        text: (BriefAchievementEntity value) => value.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyDefaults.metadataCreaturePickerName,
        cell: (BriefAchievementEntity value) => FoxyIconText(
          iconPath: value.textureFilename,
          name: value.titleLangZhCN,
        ),
      ),
      FoxyEntityPickerColumn(
        header: FoxyDefaults.metadataWorldPickerAnnotations,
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
        title: FoxyDefaults.metadataAchievementCategory,
        errorLabel: FoxyDefaults
            .metadataWorldPickerCouldNotSearchClassificationOfAccomplishmen,
        filters: const [
          FoxyEntityPickerFilter.integer(
            FoxyDefaults.metadataItemPickerCategoryId,
          ),
          FoxyEntityPickerFilter(FoxyDefaults.metadataItemPickerCategoryName),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyDefaults.metadataCreaturePickerId,
            width: 120,
            text: (BriefAchievementCategoryEntity value) => value.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyDefaults.metadataCreaturePickerName,
            text: (BriefAchievementCategoryEntity value) => value.nameLangZhCN,
          ),
          FoxyEntityPickerColumn(
            header: FoxyDefaults.metadataAchievementCategoryParent,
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
    title: FoxyDefaults.metadataMenuAreaTableTitle,
    errorLabel: FoxyDefaults.metadataSignedPickerCouldNotSearchArea,
    filters: const [
      FoxyEntityPickerFilter.integer(FoxyDefaults.metadataWorldPickerAreaId),
      FoxyEntityPickerFilter(FoxyDefaults.metadataWorldPickerAreaName),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: FoxyDefaults.metadataCreaturePickerId,
        width: 120,
        text: (BriefAreaTableEntity t) => t.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyDefaults.metadataCreaturePickerName,
        text: (BriefAreaTableEntity t) => t.areaNameLangZhCN,
      ),
      FoxyEntityPickerColumn(
        header: FoxyDefaults.metadataWorldPickerAreaNumber,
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
    title: FoxyDefaults.metadataMenuDbcFactionTitle,
    errorLabel: FoxyDefaults.metadataWorldPickerCouldNotSearchFaction,
    filters: const [
      FoxyEntityPickerFilter.integer(FoxyDefaults.metadataWorldPickerCampId),
      FoxyEntityPickerFilter(FoxyDefaults.metadataWorldPickerGroupName),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: FoxyDefaults.metadataCreaturePickerId,
        width: 120,
        text: (BriefDbcFactionEntity t) => t.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyDefaults.metadataCreaturePickerName,
        text: (BriefDbcFactionEntity t) => t.nameLangZhCN,
      ),
      FoxyEntityPickerColumn(
        header: FoxyDefaults.metadataItemPickerDescription,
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
        title: FoxyDefaults.metadataMenuDbcFactionTemplateTitle,
        errorLabel:
            FoxyDefaults.metadataWorldPickerCouldNotSearchFactionTemplate,
        filters: const [
          FoxyEntityPickerFilter.integer(
            FoxyDefaults.metadataLootPickerTemplateId,
          ),
          FoxyEntityPickerFilter(FoxyDefaults.metadataWorldPickerGroupName),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyDefaults.metadataLootPickerTemplateId,
            width: 120,
            text: (BriefDbcFactionTemplateEntity t) => t.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyDefaults.metadataWorldPickerGroupName,
            text: (BriefDbcFactionTemplateEntity t) => t.displayName,
          ),
          FoxyEntityPickerColumn(
            header: FoxyDefaults.metadataWorldPickerGroupFriendlyHostile,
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
        title: FoxyDefaults.metadataWorldPickerDisruptableModelData,
        errorLabel:
            FoxyDefaults.metadataWorldPickerCouldNotSearchDisruptableModelData,
        filters: const [
          FoxyEntityPickerFilter.integer(
            FoxyDefaults.metadataWorldPickerModelDataId,
          ),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: 'ID',
            width: 120,
            text: (BriefDestructibleModelDataEntity row) => row.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyDefaults.metadataWorldPickerStatus1Wmo,
            text: (BriefDestructibleModelDataEntity row) =>
                row.state1Wmo.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyDefaults.metadataWorldPickerStatus2Wmo,
            text: (BriefDestructibleModelDataEntity row) =>
                row.state2Wmo.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyDefaults.metadataWorldPickerStatus3Wmo,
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
    title: FoxyDefaults.metadataMenuGameEventTitle,
    errorLabel: FoxyDefaults.metadataWorldPickerCouldNotSearchGameEvents,
    filters: const [
      FoxyEntityPickerFilter.integer(FoxyDefaults.metadataWorldPickerEventId),
      FoxyEntityPickerFilter(
        FoxyDefaults.metadataWorldPickerSynchronisingFolder,
      ),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: FoxyDefaults.metadataCreaturePickerId,
        width: 120,
        text: (BriefGameEventEntity t) => t.eventEntry.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyDefaults.metadataWorldPickerHolidayId,
        width: 120,
        text: (BriefGameEventEntity t) =>
            t.holiday == 0 ? '-' : t.holiday.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyDefaults.metadataItemPickerDescription,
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
    title: FoxyDefaults.metadataMenuGameObjectTitle,
    errorLabel: FoxyDefaults.metadataWorldPickerCouldNotSearchGameObjectSpawn,
    filters: const [
      FoxyEntityPickerFilter.integer('GUID'),
      FoxyEntityPickerFilter(FoxyDefaults.metadataCreaturePickerTemplateName),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: 'GUID',
        width: 120,
        text: (spawn) => spawn.guid.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyDefaults.metadataCreaturePickerTemplateName,
        text: (spawn) => spawn.templateName.isEmpty ? '-' : spawn.templateName,
      ),
      FoxyEntityPickerColumn(
        header: FoxyDefaults.metadataCreatureMapId,
        width: 120,
        text: (spawn) => spawn.mapId.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyDefaults.metadataCreaturePickerCoordinatesXYZ,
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
        title: FoxyDefaults.metadataWorldPickerAppearancePackageForGameObjects,
        errorLabel:
            FoxyDefaults.metadataWorldPickerCouldNotSearchAppearancePackageFor,
        filters: const [
          FoxyEntityPickerFilter.integer(
            FoxyDefaults.metadataWorldPickerAppearancePackageId,
          ),
          FoxyEntityPickerFilter(FoxyDefaults.metadataWorldPickerResourcePath),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: 'ID',
            width: 120,
            text: (BriefGameObjectArtKitEntity row) => row.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyDefaults.metadataWorldPickerTexture,
            text: (BriefGameObjectArtKitEntity row) => row.textureVariation0,
          ),
          FoxyEntityPickerColumn(
            header: FoxyDefaults.metadataWorldPickerAttachModel,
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
        title: FoxyDefaults.metadataWorldPickerShowInformationForGameObjects,
        errorLabel:
            FoxyDefaults.metadataWorldPickerCouldNotSearchShowInformationFor,
        filters: const [
          FoxyEntityPickerFilter.integer(FoxyDefaults.metadataItemPickerShowId),
          FoxyEntityPickerFilter(FoxyDefaults.metadataCreaturePickerModelName),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: 'ID',
            width: 120,
            text: (BriefGameObjectDisplayInfoEntity row) => row.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyDefaults.metadataCreaturePickerModelName,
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
        title: FoxyDefaults.metadataMenuGameObjectTemplateTitle,
        errorLabel:
            FoxyDefaults.metadataSignedPickerCouldNotSearchGameObjectTemplate,
        filters: const [
          FoxyEntityPickerFilter.integer(
            FoxyDefaults.metadataWorldPickerGameObjectTemplateId,
          ),
          FoxyEntityPickerFilter(FoxyDefaults.metadataCreaturePickerName),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyDefaults.metadataCreaturePickerId,
            width: 120,
            text: (BriefGameObjectTemplateEntity t) => t.entry.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyDefaults.metadataCreaturePickerName,
            text: (BriefGameObjectTemplateEntity t) => t.displayName,
          ),
          FoxyEntityPickerColumn(
            header: FoxyDefaults.metadataCreaturePickerType,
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
    title: FoxyDefaults.metadataMenuHolidayTitle,
    errorLabel: FoxyDefaults.metadataWorldPickerCouldNotSearchHolidays,
    filters: const [FoxyEntityPickerFilter.integer('ID')],
    columns: [
      FoxyEntityPickerColumn(
        header: 'ID',
        width: 120,
        text: (BriefHolidayEntity row) => row.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyDefaults.metadataWorldPickerNameId,
        width: 120,
        text: (BriefHolidayEntity row) => row.holidayNameId.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyDefaults.metadataWorldPickerTexture,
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
    title: FoxyDefaults.metadataMenuPoolTemplateTitle,
    errorLabel: FoxyDefaults.metadataWorldPickerCouldNotSearchSpawnPool,
    filters: const [
      FoxyEntityPickerFilter.integer(
        FoxyDefaults.metadataWorldPickerRefreshPoolId,
      ),
      FoxyEntityPickerFilter(FoxyDefaults.metadataItemPickerDescription),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: FoxyDefaults.metadataCreaturePickerId,
        width: 120,
        text: (BriefPoolTemplateEntity t) => t.entry.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyDefaults.metadataWorldPickerUpperLimit,
        width: 120,
        text: (BriefPoolTemplateEntity t) => t.maxLimit.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyDefaults.metadataItemPickerDescription,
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
