import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'game_object_entity.g.dart';

@FoxyBriefEntity()
@FoxyBriefField.text('templateName')
@FoxyFullEntity(table: 'gameobject')
class GameObjectEntity with _GameObjectEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('guid', key: true)
  final int guid;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataMenuMessages.gameObjectTemplateTitle,
    table: 'gameobject_template',
    column: 'entry',
  )
  @FoxyFullField('id')
  final int id;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataCreatureMessages.creatureMapId,
    table: 'foxy.dbc_map',
    column: 'ID',
  )
  @FoxyFullField('map')
  final int mapId;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataMenuMessages.areaTableTitle,
    table: 'foxy.dbc_area_table',
    column: 'ID',
  )
  @FoxyFullField('zoneId')
  final int zoneId;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataCreatureMessages.creatureAreaId,
    table: 'foxy.dbc_area_table',
    column: 'ID',
  )
  @FoxyFullField('areaId')
  final int areaId;

  @FoxyFieldMeaning.flags(
    FoxyMetadataCreatureMessages.creatureSpawnMask,
    flags: ConditionValueConfig.conditionSpawnMaskFlags,
    description: FoxyMetadataWorldMessages.gameObjectSpawnMaskDescription,
  )
  @FoxyFullField('spawnMask')
  final int spawnMask;

  @FoxyFieldMeaning.number(
    FoxyMetadataCreatureMessages.creaturePhaseMask,
    specialValues: {
      1: FoxyMetadataCreatureMessages.creaturePhaseMaskSpecialValues,
      65535: FoxyMetadataCreatureMessages.creatureVisibleInAllPhases,
    },
    description: FoxyMetadataWorldMessages.gameObjectPhaseMaskDescription,
  )
  @FoxyFullField('phaseMask')
  final int phaseMask;

  @FoxyBriefField()
  @FoxyFullField('position_x')
  final double positionX;

  @FoxyBriefField()
  @FoxyFullField('position_y')
  final double positionY;

  @FoxyBriefField()
  @FoxyFullField('position_z')
  final double positionZ;

  @FoxyFieldMeaning.number(
    FoxyMetadataCreatureMessages.creatureOrientation,
    description: FoxyMetadataWorldMessages.gameObjectOrientationDescription,
  )
  @FoxyFullField('orientation')
  final double orientation;

  @FoxyFieldMeaning.number(
    FoxyMetadataWorldMessages.gameObjectRotation0,
    description: FoxyMetadataWorldMessages.gameObjectRotation0Description,
  )
  @FoxyFullField('rotation0')
  final double rotation0;

  @FoxyFieldMeaning.number(
    FoxyMetadataWorldMessages.gameObjectRotation1,
    description: FoxyMetadataWorldMessages.gameObjectRotation1Description,
  )
  @FoxyFullField('rotation1')
  final double rotation1;

  @FoxyFieldMeaning.number(
    FoxyMetadataWorldMessages.gameObjectRotation2,
    description: FoxyMetadataWorldMessages.gameObjectRotation2Description,
  )
  @FoxyFullField('rotation2')
  final double rotation2;

  @FoxyFieldMeaning.number(
    FoxyMetadataWorldMessages.gameObjectRotation3,
    description: FoxyMetadataWorldMessages.gameObjectRotation3Description,
  )
  @FoxyFullField('rotation3')
  final double rotation3;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMetadataCreatureMessages.creatureSpawnTimeSecs,
    description: FoxyMetadataWorldMessages.gameObjectSpawnTimeSecsDescription,
  )
  @FoxyFullField('spawntimesecs')
  final int spawnTimeSecs;

  @FoxyFieldMeaning.number(
    FoxyMetadataWorldMessages.gameObjectAnimProgress,
    description: FoxyMetadataWorldMessages.gameObjectAnimProgressDescription,
  )
  @FoxyFullField('animprogress')
  final int animProgress;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataWorldMessages.gameObjectState,
    values: GameObjectConstants.stateOptions,
  )
  @FoxyFullField('state')
  final int state;

  @FoxyFullField('ScriptName')
  final String? scriptName;

  @FoxyFullField('VerifiedBuild')
  final int? verifiedBuild;

  @FoxyFullField('Comment')
  final String? spawnComment;

  const GameObjectEntity({
    this.guid = 0,
    this.id = 0,
    this.mapId = 0,
    this.zoneId = 0,
    this.areaId = 0,
    this.spawnMask = 1,
    this.phaseMask = 1,
    this.positionX = 0,
    this.positionY = 0,
    this.positionZ = 0,
    this.orientation = 0,
    this.rotation0 = 0,
    this.rotation1 = 0,
    this.rotation2 = 0,
    this.rotation3 = 0,
    this.spawnTimeSecs = 0,
    this.animProgress = 0,
    this.state = 0,
    this.scriptName,
    this.verifiedBuild,
    this.spawnComment,
  });

  factory GameObjectEntity.fromJson(Map<String, dynamic> json) =>
      _GameObjectEntityMixin.fromJson(json);
}
