import 'package:foxy/feature/game_data/reference/entity/char_title_entity.dart';
import 'package:foxy/feature/game_data/reference/entity/cinematic_sequence_entity.dart';
import 'package:foxy/feature/game_data/reference/entity/light_entity.dart';
import 'package:foxy/feature/game_data/reference/entity/liquid_type_entity.dart';
import 'package:foxy/feature/game_data/reference/entity/lock_entity.dart';
import 'package:foxy/feature/game_data/reference/entity/mail_template_entity.dart';
import 'package:foxy/feature/game_data/reference/entity/map_info_entity.dart';
import 'package:foxy/feature/game_data/reference/entity/point_of_interest_entity.dart';
import 'package:foxy/feature/game_data/reference/entity/sound_ambience_entity.dart';
import 'package:foxy/feature/game_data/reference/entity/sound_provider_preferences_entity.dart';
import 'package:foxy/feature/game_data/reference/entity/taxi_path_entity.dart';
import 'package:foxy/feature/game_data/reference/entity/vehicle_entity.dart';
import 'package:foxy/feature/game_data/reference/entity/zone_intro_music_entity.dart';
import 'package:foxy/feature/game_data/reference/entity/zone_music_entity.dart';
import 'package:foxy/feature/game_data/reference/repository/char_title_repository.dart';
import 'package:foxy/feature/game_data/reference/repository/cinematic_sequence_repository.dart';
import 'package:foxy/feature/game_data/reference/repository/light_repository.dart';
import 'package:foxy/feature/game_data/reference/repository/liquid_type_repository.dart';
import 'package:foxy/feature/game_data/reference/repository/lock_repository.dart';
import 'package:foxy/feature/game_data/reference/repository/mail_template_repository.dart';
import 'package:foxy/feature/game_data/reference/repository/map_info_repository.dart';
import 'package:foxy/feature/game_data/reference/repository/point_of_interest_repository.dart';
import 'package:foxy/feature/game_data/reference/repository/sound_ambience_repository.dart';
import 'package:foxy/feature/game_data/reference/repository/sound_provider_preferences_repository.dart';
import 'package:foxy/feature/game_data/reference/repository/taxi_path_repository.dart';
import 'package:foxy/feature/game_data/reference/repository/vehicle_repository.dart';
import 'package:foxy/feature/game_data/reference/repository/zone_intro_music_repository.dart';
import 'package:foxy/feature/game_data/reference/repository/zone_music_repository.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:get_it/get_it.dart';

/// Entity picker delegates for the `reference` game-data domain.
class ReferenceEntityPickerDelegates {
  static final instance = ReferenceEntityPickerDelegates._();

  static FoxyEntityPickerDelegate<BriefCharTitleEntity> get charTitle =>
      instance._charTitle;

  static FoxyEntityPickerDelegate<BriefCinematicSequenceEntity>
  get cinematicSequence => instance._cinematicSequence;

  static FoxyEntityPickerDelegate<BriefLightEntity> get light =>
      instance._light;

  static FoxyEntityPickerDelegate<BriefLiquidTypeEntity> get liquidType =>
      instance._liquidType;

  static FoxyEntityPickerDelegate<BriefLockEntity> get lock => instance._lock;

  static FoxyEntityPickerDelegate<BriefMailTemplateEntity> get mailTemplate =>
      instance._mailTemplate;

  static FoxyEntityPickerDelegate<BriefMapInfoEntity> get map => instance._map;

  static FoxyEntityPickerDelegate<BriefMapInfoEntity> get playerCreateMap =>
      instance._playerCreateMap;

  static FoxyEntityPickerDelegate<BriefPointOfInterestEntity>
  get pointOfInterest => instance._pointOfInterest;

  static FoxyEntityPickerDelegate<BriefSoundAmbienceEntity> get soundAmbience =>
      instance._soundAmbience;

