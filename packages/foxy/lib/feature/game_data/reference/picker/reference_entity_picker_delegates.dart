import 'package:flutter/material.dart';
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
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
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
    title: FoxyMetadataCreatureMessages.pickerTitle,
    errorLabel: FoxyMetadataReferenceMessages.pickerTitlesSearchFailed,
    filters: const [
      FoxyEntityPickerFilter.integer(
        FoxyMetadataReferenceMessages.pickerDesignationId,
      ),
      FoxyEntityPickerFilter(FoxyMetadataReferenceMessages.pickerTitle),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: FoxyMetadataCreatureMessages.pickerId,
        width: 120,
        text: (BriefCharTitleEntity t) => t.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataCreatureMessages.pickerName,
        text: (BriefCharTitleEntity t) => t.nameLangZhCN,
      ),
    ],
    idOf: (BriefCharTitleEntity t) => t.id,
    fetch: (page, v) =>
        GetIt.instance.get<CharTitleRepository>().getBriefCharTitles(
          filter: CharTitleFilter(id: v.integer(0), name: v.text(1)),
          page: page,
        ),
    count: (v) => GetIt.instance.get<CharTitleRepository>().countCharTitles(
      filter: CharTitleFilter(id: v.integer(0), name: v.text(1)),
    ),
  );

  late final _cinematicSequence =
      FoxyEntityPickerDelegate<BriefCinematicSequenceEntity>(
        title: FoxyMetadataReferenceMessages.pickerAnimatedSequences,
        errorLabel: FoxyMetadataReferenceMessages.pickerCinematicsSearchFailed,
        filters: const [
          FoxyEntityPickerFilter.integer(
            FoxyMetadataReferenceMessages.pickerSerialId,
          ),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyMessage.literal('ID'),
            width: 120,
            text: (BriefCinematicSequenceEntity row) => row.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataReferenceMessages.pickerSoundId,
            width: 160,
            text: (BriefCinematicSequenceEntity row) => row.soundId.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataReferenceMessages.pickerFirstId,
            text: (BriefCinematicSequenceEntity row) => row.camera0.toString(),
          ),
        ],
        idOf: (BriefCinematicSequenceEntity row) => row.id,
        fetch: (page, values) => GetIt.instance
            .get<CinematicSequenceRepository>()
            .getBriefCinematicSequences(
              page: page,
              filter: CinematicSequenceFilter(id: values.integer(0)),
            ),
        count: (values) => GetIt.instance
            .get<CinematicSequenceRepository>()
            .countCinematicSequences(
              filter: CinematicSequenceFilter(id: values.integer(0)),
            ),
      );

  late final _light = FoxyEntityPickerDelegate<BriefLightEntity>(
    title: FoxyMetadataReferenceMessages.pickerLight,
    errorLabel: FoxyMetadataReferenceMessages.pickerLightingSearchFailed,
    filters: const [
      FoxyEntityPickerFilter.integer(
        FoxyMetadataReferenceMessages.pickerLightId,
      ),
      FoxyEntityPickerFilter(FoxyMetadataReferenceMessages.pickerMapNameOrId),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: FoxyMetadataCreatureMessages.pickerId,
        width: 120,
        text: (BriefLightEntity value) => value.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataCreatureMessages.creatureMapId,
        width: 160,
        text: (BriefLightEntity value) =>
            value.mapName.isEmpty ? '-' : value.mapName,
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataReferenceMessages.pickerCoordinateX,
        text: (BriefLightEntity value) => value.gameCoords0.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataReferenceMessages.pickerCoordinateY,
        text: (BriefLightEntity value) => value.gameCoords1.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataReferenceMessages.pickerCoordinateZ,
        text: (BriefLightEntity value) => value.gameCoords2.toString(),
      ),
    ],
    idOf: (BriefLightEntity value) => value.id,
    fetch: (page, values) =>
        GetIt.instance.get<LightRepository>().getBriefLights(
          page: page,
          filter: LightFilter(id: values.integer(0), map: values.text(1)),
        ),
    count: (values) => GetIt.instance.get<LightRepository>().countLights(
      filter: LightFilter(id: values.integer(0), map: values.text(1)),
    ),
  );

  late final _liquidType = FoxyEntityPickerDelegate<BriefLiquidTypeEntity>(
    title: FoxyMetadataReferenceMessages.pickerLiquidType,
    errorLabel: FoxyMetadataReferenceMessages.pickerLiquidTypesSearchFailed,
    filters: const [
      FoxyEntityPickerFilter.integer(
        FoxyMetadataReferenceMessages.pickerLiquidTypeId,
      ),
      FoxyEntityPickerFilter(FoxyMetadataCreatureMessages.pickerName),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: FoxyMetadataCreatureMessages.pickerId,
        width: 120,
        text: (BriefLiquidTypeEntity value) => value.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataCreatureMessages.pickerName,
        text: (BriefLiquidTypeEntity value) => value.name,
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataReferenceMessages.pickerLabelClass,
        width: 120,
        text: (BriefLiquidTypeEntity value) => value.soundBank.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataReferenceMessages.pickerSpellId,
        width: 120,
        text: (BriefLiquidTypeEntity value) => value.spellId.toString(),
      ),
    ],
    idOf: (BriefLiquidTypeEntity value) => value.id,
    fetch: (page, values) =>
        GetIt.instance.get<LiquidTypeRepository>().getBriefLiquidTypes(
          page: page,
          filter: LiquidTypeFilter(id: values.integer(0), name: values.text(1)),
        ),
    count: (values) =>
        GetIt.instance.get<LiquidTypeRepository>().countLiquidTypes(
          filter: LiquidTypeFilter(id: values.integer(0), name: values.text(1)),
        ),
  );

  late final _lock = FoxyEntityPickerDelegate<BriefLockEntity>(
    title: FoxyMetadataReferenceMessages.pickerLock,
    errorLabel: FoxyMetadataReferenceMessages.pickerLocksSearchFailed,
    filters: const [
      FoxyEntityPickerFilter.integer(
        FoxyMetadataReferenceMessages.pickerLockId,
      ),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: FoxyMetadataCreatureMessages.pickerId,
        width: 120,
        text: (BriefLockEntity t) => t.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataCreatureMessages.pickerType,
        width: 120,
        cell: (BriefLockEntity t) => Builder(
          builder: (context) => Text(
            context.t.resolveOr(
              LockConstants.keyTypes[t.type0],
              t.type0.toString(),
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataReferenceMessages.pickerLabelIndex,
        width: 120,
        cell: (BriefLockEntity t) => Builder(
          builder: (context) => Text(
            t.type0 == 2
                ? context.t.resolveOr(
                    LockConstants.lockTypes[t.index0],
                    t.index0.toString(),
                  )
                : t.index0.toString(),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataReferenceMessages.pickerSkillRank,
        text: (BriefLockEntity t) => t.skill0.toString(),
      ),
    ],
    idOf: (BriefLockEntity t) => t.id,
    fetch: (page, v) => GetIt.instance.get<LockRepository>().getBriefLocks(
      filter: LockFilter(id: v.integer(0)),
      page: page,
    ),
    count: (v) => GetIt.instance.get<LockRepository>().countLocks(
      filter: LockFilter(id: v.integer(0)),
    ),
  );

  late final _mailTemplate = FoxyEntityPickerDelegate<BriefMailTemplateEntity>(
    title: FoxyMetadataLootMessages.mailLootTemplateEntry,
    errorLabel: FoxyMetadataReferenceMessages.pickerMailTemplatesSearchFailed,
    filters: const [
      FoxyEntityPickerFilter.integer(
        FoxyMetadataReferenceMessages.pickerMailTemplateId,
      ),
      FoxyEntityPickerFilter(FoxyMetadataReferenceMessages.pickerMailTheme),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: FoxyMetadataCreatureMessages.pickerId,
        width: 120,
        text: (BriefMailTemplateEntity t) => t.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataReferenceMessages.pickerTheme,
        text: (BriefMailTemplateEntity t) => t.subjectLangZhCN,
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataReferenceMessages.pickerText,
        text: (BriefMailTemplateEntity t) => t.bodyLangZhCN,
      ),
    ],
    idOf: (BriefMailTemplateEntity t) => t.id,
    fetch: (page, v) =>
        GetIt.instance.get<MailTemplateRepository>().getBriefMailTemplates(
          filter: MailTemplateFilter(id: v.integer(0), subject: v.text(1)),
          page: page,
        ),
    count: (v) =>
        GetIt.instance.get<MailTemplateRepository>().countMailTemplates(
          filter: MailTemplateFilter(id: v.integer(0), subject: v.text(1)),
        ),
  );

  late final _map = FoxyEntityPickerDelegate<BriefMapInfoEntity>(
    title: FoxyMetadataCreatureMessages.creatureMapId,
    errorLabel: FoxyMetadataReferenceMessages.pickerMapsSearchFailed,
    filters: const [
      FoxyEntityPickerFilter.integer(FoxyMetadataReferenceMessages.pickerMapId),
      FoxyEntityPickerFilter(FoxyMetadataReferenceMessages.pickerMapName),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: FoxyMetadataCreatureMessages.pickerId,
        width: 120,
        text: (BriefMapInfoEntity t) => t.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataCreatureMessages.pickerName,
        text: (BriefMapInfoEntity t) => t.mapNameLangZhCN,
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataCreatureMessages.pickerType,
        width: 120,
        text: (BriefMapInfoEntity t) => t.instanceType.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMessage.literal('PVP'),
        width: 120,
        text: (BriefMapInfoEntity t) => t.pvp.toString(),
      ),
    ],
    idOf: (BriefMapInfoEntity t) => t.id,
    fetch: (page, v) =>
        GetIt.instance.get<MapInfoRepository>().getBriefMapInfos(
          filter: MapInfoFilter(id: v.integer(0), name: v.text(1)),
          page: page,
        ),
    count: (v) => GetIt.instance.get<MapInfoRepository>().countMapInfos(
      filter: MapInfoFilter(id: v.integer(0), name: v.text(1)),
    ),
  );

  late final _playerCreateMap = FoxyEntityPickerDelegate<BriefMapInfoEntity>(
    title: FoxyMetadataReferenceMessages.pickerStartingMap,
    errorLabel: FoxyMetadataReferenceMessages.pickerStartingMapsSearchFailed,
    filters: const [
      FoxyEntityPickerFilter.integer(FoxyMetadataReferenceMessages.pickerMapId),
      FoxyEntityPickerFilter(FoxyMetadataReferenceMessages.pickerMapName),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: FoxyMetadataCreatureMessages.pickerId,
        width: 120,
        text: (BriefMapInfoEntity t) => t.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataCreatureMessages.pickerName,
        text: (BriefMapInfoEntity t) => t.mapNameLangZhCN,
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataCreatureMessages.pickerType,
        width: 120,
        text: (BriefMapInfoEntity t) => t.instanceType.toString(),
      ),
    ],
    idOf: (BriefMapInfoEntity t) => t.id,
    fetch: (page, v) =>
        GetIt.instance.get<MapInfoRepository>().getBriefMapInfos(
          filter: MapInfoFilter(id: v.integer(0), name: v.text(1)),
          page: page,
          nonInstanceableOnly: true,
        ),
    count: (v) => GetIt.instance.get<MapInfoRepository>().countMapInfos(
      filter: MapInfoFilter(id: v.integer(0), name: v.text(1)),
      nonInstanceableOnly: true,
    ),
  );

  late final _pointOfInterest =
      FoxyEntityPickerDelegate<BriefPointOfInterestEntity>(
        title: FoxyMetadataDialogueMessages.gossipMenuOptionActionPoiId,
        errorLabel:
            FoxyMetadataReferenceMessages.pickerPointsOfInterestSearchFailed,
        filters: const [
          FoxyEntityPickerFilter.integer(
            FoxyMetadataReferenceMessages.pickerInterestId,
          ),
          FoxyEntityPickerFilter(FoxyMetadataCreatureMessages.pickerName),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyMessage.literal('ID'),
            width: 120,
            text: (BriefPointOfInterestEntity entity) => entity.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataCreatureMessages.pickerName,
            text: (BriefPointOfInterestEntity entity) => entity.displayName,
          ),
        ],
        idOf: (BriefPointOfInterestEntity entity) => entity.id,
        fetch: (page, values) => GetIt.instance
            .get<PointOfInterestRepository>()
            .getBriefPointsOfInterest(
              page: page,
              filter: PointOfInterestFilter(
                id: values.integer(0),
                name: values.text(1),
              ),
            ),
        count: (values) => GetIt.instance
            .get<PointOfInterestRepository>()
            .countPointsOfInterest(
              filter: PointOfInterestFilter(
                id: values.integer(0),
                name: values.text(1),
              ),
            ),
      );

  late final _soundAmbience =
      FoxyEntityPickerDelegate<BriefSoundAmbienceEntity>(
        title: FoxyMetadataReferenceMessages.pickerAmbientSound,
        errorLabel:
            FoxyMetadataReferenceMessages.pickerAmbientSoundsSearchFailed,
        filters: const [
          FoxyEntityPickerFilter.integer(
            FoxyMetadataReferenceMessages.pickerEnvironmentalSoundId,
          ),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyMetadataCreatureMessages.pickerId,
            width: 120,
            text: (BriefSoundAmbienceEntity value) => value.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataReferenceMessages.pickerDaytimeSounds,
            text: (BriefSoundAmbienceEntity value) =>
                value.ambienceId0.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataReferenceMessages.pickerNightSounds,
            text: (BriefSoundAmbienceEntity value) =>
                value.ambienceId1.toString(),
          ),
        ],
        idOf: (BriefSoundAmbienceEntity value) => value.id,
        fetch: (page, values) => GetIt.instance
            .get<SoundAmbienceRepository>()
            .getBriefSoundAmbiences(
              page: page,
              filter: SoundAmbienceFilter(id: values.integer(0)),
            ),
        count: (values) =>
            GetIt.instance.get<SoundAmbienceRepository>().countSoundAmbiences(
              filter: SoundAmbienceFilter(id: values.integer(0)),
            ),
      );

  late final _soundProviderPreferences =
      FoxyEntityPickerDelegate<BriefSoundProviderPreferencesEntity>(
        title: FoxyMetadataReferenceMessages.pickerSoundProviderPreferences,
        errorLabel: FoxyMetadataReferenceMessages
            .pickerSoundProviderPreferencesSearchFailed,
        filters: const [
          FoxyEntityPickerFilter.integer(
            FoxyMetadataReferenceMessages.pickerPreferredId,
          ),
          FoxyEntityPickerFilter(FoxyMetadataItemMessages.pickerDescription),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyMetadataCreatureMessages.pickerId,
            width: 120,
            text: (BriefSoundProviderPreferencesEntity value) =>
                value.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataItemMessages.pickerDescription,
            text: (BriefSoundProviderPreferencesEntity value) =>
                value.description,
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataItemMessages.pickerFlags,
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
                id: values.integer(0),
                description: values.text(1),
              ),
            ),
        count: (values) => GetIt.instance
            .get<SoundProviderPreferencesRepository>()
            .countSoundProviderPreferences(
              filter: SoundProviderPreferencesFilter(
                id: values.integer(0),
                description: values.text(1),
              ),
            ),
      );

  late final _taxiPath = FoxyEntityPickerDelegate<BriefTaxiPathEntity>(
    title: FoxyMetadataReferenceMessages.pickerFlightPath,
    errorLabel: FoxyMetadataReferenceMessages.pickerFlightPathsSearchFailed,
    filters: const [
      FoxyEntityPickerFilter.integer(FoxyMetadataCreatureMessages.pickerPathId),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: FoxyMessage.literal('ID'),
        width: 120,
        text: (BriefTaxiPathEntity row) => row.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataReferenceMessages.pickerStartingPoint,
        text: (BriefTaxiPathEntity row) => row.fromTaxiNode.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataReferenceMessages.pickerEndpoint,
        text: (BriefTaxiPathEntity row) => row.toTaxiNode.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataReferenceMessages.pickerCosts,
        text: (BriefTaxiPathEntity row) => row.cost.toString(),
      ),
    ],
    idOf: (BriefTaxiPathEntity row) => row.id,
    fetch: (page, values) =>
        GetIt.instance.get<TaxiPathRepository>().getBriefTaxiPaths(
          page: page,
          filter: TaxiPathFilter(id: values.integer(0)),
        ),
    count: (values) => GetIt.instance.get<TaxiPathRepository>().countTaxiPaths(
      filter: TaxiPathFilter(id: values.integer(0)),
    ),
  );

  late final _vehicle = FoxyEntityPickerDelegate<BriefVehicleEntity>(
    title: FoxyMetadataReferenceMessages.pickerVehicle,
    errorLabel: FoxyMetadataReferenceMessages.pickerVehiclesSearchFailed,
    filters: const [
      FoxyEntityPickerFilter.integer(
        FoxyMetadataReferenceMessages.pickerVehicleId,
      ),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: FoxyMetadataCreatureMessages.pickerId,
        width: 120,
        text: (BriefVehicleEntity t) => t.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataItemMessages.pickerFlags,
        width: 120,
        text: (BriefVehicleEntity t) => t.flags.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataReferenceMessages.pickerTurnSpeed,
        text: (BriefVehicleEntity t) => t.turnSpeed.toString(),
      ),
    ],
    idOf: (BriefVehicleEntity t) => t.id,
    fetch: (page, v) =>
        GetIt.instance.get<VehicleRepository>().getBriefVehicles(
          filter: VehicleFilter(id: v.integer(0)),
          page: page,
        ),
    count: (v) => GetIt.instance.get<VehicleRepository>().countVehicles(
      filter: VehicleFilter(id: v.integer(0)),
    ),
  );

  late final _zoneIntroMusic =
      FoxyEntityPickerDelegate<BriefZoneIntroMusicEntity>(
        title: FoxyMetadataReferenceMessages.pickerZoneIntroMusic,
        errorLabel:
            FoxyMetadataReferenceMessages.pickerZoneIntroMusicSearchFailed,
        filters: const [
          FoxyEntityPickerFilter.integer(
            FoxyMetadataReferenceMessages.pickerEnterMusicId,
          ),
          FoxyEntityPickerFilter(FoxyMetadataCreatureMessages.pickerName),
        ],
        columns: [
          FoxyEntityPickerColumn(
            header: FoxyMetadataCreatureMessages.pickerId,
            width: 120,
            text: (BriefZoneIntroMusicEntity value) => value.id.toString(),
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataCreatureMessages.pickerName,
            text: (BriefZoneIntroMusicEntity value) => value.name,
          ),
          FoxyEntityPickerColumn(
            header: FoxyMetadataReferenceMessages.pickerSoundId,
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
                id: values.integer(0),
                name: values.text(1),
              ),
            ),
        count: (values) =>
            GetIt.instance.get<ZoneIntroMusicRepository>().countZoneIntroMusics(
              filter: ZoneIntroMusicFilter(
                id: values.integer(0),
                name: values.text(1),
              ),
            ),
      );

  late final _zoneMusic = FoxyEntityPickerDelegate<BriefZoneMusicEntity>(
    title: FoxyMetadataReferenceMessages.pickerRegionalMusic,
    errorLabel: FoxyMetadataReferenceMessages.pickerZoneMusicSearchFailed,
    filters: const [
      FoxyEntityPickerFilter.integer(
        FoxyMetadataReferenceMessages.pickerMusicId,
      ),
      FoxyEntityPickerFilter(FoxyMetadataReferenceMessages.pickerPoolName),
    ],
    columns: [
      FoxyEntityPickerColumn(
        header: FoxyMetadataCreatureMessages.pickerId,
        width: 120,
        text: (BriefZoneMusicEntity value) => value.id.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataCreatureMessages.pickerName,
        text: (BriefZoneMusicEntity value) => value.setName,
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataReferenceMessages.pickerDaytimeSounds,
        width: 120,
        text: (BriefZoneMusicEntity value) => value.sounds0.toString(),
      ),
      FoxyEntityPickerColumn(
        header: FoxyMetadataReferenceMessages.pickerNightSounds,
        width: 120,
        text: (BriefZoneMusicEntity value) => value.sounds1.toString(),
      ),
    ],
    idOf: (BriefZoneMusicEntity value) => value.id,
    fetch: (page, values) =>
        GetIt.instance.get<ZoneMusicRepository>().getBriefZoneMusics(
          page: page,
          filter: ZoneMusicFilter(id: values.integer(0), name: values.text(1)),
        ),
    count: (values) =>
        GetIt.instance.get<ZoneMusicRepository>().countZoneMusics(
          filter: ZoneMusicFilter(id: values.integer(0), name: values.text(1)),
        ),
  );

  ReferenceEntityPickerDelegates._();
}
