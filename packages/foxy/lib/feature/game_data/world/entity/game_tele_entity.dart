import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'game_tele_entity.g.dart';

@FoxyBriefEntity()
@FoxyBriefField.text('mapName')
@FoxyFullEntity()
class GameTeleEntity with _GameTeleEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('id', key: true)
  final int id;

  @FoxyBriefField()
  @FoxyFullField('position_x')
  final double positionX;

  @FoxyBriefField()
  @FoxyFullField('position_y')
  final double positionY;

  @FoxyBriefField()
  @FoxyFullField('position_z')
  final double positionZ;

  @FoxyBriefField()
  @FoxyFullField('orientation')
  final double orientation;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyMetadataCreatureMessages.creatureMapId,
    table: 'foxy.dbc_map',
    column: 'ID',
  )
  @FoxyFullField('map')
  final int map;

  @FoxyBriefField()
  @FoxyFullField('name')
  final String name;

  const GameTeleEntity({
    this.id = 0,
    this.positionX = 0,
    this.positionY = 0,
    this.positionZ = 0,
    this.orientation = 0,
    this.map = 0,
    this.name = '',
  });

  factory GameTeleEntity.fromJson(Map<String, dynamic> json) =>
      _GameTeleEntityMixin.fromJson(json);
}