  static FoxyEntityPickerDelegate<BriefSoundProviderPreferencesEntity>
  get soundProviderPreferences => instance._soundProviderPreferences;

  static FoxyEntityPickerDelegate<BriefTaxiPathEntity> get taxiPath =>
      instance._taxiPath;

  static FoxyEntityPickerDelegate<BriefVehicleEntity> get vehicle =>
      instance._vehicle;

  static FoxyEntityPickerDelegate<BriefZoneIntroMusicEntity>
  get zoneIntroMusic => instance._zoneIntroMusic;

  static FoxyEntityPickerDelegate<BriefZoneMusicEntity> get zoneMusic =>
      instance._zoneMusic;

  late final _charTitle = FoxyEntityPickerDelegate<BriefCharTitleEntity>(
    title: '称号',
    errorLabel: '搜索称号失败',
    filters: const [
      FoxyEntityPickerFilter('称号ID'),
      FoxyEntityPickerFilter('称号名称'),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: '编号',
        width: 120,
        text: (BriefCharTitleEntity t) => t.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '名称',
        text: (BriefCharTitleEntity t) => t.nameLangZhCN,
      ),
    ],
    idOf: (BriefCharTitleEntity t) => t.id,
    fetch: (page, v) =>
        GetIt.instance.get<CharTitleRepository>().getBriefCharTitles(
          filter: CharTitleFilter(id: int.tryParse(v[0]) ?? 0, name: v[1]),
          page: page,
        ),
    count: (v) => GetIt.instance.get<CharTitleRepository>().countCharTitles(
      filter: CharTitleFilter(id: int.tryParse(v[0]) ?? 0, name: v[1]),
    ),
  );

  late final _cinematicSequence =
      FoxyEntityPickerDelegate<BriefCinematicSequenceEntity>(
        title: '过场动画序列',
        errorLabel: '搜索 CinematicSequences.dbc 失败',
        filters: const [FoxyEntityPickerFilter('序列 ID')],
        columns: [
          FoxyEntityPickerColumn(
            header: 'ID',
            width: 120,
            text: (BriefCinematicSequenceEntity row) => row.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: '声音 ID',
            width: 160,
            text: (BriefCinematicSequenceEntity row) => row.soundId.toString(),
          ),
          FoxyEntityPickerColumn(
            header: '首个镜头 ID',
            text: (BriefCinematicSequenceEntity row) => row.camera0.toString(),
          ),
        ],
        idOf: (BriefCinematicSequenceEntity row) => row.id,
        fetch: (page, values) => GetIt.instance
            .get<CinematicSequenceRepository>()
            .getBriefCinematicSequences(
              page: page,
              filter: CinematicSequenceFilter(id: int.tryParse(values[0]) ?? 0),
            ),
        count: (values) => GetIt.instance
            .get<CinematicSequenceRepository>()
            .countCinematicSequences(
              filter: CinematicSequenceFilter(id: int.tryParse(values[0]) ?? 0),
            ),
      );

  late final _light = FoxyEntityPickerDelegate<BriefLightEntity>(
    title: '光照',
    errorLabel: '搜索 Light.dbc 失败',
    filters: const [
      FoxyEntityPickerFilter('光照 ID'),
      FoxyEntityPickerFilter('地图 ID'),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: '编号',
        width: 120,
        text: (BriefLightEntity value) => value.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '地图 ID',
        width: 120,
        text: (BriefLightEntity value) => value.continentId.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '坐标 X',
        text: (BriefLightEntity value) => value.gameCoords0.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '坐标 Y',
        text: (BriefLightEntity value) => value.gameCoords1.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '坐标 Z',
        text: (BriefLightEntity value) => value.gameCoords2.toString(),
      ),
    ],
    idOf: (BriefLightEntity value) => value.id,
    fetch: (page, values) =>
        GetIt.instance.get<LightRepository>().getBriefLights(
          page: page,
          filter: LightFilter(
            id: int.tryParse(values[0]) ?? 0,
            continentId: int.tryParse(values[1]) ?? -1,
          ),
        ),
    count: (values) => GetIt.instance.get<LightRepository>().countLights(
      filter: LightFilter(
        id: int.tryParse(values[0]) ?? 0,
        continentId: int.tryParse(values[1]) ?? -1,
      ),
    ),
  );

  late final _liquidType = FoxyEntityPickerDelegate<BriefLiquidTypeEntity>(
    title: '液体类型',
    errorLabel: '搜索 LiquidType.dbc 失败',
    filters: const [
      FoxyEntityPickerFilter('液体类型 ID'),
      FoxyEntityPickerFilter('名称'),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: '编号',
        width: 120,
        text: (BriefLiquidTypeEntity value) => value.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '名称',
        text: (BriefLiquidTypeEntity value) => value.name,
      ),
      FoxyEntityPickerColumn(
        header: '类别',
        width: 120,
        text: (BriefLiquidTypeEntity value) => value.soundBank.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '法术 ID',
        width: 120,
        text: (BriefLiquidTypeEntity value) => value.spellId.toString(),
      ),
    ],
    idOf: (BriefLiquidTypeEntity value) => value.id,
    fetch: (page, values) =>
        GetIt.instance.get<LiquidTypeRepository>().getBriefLiquidTypes(
          page: page,
          filter: LiquidTypeFilter(
            id: int.tryParse(values[0]) ?? 0,
            name: values[1],
          ),
        ),
    count: (values) =>
        GetIt.instance.get<LiquidTypeRepository>().countLiquidTypes(
          filter: LiquidTypeFilter(
            id: int.tryParse(values[0]) ?? 0,
            name: values[1],
          ),
        ),
  );

  late final _lock = FoxyEntityPickerDelegate<BriefLockEntity>(
    title: '锁',
    errorLabel: '搜索锁失败',
    filters: const [FoxyEntityPickerFilter('锁ID')],
    columns: [
      FoxyEntityPickerColumn(
        header: '编号',
        width: 120,
        text: (BriefLockEntity t) => t.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '类型',
        width: 120,
        text: (BriefLockEntity t) => t.type0.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '索引',
        width: 120,
        text: (BriefLockEntity t) => t.index0.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '技能',
        text: (BriefLockEntity t) => t.skill0.toString(),
      ),
    ],
    idOf: (BriefLockEntity t) => t.id,
    fetch: (page, v) => GetIt.instance.get<LockRepository>().getBriefLocks(
      filter: LockFilter(id: int.tryParse(v[0]) ?? 0),
      page: page,
    ),
    count: (v) => GetIt.instance.get<LockRepository>().countLocks(
      filter: LockFilter(id: int.tryParse(v[0]) ?? 0),
    ),
  );

  late final _mailTemplate = FoxyEntityPickerDelegate<BriefMailTemplateEntity>(
    title: '邮件模板',
    errorLabel: '搜索邮件模板失败',
    filters: const [
      FoxyEntityPickerFilter('邮件模板 ID'),
      FoxyEntityPickerFilter('邮件主题'),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: '编号',
        width: 120,
        text: (BriefMailTemplateEntity t) => t.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '主题',
        text: (BriefMailTemplateEntity t) => t.subjectLangZhCN,
      ),
      FoxyEntityPickerColumn(
        header: '正文',
        text: (BriefMailTemplateEntity t) => t.bodyLangZhCN,
      ),
    ],
    idOf: (BriefMailTemplateEntity t) => t.id,
    fetch: (page, v) =>
        GetIt.instance.get<MailTemplateRepository>().getBriefMailTemplates(
          filter: MailTemplateFilter(
            id: int.tryParse(v[0]) ?? 0,
            subject: v[1],
          ),
          page: page,
        ),
    count: (v) =>
        GetIt.instance.get<MailTemplateRepository>().countMailTemplates(
          filter: MailTemplateFilter(
            id: int.tryParse(v[0]) ?? 0,
            subject: v[1],
          ),
        ),
  );

  late final _map = FoxyEntityPickerDelegate<BriefMapInfoEntity>(
    title: '地图',
    errorLabel: '搜索地图失败',
    filters: const [
      FoxyEntityPickerFilter('地图ID'),
      FoxyEntityPickerFilter('地图名称'),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: '编号',
        width: 120,
        text: (BriefMapInfoEntity t) => t.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '名称',
        text: (BriefMapInfoEntity t) => t.mapNameLangZhCN,
      ),
      FoxyEntityPickerColumn(
        header: '类型',
        width: 120,
        text: (BriefMapInfoEntity t) => t.instanceType.toString(),
      ),
      FoxyEntityPickerColumn(
        header: 'PVP',
        width: 120,
        text: (BriefMapInfoEntity t) => t.pvp.toString(),
      ),
    ],
    idOf: (BriefMapInfoEntity t) => t.id,
    fetch: (page, v) =>
        GetIt.instance.get<MapInfoRepository>().getBriefMapInfos(
          filter: MapInfoFilter(id: int.tryParse(v[0]) ?? 0, name: v[1]),
          page: page,
        ),
    count: (v) => GetIt.instance.get<MapInfoRepository>().countMapInfos(
      filter: MapInfoFilter(id: int.tryParse(v[0]) ?? 0, name: v[1]),
    ),
  );

  late final _playerCreateMap = FoxyEntityPickerDelegate<BriefMapInfoEntity>(
    title: '出生地图',
    errorLabel: '搜索出生地图失败',
    filters: const [
      FoxyEntityPickerFilter('地图ID'),
      FoxyEntityPickerFilter('地图名称'),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: '编号',
        width: 120,
        text: (BriefMapInfoEntity t) => t.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '名称',
        text: (BriefMapInfoEntity t) => t.mapNameLangZhCN,
      ),
      FoxyEntityPickerColumn(
        header: '类型',
        width: 120,
        text: (BriefMapInfoEntity t) => t.instanceType.toString(),
      ),
    ],
    idOf: (BriefMapInfoEntity t) => t.id,
    fetch: (page, v) =>
        GetIt.instance.get<MapInfoRepository>().getBriefMapInfos(
          filter: MapInfoFilter(id: int.tryParse(v[0]) ?? 0, name: v[1]),
          page: page,
          nonInstanceableOnly: true,
        ),
    count: (v) => GetIt.instance.get<MapInfoRepository>().countMapInfos(
      filter: MapInfoFilter(id: int.tryParse(v[0]) ?? 0, name: v[1]),
      nonInstanceableOnly: true,
    ),
  );

  late final _pointOfInterest =
      FoxyEntityPickerDelegate<BriefPointOfInterestEntity>(
        title: '兴趣点',
        errorLabel: '搜索兴趣点失败',
        filters: const [
          FoxyEntityPickerFilter('兴趣点 ID'),
          FoxyEntityPickerFilter('名称'),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: 'ID',
            width: 120,
            text: (BriefPointOfInterestEntity entity) => entity.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: '名称',
            text: (BriefPointOfInterestEntity entity) => entity.displayName,
          ),
        ],
        idOf: (BriefPointOfInterestEntity entity) => entity.id,
        fetch: (page, values) => GetIt.instance
            .get<PointOfInterestRepository>()
            .getBriefPointsOfInterest(
              page: page,
              filter: PointOfInterestFilter(
                id: int.tryParse(values[0]) ?? 0,
                name: values[1],
              ),
            ),
        count: (values) => GetIt.instance
            .get<PointOfInterestRepository>()
            .countPointsOfInterest(
              filter: PointOfInterestFilter(
                id: int.tryParse(values[0]) ?? 0,
                name: values[1],
              ),
            ),
      );

  late final _soundAmbience =
      FoxyEntityPickerDelegate<BriefSoundAmbienceEntity>(
        title: '环境声音',
        errorLabel: '搜索 SoundAmbience.dbc 失败',
        filters: const [FoxyEntityPickerFilter('环境声音 ID')],
        columns: [
          FoxyEntityPickerColumn(
            header: '编号',
            width: 120,
            text: (BriefSoundAmbienceEntity value) => value.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: '日间声音',
            text: (BriefSoundAmbienceEntity value) =>
                value.ambienceId0.toString(),
          ),
          FoxyEntityPickerColumn(
            header: '夜间声音',
            text: (BriefSoundAmbienceEntity value) =>
                value.ambienceId1.toString(),
          ),
        ],
        idOf: (BriefSoundAmbienceEntity value) => value.id,
        fetch: (page, values) => GetIt.instance
            .get<SoundAmbienceRepository>()
            .getBriefSoundAmbiences(
              page: page,
              filter: SoundAmbienceFilter(id: int.tryParse(values[0]) ?? 0),
            ),
        count: (values) =>
            GetIt.instance.get<SoundAmbienceRepository>().countSoundAmbiences(
              filter: SoundAmbienceFilter(id: int.tryParse(values[0]) ?? 0),
            ),
      );

  late final _soundProviderPreferences =
      FoxyEntityPickerDelegate<BriefSoundProviderPreferencesEntity>(
        title: '声音提供器偏好',
        errorLabel: '搜索 SoundProviderPreferences.dbc 失败',
        filters: const [
          FoxyEntityPickerFilter('偏好 ID'),
          FoxyEntityPickerFilter('描述'),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: '编号',
            width: 120,
            text: (BriefSoundProviderPreferencesEntity value) =>
                value.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: '描述',
            text: (BriefSoundProviderPreferencesEntity value) =>
                value.description,
          ),
          FoxyEntityPickerColumn(
            header: '标志',
            width: 120,
            text: (BriefSoundProviderPreferencesEntity value) =>
                value.flags.toString(),
          ),
        ],
        idOf: (BriefSoundProviderPreferencesEntity value) => value.id,
        fetch: (page, values) => GetIt.instance
            .get<SoundProviderPreferencesRepository>()
            .getBriefSoundProviderPreferences(
              page: page,
              filter: SoundProviderPreferencesFilter(
                id: int.tryParse(values[0]) ?? 0,
                description: values[1],
              ),
            ),
        count: (values) => GetIt.instance
            .get<SoundProviderPreferencesRepository>()
            .countSoundProviderPreferences(
              filter: SoundProviderPreferencesFilter(
                id: int.tryParse(values[0]) ?? 0,
                description: values[1],
              ),
            ),
      );

  late final _taxiPath = FoxyEntityPickerDelegate<BriefTaxiPathEntity>(
    title: '飞行路径',
    errorLabel: '搜索 TaxiPath.dbc 失败',
    filters: const [FoxyEntityPickerFilter('路径 ID')],
    columns: [
      FoxyEntityPickerColumn(
        header: 'ID',
        width: 120,
        text: (BriefTaxiPathEntity row) => row.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '起点',
        text: (BriefTaxiPathEntity row) => row.fromTaxiNode.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '终点',
        text: (BriefTaxiPathEntity row) => row.toTaxiNode.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '费用',
        text: (BriefTaxiPathEntity row) => row.cost.toString(),
      ),
    ],
    idOf: (BriefTaxiPathEntity row) => row.id,
    fetch: (page, values) =>
        GetIt.instance.get<TaxiPathRepository>().getBriefTaxiPaths(
          page: page,
          filter: TaxiPathFilter(id: int.tryParse(values[0]) ?? 0),
        ),
    count: (values) => GetIt.instance.get<TaxiPathRepository>().countTaxiPaths(
      filter: TaxiPathFilter(id: int.tryParse(values[0]) ?? 0),
    ),
  );

  late final _vehicle = FoxyEntityPickerDelegate<BriefVehicleEntity>(
    title: '载具',
    errorLabel: '搜索载具失败',
    filters: const [FoxyEntityPickerFilter('载具ID')],
    columns: [
      FoxyEntityPickerColumn(
        header: '编号',
        width: 120,
        text: (BriefVehicleEntity t) => t.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '标识',
        width: 120,
        text: (BriefVehicleEntity t) => t.flags.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '转向速度',
        text: (BriefVehicleEntity t) => t.turnSpeed.toString(),
      ),
    ],
    idOf: (BriefVehicleEntity t) => t.id,
    fetch: (page, v) =>
        GetIt.instance.get<VehicleRepository>().getBriefVehicles(
          filter: VehicleFilter(id: int.tryParse(v[0]) ?? 0),
          page: page,
        ),
    count: (v) => GetIt.instance.get<VehicleRepository>().countVehicles(
      filter: VehicleFilter(id: int.tryParse(v[0]) ?? 0),
    ),
  );

  late final _zoneIntroMusic =
      FoxyEntityPickerDelegate<BriefZoneIntroMusicEntity>(
        title: '区域进入音乐',
        errorLabel: '搜索 ZoneIntroMusicTable.dbc 失败',
        filters: const [
          FoxyEntityPickerFilter('进入音乐 ID'),
          FoxyEntityPickerFilter('名称'),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: '编号',
            width: 120,
            text: (BriefZoneIntroMusicEntity value) => value.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: '名称',
            text: (BriefZoneIntroMusicEntity value) => value.name,
          ),
          FoxyEntityPickerColumn(
            header: '声音 ID',
            width: 120,
            text: (BriefZoneIntroMusicEntity value) => value.soundId.toString(),
          ),
        ],
        idOf: (BriefZoneIntroMusicEntity value) => value.id,
        fetch: (page, values) => GetIt.instance
            .get<ZoneIntroMusicRepository>()
            .getBriefZoneIntroMusics(
              page: page,
              filter: ZoneIntroMusicFilter(
                id: int.tryParse(values[0]) ?? 0,
                name: values[1],
              ),
            ),
        count: (values) =>
            GetIt.instance.get<ZoneIntroMusicRepository>().countZoneIntroMusics(
              filter: ZoneIntroMusicFilter(
                id: int.tryParse(values[0]) ?? 0,
                name: values[1],
              ),
            ),
      );

  late final _zoneMusic = FoxyEntityPickerDelegate<BriefZoneMusicEntity>(
    title: '区域音乐',
    errorLabel: '搜索 ZoneMusic.dbc 失败',
    filters: const [
      FoxyEntityPickerFilter('音乐 ID'),
      FoxyEntityPickerFilter('集合名称'),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: '编号',
        width: 120,
        text: (BriefZoneMusicEntity value) => value.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '名称',
        text: (BriefZoneMusicEntity value) => value.setName,
      ),
      FoxyEntityPickerColumn(
        header: '日间声音',
        width: 120,
        text: (BriefZoneMusicEntity value) => value.sounds0.toString(),
      ),
      FoxyEntityPickerColumn(
        header: '夜间声音',
        width: 120,
        text: (BriefZoneMusicEntity value) => value.sounds1.toString(),
      ),
    ],
    idOf: (BriefZoneMusicEntity value) => value.id,
    fetch: (page, values) =>
        GetIt.instance.get<ZoneMusicRepository>().getBriefZoneMusics(
          page: page,
          filter: ZoneMusicFilter(
            id: int.tryParse(values[0]) ?? 0,
            name: values[1],
          ),
        ),
    count: (values) =>
        GetIt.instance.get<ZoneMusicRepository>().countZoneMusics(
          filter: ZoneMusicFilter(
            id: int.tryParse(values[0]) ?? 0,
            name: values[1],
          ),
        ),
  );

  ReferenceEntityPickerDelegates._();
}
