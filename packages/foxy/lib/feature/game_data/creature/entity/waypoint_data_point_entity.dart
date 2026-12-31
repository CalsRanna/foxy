import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'waypoint_data_point_entity.g.dart';

/// Individual patrol waypoint row (`waypoint_data`).
@FoxyBriefEntity()
@FoxyFullEntity(table: 'waypoint_data')
class WaypointDataPointEntity with _WaypointDataPointEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('id', key: true)
  final int id;

  @FoxyBriefField()
  @FoxyFullField('point', key: true)
  final int point;

  @FoxyBriefField()
  @FoxyFullField('position_x')
  final double positionX;

  @FoxyBriefField()
  @FoxyFullField('position_y')
  final double positionY;

  @FoxyBriefField()
  @FoxyFullField('position_z')
  final double positionZ;

  /// Stored as nullable `float` in MySQL; empty string maps to SQL `NULL`
  /// (leaves creature orientation unchanged on arrival).
  @FoxyFieldMeaning.text(
    FoxyMetadataCreatureMessages.creatureOrientation,
    description:
        FoxyMetadataCreatureMessages.waypointDataPointOrientationDescription,
  )
  @FoxyFullField('orientation')
  final String orientation;

  @FoxyFieldMeaning.number(
    FoxyMetadataCreatureMessages.waypointDataPointVelocity,
    description:
        FoxyMetadataCreatureMessages.waypointDataPointVelocityDescription,
  )
  @FoxyFullField('velocity')
  final double velocity;

  @FoxyBriefField()
  @FoxyFieldMeaning.number(
    FoxyMetadataCreatureMessages.waypointDataPointDelay,
    specialValues: {
      0: FoxyMetadataCreatureMessages.waypointDataPointDelaySpecialValues,
    },
    description: FoxyMetadataCreatureMessages.waypointDataPointDelayDescription,
  )
  @FoxyFullField('delay')
  final int delay;

  @FoxyFieldMeaning.enumValues(
    FoxyMetadataCreatureMessages.waypointDataPointSmoothTransition,
    values: WaypointConstants.smoothTransitionOptions,
  )
  @FoxyFullField('smoothTransition')
  final int smoothTransition;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyMetadataCreatureMessages.creatureMovementType,
    values: WaypointConstants.moveTypes,
  )
  @FoxyFullField('move_type')
  final int moveType;

  @FoxyBriefField()
  @FoxyFullField('action')
  final int action;

  @FoxyFieldMeaning.number(
    FoxyMetadataCreatureMessages.waypointDataPointActionChance,
    description:
        FoxyMetadataCreatureMessages.waypointDataPointActionChanceDescription,
  )
  @FoxyFullField('action_chance')
  final int actionChance;

  @FoxyFullField('wpguid')
  final int wpguid;

  const WaypointDataPointEntity({
    this.id = 0,
    this.point = 1,
    this.positionX = 0.0,
    this.positionY = 0.0,
    this.positionZ = 0.0,
    this.orientation = '',
    this.velocity = 0.0,
    this.delay = 0,
    this.smoothTransition = 0,
    this.moveType = 0,
    this.action = 0,
    this.actionChance = 100,
    this.wpguid = 0,
  });

  factory WaypointDataPointEntity.fromJson(Map<String, dynamic> json) =>
      _WaypointDataPointEntityMixin.fromJson(json);
}
