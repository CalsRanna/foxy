import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'player_create_info_entity.g.dart';

@FoxyBriefEntity()
@FoxyBriefField.text('mapName')
@FoxyBriefField.text('zoneName')
@FoxyFullEntity(table: 'playercreateinfo')
class PlayerCreateInfoEntity with _PlayerCreateInfoEntityMixin {
  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataPlayerCreateInfoActionRace,
    values: PlayerCreateInfoConstants.playerRaceOptions,
  )
  @FoxyFullField('race', key: true)
  final int race;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyConstMessages.metadataPlayerCreateInfoActionLabelClass,
    values: PlayerCreateInfoConstants.playerClassOptions,
  )
  @FoxyFullField('class', key: true)
  final int class_;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataReferencePickerStartingMap,
    table: 'foxy.dbc_map',
    column: 'ID',
  )
  @FoxyFullField('map')
  final int map;

  @FoxyBriefField()
  @FoxyFieldMeaning.reference(
    FoxyConstMessages.metadataPlayerCreateInfoZone,
    table: 'foxy.dbc_area_table',
    column: 'ID',
  )
  @FoxyFullField('zone')
  final int zone;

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

  const PlayerCreateInfoEntity({
    this.race = 0,
    this.class_ = 0,
    this.map = 0,
    this.zone = 0,
    this.positionX = 0,
    this.positionY = 0,
    this.positionZ = 0,
    this.orientation = 0,
  });

  factory PlayerCreateInfoEntity.fromJson(Map<String, dynamic> json) =>
      _PlayerCreateInfoEntityMixin.fromJson(json);
}

extension BriefPlayerCreateInfoEntityLabel on BriefPlayerCreateInfoEntity {
  /// Class label, with the numeric value as a fallback.
  FoxyMessage get classLabel =>
      PlayerCreateInfoConstants.playerClassOptions[class_] ??
      FoxyMessage.literal(class_.toString());

  /// Race label, with the numeric value as a fallback.
  FoxyMessage get raceLabel =>
      PlayerCreateInfoConstants.playerRaceOptions[race] ??
      FoxyMessage.literal(race.toString());
}
