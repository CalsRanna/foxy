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
    FoxyConstMessages.metadataMenuGameObjectTemplateTitle,
    table: 'gameobject_template',
    column: 'entry',
  )
  @FoxyFullField('id')
  final int id;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataCreatureMapId,
    table: 'foxy.dbc_map',
    column: 'ID',
  )
  @FoxyFullField('map')
  final int mapId;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataMenuAreaTableTitle,
    table: 'foxy.dbc_area_table',
    column: 'ID',
  )
  @FoxyFullField('zoneId')
  final int zoneId;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataCreatureAreaId,
    table: 'foxy.dbc_area_table',
    column: 'ID',
  )
  @FoxyFullField('areaId')
  final int areaId;

  @FoxyFieldMeaning.flags(
    FoxyConstMessages.metadataCreatureSpawnMask,
    flags: ConditionValueConfig.conditionSpawnMaskFlags,
    description: FoxyConstMessages.metadataGameObjectSpawnMaskDescription,
  )
  @FoxyFullField('spawnMask')
  final int spawnMask;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataCreaturePhaseMask,
    specialValues: {
      1: FoxyConstMessages.metadataCreaturePhaseMaskSpecialValues,
      65535: FoxyConstMessages.metadataCreatureVisibleInAllPhases,
    },
    description: FoxyConstMessages.metadataGameObjectPhaseMaskDescription,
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
    FoxyConstMessages.metadataCreatureOrientation,
    description: FoxyConstMessages.metadataGameObjectOrientationDescription,
  )
  @FoxyFullField('orientation')
  final double orientation;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataGameObjectRotation0,
    description: FoxyConstMessages.metadataGameObjectRotation0Description,
  )
  @FoxyFullField('rotation0')
  final double rotation0;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataGameObjectRotation1,
    description: FoxyConstMessages.metadataGameObjectRotation1Description,
  )
  @FoxyFullField('rotation1')
  final double rotation1;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataGameObjectRotation2,
    description: FoxyConstMessages.metadataGameObjectRotation2Description,
  )
  @FoxyFullField('rotation2')
  final double rotation2;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataGameObjectRotation3,
    description: FoxyConstMessages.metadataGameObjectRotation3Description,
  )
  @FoxyFullField('rotation3')
  final double rotation3;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataCreatureSpawnTimeSecs,
    description: FoxyConstMessages.metadataGameObjectSpawnTimeSecsDescription,
  )
  @FoxyFullField('spawntimesecs')
  final int spawnTimeSecs;

  @FoxyFieldMeaning.number(
    FoxyConstMessages.metadataGameObjectAnimProgress,
    description: FoxyConstMessages.metadataGameObjectAnimProgressDescription,
  )
  @FoxyFullField('animprogress')
  final int animProgress;

  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataGameObjectState,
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
