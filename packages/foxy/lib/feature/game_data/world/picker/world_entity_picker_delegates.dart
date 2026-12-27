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
        title: '副本模板',
        errorLabel: '搜索副本模板失败',
        filters: const [
          FoxyEntityPickerFilter('地图名称或编号'),
          FoxyEntityPickerFilter('脚本'),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: '地图编号',
            width: 120,
            text: (BriefInstanceTemplateEntity row) => row.map.toString(),
          ),
          FoxyEntityPickerColumn(
            header: '地图名称',
            text: (BriefInstanceTemplateEntity row) =>
                row.mapName.isEmpty ? '-' : row.mapName,
          ),
          FoxyEntityPickerColumn(
            header: '脚本',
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
    title: '成就',
    errorLabel: '搜索成就失败',
    filters: const [
      FoxyEntityPickerFilter.integer('成就 ID'),
      FoxyEntityPickerFilter('成就名称'),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: '编号',
        width: 120,
        text: (BriefAchievementEntity value) => value.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '名称',
        cell: (BriefAchievementEntity value) => FoxyIconText(
          iconPath: value.textureFilename,
          name: value.titleLangZhCN,
        ),
      ),
      FoxyEntityPickerColumn(
        header: '说明',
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
        title: '成就分类',
        errorLabel: '搜索成就分类失败',
        filters: const [
          FoxyEntityPickerFilter.integer('分类 ID'),
          FoxyEntityPickerFilter('分类名称'),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: '编号',
            width: 120,
            text: (BriefAchievementCategoryEntity value) => value.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: '名称',
            text: (BriefAchievementCategoryEntity value) => value.nameLangZhCN,
          ),
          FoxyEntityPickerColumn(
            header: '父分类',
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
    title: '区域',
    errorLabel: '搜索区域失败',
    filters: const [
      FoxyEntityPickerFilter.integer('区域ID'),
      FoxyEntityPickerFilter('区域名称'),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: '编号',
        width: 120,
        text: (BriefAreaTableEntity t) => t.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '名称',
        text: (BriefAreaTableEntity t) => t.areaNameLangZhCN,
      ),
      FoxyEntityPickerColumn(
        header: '地区编号',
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
    title: '阵营',
    errorLabel: '搜索阵营失败',
    filters: const [
      FoxyEntityPickerFilter.integer('阵营ID'),
      FoxyEntityPickerFilter('阵营名称'),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: '编号',
        width: 120,
        text: (BriefDbcFactionEntity t) => t.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '名称',
        text: (BriefDbcFactionEntity t) => t.nameLangZhCN,
      ),
      FoxyEntityPickerColumn(
        header: '描述',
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
        title: '阵营模板',
        errorLabel: '搜索阵营模板失败',
        filters: const [
          FoxyEntityPickerFilter.integer('模板 ID'),
          FoxyEntityPickerFilter('阵营名称'),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: '模板 ID',
            width: 120,
            text: (BriefDbcFactionTemplateEntity t) => t.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: '阵营名称',
            text: (BriefDbcFactionTemplateEntity t) => t.displayName,
          ),
          FoxyEntityPickerColumn(
            header: '组 / 友好 / 敌对',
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
        title: '可破坏模型数据',
        errorLabel: '搜索可破坏模型数据失败',
        filters: const [FoxyEntityPickerFilter.integer('模型数据 ID')],
        columns: [
          FoxyEntityPickerColumn(
            header: 'ID',
            width: 120,
            text: (BriefDestructibleModelDataEntity row) => row.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: '状态 1 WMO',
            text: (BriefDestructibleModelDataEntity row) =>
                row.state1Wmo.toString(),
          ),
          FoxyEntityPickerColumn(
            header: '状态 2 WMO',
            text: (BriefDestructibleModelDataEntity row) =>
                row.state2Wmo.toString(),
          ),
          FoxyEntityPickerColumn(
            header: '状态 3 WMO',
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
    title: '世界事件',
    errorLabel: '搜索世界事件失败',
    filters: const [
      FoxyEntityPickerFilter.integer('事件编号'),
      FoxyEntityPickerFilter('事件描述'),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: '编号',
        width: 120,
        text: (BriefGameEventEntity t) => t.eventEntry.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '节日 ID',
        width: 120,
        text: (BriefGameEventEntity t) =>
            t.holiday == 0 ? '-' : t.holiday.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '描述',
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
    title: '游戏对象实例',
    errorLabel: '搜索游戏对象实例失败',
    filters: const [
      FoxyEntityPickerFilter.integer('GUID'),
      FoxyEntityPickerFilter('模板名称'),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: 'GUID',
        width: 120,
        text: (spawn) => spawn.guid.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '模板名称',
        text: (spawn) => spawn.templateName.isEmpty ? '-' : spawn.templateName,
      ),
      FoxyEntityPickerColumn(
        header: '地图',
        width: 120,
        text: (spawn) => spawn.mapId.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '坐标（X, Y, Z）',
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
        title: '游戏对象外观套件',
        errorLabel: '搜索游戏对象外观套件失败',
        filters: const [
          FoxyEntityPickerFilter.integer('外观套件 ID'),
          FoxyEntityPickerFilter('资源路径'),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: 'ID',
            width: 120,
            text: (BriefGameObjectArtKitEntity row) => row.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: '纹理',
            text: (BriefGameObjectArtKitEntity row) => row.textureVariation0,
          ),
          FoxyEntityPickerColumn(
            header: '附加模型',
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
        title: '游戏对象显示信息',
        errorLabel: '搜索游戏对象显示信息失败',
        filters: const [
          FoxyEntityPickerFilter.integer('显示 ID'),
          FoxyEntityPickerFilter('模型名称'),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: 'ID',
            width: 120,
            text: (BriefGameObjectDisplayInfoEntity row) => row.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: '模型名称',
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
        title: '游戏对象模板',
        errorLabel: '搜索游戏对象模板失败',
        filters: const [
          FoxyEntityPickerFilter.integer('游戏对象模板 ID'),
          FoxyEntityPickerFilter('名称'),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: '编号',
            width: 120,
            text: (BriefGameObjectTemplateEntity t) => t.entry.toString(),
          ),
          FoxyEntityPickerColumn(
            header: '名称',
            text: (BriefGameObjectTemplateEntity t) => t.displayName,
          ),
          FoxyEntityPickerColumn(
            header: '类型',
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
    title: '节日',
    errorLabel: '搜索节日失败',
    filters: const [FoxyEntityPickerFilter.integer('ID')],
    columns: [
      FoxyEntityPickerColumn(
        header: 'ID',
        width: 120,
        text: (BriefHolidayEntity row) => row.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '名称 ID',
        width: 120,
        text: (BriefHolidayEntity row) => row.holidayNameId.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '纹理',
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
    title: '刷新池',
    errorLabel: '搜索刷新池失败',
    filters: const [
      FoxyEntityPickerFilter.integer('刷新池 ID'),
      FoxyEntityPickerFilter('描述'),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: '编号',
        width: 120,
        text: (BriefPoolTemplateEntity t) => t.entry.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '上限',
        width: 120,
        text: (BriefPoolTemplateEntity t) => t.maxLimit.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '描述',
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
